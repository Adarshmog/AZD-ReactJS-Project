# Stage 1: Use NGINX to serve the build
FROM nginx:alpine

# Copy build artifact from pipeline
COPY build/ /usr/share/nginx/html
# COPY build/ /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]

