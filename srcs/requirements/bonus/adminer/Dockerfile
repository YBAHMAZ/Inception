FROM debian:bookworm

RUN apt-get update && \
	apt-get install php8.2-fpm php8.2-mysql curl mariadb-client -y && \
	rm -rf /var/lib/apt/lists/*

RUN sed -i 's|^listen = .*|listen = 2005|' /etc/php/8.2/fpm/pool.d/www.conf && \
	mkdir -p /var/www/html/adminer

WORKDIR /var/www/html/adminer

RUN curl -o adminer.php -L https://www.adminer.org/latest.php
	# chown www-data:www-data adminer.php

CMD [ "php-fpm8.2", "-F" ]