FROM debian:bookworm

RUN apt-get update && \
	apt-get install php8.2-fpm php8.2-mysql curl mariadb-client -y && \
	rm -rf /var/lib/apt/lists/*

RUN sed -i 's|^listen = .*|listen = 2005|' /etc/php/8.2/fpm/pool.d/www.conf

WORKDIR /var/www/html

RUN curl -fsSLO https://www.adminer.org/latest.php