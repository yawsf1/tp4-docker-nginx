FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="tp-nginx" \
      org.opencontainers.image.description="Page statique du TP Docker" \
      org.opencontainers.image.version="v1"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
