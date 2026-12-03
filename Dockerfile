FROM nginx:1.27-alpine

# Cloud Run injects PORT (default 8080)
ENV PORT=8080

# Copy static web game & nginx template
COPY public/ /usr/share/nginx/html/
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

EXPOSE 8080

# Official nginx image automatically runs envsubst on /etc/nginx/templates/*.template
CMD ["nginx", "-g", "daemon off;"]
