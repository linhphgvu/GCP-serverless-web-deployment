FROM node:20-slim
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
ENV NODE_ENV=production
EXPOSE 8080

RUN useradd -m -u 1001 nodejs && chown -R nodejs:nodejs /app
USER nodejs

CMD ["npm", "start"]

