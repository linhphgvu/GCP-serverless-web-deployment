# --- build frontend ---
FROM node:20-slim AS fe
WORKDIR /fe
COPY ./frontend/package*.json ./
RUN npm ci
COPY ./frontend/ .
ARG VITE_API_URL=/api
ENV VITE_API_URL=$VITE_API_URL
RUN npm run build

# --- backend runtime ---
FROM node:20-slim
WORKDIR /app

# install backend deps
COPY ./app/package*.json ./
RUN npm ci --omit=dev

# copy backend source
COPY ./app/ .

# copy built frontend into /app/public
COPY --from=fe /fe/dist ./public

ENV NODE_ENV=production
EXPOSE 8080
CMD ["node", "server.js"]

