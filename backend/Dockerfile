# Backend Dockerfile (multi-stage)
FROM node:22-alpine AS builder
WORKDIR /app
COPY backend/package*.json ./
RUN npm ci --only=production

FROM node:22-alpine
USER 1001
WORKDIR /app
COPY --from=builder --chown=1001:1001 /app/node_modules ./node_modules
COPY backend/src ./src
EXPOSE 3000
CMD ["node", "src/index.js"]
