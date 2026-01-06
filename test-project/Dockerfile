FROM nginx:alpine

LABEL maintainer="Stepan <stepan@example.com>"
LABEL version="1.0"
LABEL description="Simple nginx web app with only index.html"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
