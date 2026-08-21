FROM debian:bookworm

RUN apt-get update && \
	apt-get install php8.2-fpm php8.2-mysql curl mariadb-client -y && \
	rm -rf /var/lib/apt/lists/*

RUN sed -i 's|^listen = .*|listen = 9000|' \
    /etc/php/8.2/fpm/pool.d/www.conf

WORKDIR /var/www/html

RUN curl -fsSLO https://wordpress.org/latest.tar.gz && \
	tar -xzf latest.tar.gz && \
	rm -rf latest.tar.gz && \
	chown -R www-data:www-data /var/www/html/wordpress

CMD ["php-fpm8.2", "-F"]

