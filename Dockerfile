# Use Nginx web server
FROM nginx:alpine

# Copy portfolio files to Nginx web directory
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Copy images and assets
COPY assets/ /usr/share/nginx/html/assets/

# Expose web server port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
