# GCP Full-Stack Deployment with Terraform, Datadog & GitHub Actions

A cloud-native DevOps lab project built during my Cloud Engineer internship at **Accenture Vietnam**. This repository demonstrates how to containerize a full-stack CRUD web application, provision multi-environment **Google Cloud Platform (GCP)** infrastructure using modular **Terraform**, set up observability and alerting with **Datadog** and **Slack Webhooks**, and automate infrastructure changes via **GitHub Actions**.

---

## Table of Contents

- [Architecture Overview](#architecture-overview)
- [Tech Stack](#tech-stack)
- [Repository Structure](#repository-structure)
- [Application Overview](#application-overview)
- [Infrastructure as Code (Terraform)](#infrastructure-as-code-terraform)
- [Monitoring & Alerting (Datadog + Slack)](#monitoring--alerting-datadog--slack)
- [CI/CD Pipeline (GitHub Actions)](#cicd-pipeline-github-actions)
- [Getting Started](#getting-started)
- [Author](#author)

---

## Architecture Overview

Traffic flows securely from users over HTTPS through a Global External Load Balancer to a serverless backend on Cloud Run, which communicates privately with Cloud SQL (PostgreSQL). Logs and metrics are exported to Datadog, with alerts routed to Email and Slack.

```text
Internet (HTTPS)
   │
   ▼
Global External HTTP(S) Load Balancer
(Forwarding Rule → Target HTTPS Proxy + Managed SSL → URL Map → Backend Service)
   │
   ▼
Serverless NEG
   │
   ▼
Cloud Run (React Frontend + Node.js/Express API Docker Container)
   │
   ▼ (Serverless VPC Access Connector + Private Service Networking)
Cloud SQL (PostgreSQL)

Observability Pipeline:
Cloud Logging ──► Log Sink ──► Pub/Sub Topic/Subscription ──► Dataflow Export Job ──► Datadog ──► Slack Webhook / Email
```

---

## Tech Stack

- **Frontend:** React (Vite)
- **Backend:** Node.js, Express, Sequelize ORM
- **Database:** PostgreSQL (Google Cloud SQL)
- **Containerization:** Docker (multi-stage build), Google Artifact Registry
- **Cloud Platform:** Google Cloud Platform (Cloud Run, Cloud SQL, VPC, Serverless VPC Access, Global HTTP(S) Load Balancer, Cloud DNS, IAM, Pub/Sub, Dataflow, Cloud Storage)
- **Infrastructure as Code:** Terraform (modular structure, remote GCS backend)
- **Monitoring & Alerting:** Datadog, Slack Incoming Webhooks, Email
- **CI/CD:** GitHub Actions (with keyless GCP OIDC authentication)

---

## Repository Structure

```text
.
├── my-app/                      # Full-stack CRUD application
│   ├── frontend/                # React + Vite frontend
│   ├── app/                     # Node.js + Express backend (Sequelize ORM)
│   └── Dockerfile               # Multi-stage Docker build (FE build -> BE runtime)
├── terraform/
│   ├── module/                  # Reusable Terraform modules
│   │   ├── api/                 # Enable required GCP APIs
│   │   ├── artifact_registry/   # Docker repository in Artifact Registry
│   │   ├── network/             # Custom VPC & subnets
│   │   ├── service_networking/  # Private IP peering for Cloud SQL
│   │   ├── sql/                 # Cloud SQL PostgreSQL instance, DB & user
│   │   ├── iam_run/             # Service Account & IAM roles for Cloud Run
│   │   ├── vpc_connector/       # Serverless VPC Access Connector
│   │   ├── run_backend/         # Cloud Run service deployment
│   │   └── lb-http/             # Global External HTTP(S) LB, SSL, NEG & DNS
│   └── envs/                    # Environment-specific configurations
│       ├── dev/                 # Development environment (GCS state: terraform/dev)
│       └── stg/                 # Staging environment (GCS state: terraform/stg)
├── datadog-tf/                  # Terraform configs for Datadog integration & monitors
│   ├── gcp-datadog-module/      # Log sink -> Pub/Sub -> Dataflow -> Datadog
│   └── cloudrun-dev/            # Metric alert monitors for Cloud Run & Cloud SQL
└── .github/
    └── workflows/               # GitHub Actions CI/CD workflow for Terraform
```

---

## Application Overview

The **Tutorials** application is a simple CRUD web app for managing course/tutorial entries:
- **Frontend:** View list, search by title, add, edit, and delete tutorials.
- **Backend REST API:**
  - `POST /api/tutorials` — Create a new tutorial
  - `GET /api/tutorials` — Retrieve all tutorials (or filter by title)
  - `PUT /api/tutorials/:id` — Update a tutorial
  - `DELETE /api/tutorials/:id` — Delete a tutorial
- **Containerization:** Uses a multi-stage `Dockerfile` (`node:20-slim`) that compiles the React frontend into static assets, copies them into `/app/public`, installs production-only backend dependencies (`npm ci --omit=dev`), and serves both the SPA and API from port `8080`.

---

## Infrastructure as Code (Terraform)

All GCP resources are provisioned via reusable Terraform modules and separated into `dev` and `stg` environments using a remote **Google Cloud Storage (GCS)** backend for state isolation:

- **Networking:** Custom VPC, subnets, Private Service Access peering, and a Serverless VPC Access Connector (`10.8.0.0/28`).
- **Compute & Registry:** Docker images pushed to **Artifact Registry** (`asia-southeast1`) and deployed to **Cloud Run** with scale-to-zero enabled.
- **Database:** Managed **Cloud SQL for PostgreSQL** (`db-f1-micro` for lab/dev) accessible only via private IP, with 7-day automated backups.
- **Load Balancing & SSL:** Global External HTTP(S) Load Balancer with a managed SSL certificate, Serverless NEG, and DNS record routing traffic to Cloud Run.
- **Security:** Dedicated Service Account for Cloud Run following least-privilege IAM roles (Artifact Registry Reader, VPC Access User, optional Secret Manager Accessor).

---

## Monitoring & Alerting (Datadog + Slack)

GCP metrics and logs are integrated with **Datadog** using both a GCP Service Account (Compute Viewer, Monitoring Viewer, Cloud Asset Viewer) and a Terraform-managed log export pipeline (`Cloud Logging → Pub/Sub → Dataflow → Datadog`).

### Monitors Provisioned via Terraform
- **Cloud Run:**
  - Average CPU utilization too high
  - Average memory utilization too high
  - Missing monitoring data (`gcp-cloudrun`)
  - HTTP `4xx` / `5xx` request counts
- **Cloud SQL (PostgreSQL):**
  - Abnormal CPU utilization
  - Abnormal memory utilization
  - Abnormal disk usage
  - Abnormal database connections
  - Abnormal instance state

Alerts are automatically dispatched to **Email** and a **Slack channel** via Incoming Webhooks when metric thresholds are breached (e.g., average 1-hour database memory utilization > 95%).

---

## CI/CD Pipeline (GitHub Actions)

Infrastructure changes are automated through a pull-request-triggered **GitHub Actions** workflow (`terraform-ci`) whenever `.tf`, `.tfvars`, or `.terraform.lock.hcl` files are modified.

### Key Features
- **Keyless Authentication:** Uses **OpenID Connect (OIDC)** with GCP Workload Identity Federation (`google-github-actions/auth@v3`)—no long-lived JSON service account keys stored in the repo.
- **Secrets Management:** Sensitive values (e.g., `DD_API_KEY`, `DD_APP_KEY`) are injected securely from **GitHub Secrets**.
- **Pipeline Steps:**
  1. Checkout code & install Terraform (`1.9.5`)
  2. Authenticate to GCP via OIDC
  3. Run `terraform fmt -check`
  4. Run `terraform init` & verify remote state
  5. Run `terraform validate`
  6. Run `terraform plan`, upload the plan artifact, and post the plan summary as a **PR comment**
  7. Run `terraform apply`

---

## Getting Started

### Prerequisites
- [Google Cloud SDK (`gcloud`)](https://cloud.google.com/sdk)
- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.9
- [Docker](https://www.docker.com/)
- A Datadog account (API & App keys) and a Slack Incoming Webhook URL

### 1. Build & Push the Docker Image
```bash
cd my-app
docker build -t <REGION>-docker.pkg.dev/<PROJECT_ID>/tutorials-repo/app:dev-latest .
docker push <REGION>-docker.pkg.dev/<PROJECT_ID>/tutorials-repo/app:dev-latest
```

### 2. Deploy GCP Infrastructure with Terraform
```bash
cd terraform/envs/dev
terraform init
terraform plan
terraform apply
```

### 3. Deploy Datadog Monitoring & Log Pipeline
```bash
cd datadog-tf/cloudrun-dev
terraform init
terraform plan
terraform apply
```

---