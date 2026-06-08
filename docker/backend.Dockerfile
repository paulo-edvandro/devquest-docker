FROM node:20-alpine AS builder
WORKDIR /app

RUN apk add --no-cache openssl

COPY --from=backend-src package*.json ./
RUN npm ci

COPY --from=backend-src tsconfig.json ./
COPY --from=backend-src prisma ./prisma
COPY --from=backend-src src ./src

RUN npm run db:generate
RUN npm run build

FROM node:20-alpine AS runtime
WORKDIR /app

RUN apk add --no-cache openssl

COPY --from=backend-src package*.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY --from=backend-src prisma ./prisma

EXPOSE 3001
ENV PORT=3001
ENV NODE_ENV=production

CMD ["sh", "-c", "npx prisma db push && node dist/lib/seed.js && npm run start"]

