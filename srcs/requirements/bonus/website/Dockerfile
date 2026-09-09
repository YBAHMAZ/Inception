FROM debian:bookworm

RUN apt-get update && \
	apt-get install nginx -y && \
	rm -rf /var/lib/apt/lists/*
    
RUN mkdir -p /var/www/html/website

WORKDIR /var/www/html/website

COPY conf/nginx.conf /etc/nginx/conf.d/nginx.conf

COPY index.html index.html

CMD [ "nginx", "-g", "daemon off;" ]