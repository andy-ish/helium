# ========== Install Dependencies ==========
FROM node:24-alpine AS dependencies

WORKDIR /app

COPY package*.json .
RUN npm ci

# ========== Run In Development ==========
FROM node:24-alpine AS development

WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules
COPY . .

EXPOSE 3000
ENV PORT=3000
ENV HOSTNAME="0.0.0.0"

CMD ["sh", "-c", "npx prisma generate && npm run dev"]