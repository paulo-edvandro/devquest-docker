FROM node:20-alpine AS builder
WORKDIR /app

COPY --from=frontend-src package*.json ./
RUN npm ci

COPY --from=frontend-src index.html ./
COPY --from=frontend-src vite.config.js ./
COPY --from=frontend-src public ./public
COPY --from=frontend-src src ./src

RUN npm run build

FROM nginx:alpine AS production
COPY --from=builder /app/dist /usr/share/nginx/html
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
CMD ["nginx", "-g", "daemon off;"]

