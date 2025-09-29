FROM node:18-alpine AS builder
WORKDIR /app
COPY app/package*.json ./
RUN npm ci
COPY app/ ./
RUN npm run build || true

FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app ./
RUN npm ci --production
ENV NODE_ENV=production
EXPOSE 3333
CMD ["node", "server.js"]
