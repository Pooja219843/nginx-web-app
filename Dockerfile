FROM --platform=linux/amd64 nginx:latest
# Remove default Nginx index file
RUN rm -rf /usr/share/nginx/html/*

# Copy everything from local 'site' folder to Nginx HTML directory
COPY site/ /usr/share/nginx/html/

# Expose port 80 (default for Nginx)
EXPOSE 80

# No CMD needed — base image already starts nginx
