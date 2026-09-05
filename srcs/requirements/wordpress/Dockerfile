FROM debian:bookworm

RUN apt-get update && \
	apt-get install php8.2-fpm php8.2-mysql curl mariadb-client -y && \
	rm -rf /var/lib/apt/lists/*

# RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/8.2/fpm/pool.d/www.conf

WORKDIR /var/www/html

RUN curl -fsSLO https://wordpress.org/latest.tar.gz && \
	tar -xzf latest.tar.gz && \
	rm -rf latest.tar.gz && \
	# chown -R www-data:www-data /var/www/html/wordpress && \
	curl -OL https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp

COPY --chmod=755 ./tools/init.sh /init.sh

# RUN chmod +x /init.sh

ENTRYPOINT [ "/init.sh" ]