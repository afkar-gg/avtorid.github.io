FROM oven/bun:alpine AS builder

WORKDIR /app

COPY package.json bun.lock /app/

COPY . .

RUN bun install && bun run build

FROM nginx:alpine-slim

COPY nginx.conf /etc/nginx/conf.d/default.conf

RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
