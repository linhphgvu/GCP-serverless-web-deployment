import express from "express";
import cors from "cors";
import path from "path";
import { fileURLToPath } from "url";

import db from "./models/index.js";
import tutorialRoutes from "./routes/tutorial.routes.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const app = express();
app.use(cors());
app.use(express.json());

// ---- API routes ----
tutorialRoutes(app); // this registers /api/tutorials/*

// ---- static frontend ----
const distPath = path.join(__dirname, "public");
app.use(express.static(distPath));

// SPA fallback (after API)
app.get("*", (req, res, next) => {
  // only handle GET requests as SPA routes
  if (req.method !== "GET") return next();
  res.sendFile(path.join(distPath, "index.html"));
});

// ---- DB + server ----
db.sequelize.sync()
  .then(() => console.log("Synced db."))
  .catch((e) => console.error("DB sync failed:", e));

const PORT = Number(process.env.PORT) || 8080;
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server is running on port ${PORT}.`);
});

