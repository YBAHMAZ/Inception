#!/bin/bash

set -e

if [ -z "$MARIADB_HOST" ] || [ -z "$MARIADB_USER" ] || \
	[ -z "$MARIADB_PASSWORD" ] || [ -z "$DB_NAME" ] || \
	[ -z "$URL" ] || [ -z "$ADMIN_USER" ] || \
	[ -z "$ADMIN_PSSWD" ] || [ -z "$USER_LOGIN" ] || \
	[ -z "$USER_PSSWD" ] || [ -z "$MARIADB_PORT" ] || \
	[ -z "$NGINX_PORT" ] || [ -z "$WP_PORT" ];
then
	echo "Variables are unset or empty string" && exit 1
fi

sed -i "s|^listen = .*|listen = ${WP_PORT}|" /etc/php/8.2/fpm/pool.d/www.conf

until mariadb \
    -h "$MARIADB_HOST" \
    -u"$MARIADB_USER" \
    -p"$MARIADB_PASSWORD" \
	-P"$MARIADB_PORT" \
    -e "SELECT 1" "$DB_NAME"
do
    sleep 2
done

if [ ! -f /var/www/html/wordpress/wp-config.php ]; then
	wp config create \
		--dbname="$DB_NAME" \
		--dbuser="$MARIADB_USER" \
		--dbpass="$MARIADB_PASSWORD" \
		--dbhost="$MARIADB_HOST":"$MARIADB_PORT" \
		--path="/var/www/html/wordpress" \
		--allow-root
fi

wp core install \
	--url="$URL:$NGINX_PORT" \
	--title="Inception Project" \
	--admin_user=$ADMIN_USER \
	--admin_password=$ADMIN_PSSWD \
	--admin_email="inception42@gmail.com" \
	--path="/var/www/html/wordpress" \
	--allow-root

if ! wp user get $USER_LOGIN \
	--path="/var/www/html/wordpress" \
	--allow-root
then 
	wp user create \
		$USER_LOGIN \
		"docker42@gmail.com" \
		--user_pass=$USER_PSSWD \
		--path="/var/www/html/wordpress" \
		--allow-root
fi

exec php-fpm8.2 -F