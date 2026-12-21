FROM nginxinc/nginx-unprivileged:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY og.png /usr/share/nginx/html/og.png
COPY nginx.conf /etc/nginx/conf.d/default.conf
USER root
RUN chmod 644 /usr/share/nginx/html/index.html /usr/share/nginx/html/og.png /etc/nginx/conf.d/default.conf \
    && chown nginx:nginx /usr/share/nginx/html/index.html /usr/share/nginx/html/og.png /etc/nginx/conf.d/default.conf
USER nginx
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/ >/dev/null || exit 1
CMD ["nginx", "-g", "daemon off;"]
