# Image du comparateur : site 100 % statique servi par nginx (utilisateur non root).
FROM nginxinc/nginx-unprivileged:1.27-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=nginx:nginx index.html mentions-legales.html style.css robots.txt sitemap.xml /usr/share/nginx/html/
COPY --chown=nginx:nginx img/ /usr/share/nginx/html/img/
COPY --chown=nginx:nginx scripts/ /usr/share/nginx/html/scripts/
COPY --chown=nginx:nginx tarifs/ /usr/share/nginx/html/tarifs/
COPY --chown=nginx:nginx components/ /usr/share/nginx/html/components/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1
