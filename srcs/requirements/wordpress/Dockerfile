FROM debian:bookworm

RUN apt-get update && \
	apt-get install php8.2-fpm php8.2-mysql curl mariadb-client -y && \
	rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN curl -LO https://wordpress.org/latest.tar.gz && \
	tar -xzf latest.tar.gz && \
	rm -rf latest.tar.gz && \
	curl -OL https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp

COPY --chmod=755 ./tools/init.sh /init.sh

ENTRYPOINT [ "/init.sh" ]