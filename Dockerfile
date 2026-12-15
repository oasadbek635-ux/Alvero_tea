FROM nginx:alpine
RUN printf 'server {\n  listen 8080;\n  server_name _;\n  root /usr/share/nginx/html;\n  index index.html;\n  location = /app { try_files /index.html =404; }\n  location / { try_files $uri $uri/ /index.html; }\n}\n' > /etc/nginx/conf.d/default.conf
COPY static/index.html /usr/share/nginx/html/index.html
EXPOSE 8080
