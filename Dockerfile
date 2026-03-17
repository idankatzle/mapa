FROM nginxinc/nginx-unprivileged:stable-alpine

# Copy the static HTML file to the Nginx server directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 8080 for OpenShift compatibility
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
