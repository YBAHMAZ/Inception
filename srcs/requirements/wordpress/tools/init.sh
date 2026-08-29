#!/bin/bash

set -e

if [ -z $MARIADB_HOST ] || \
	[ -z $MARIADB_USER ] || \
	[ -z $MARIADB_PASSWORD ] || \
	[ -z $DB_NAME ] || \
	[ -z $URL ] || \
	[ -z $ADMIN_USER ] || \
	[ -z $ADMIN_PSSWD ] || \
	[ -z $USER_LOGIN ] || \
	[ -z $USER_PSSWD ];
then
	echo "Variables are unset or empty string" && exit 1
fi

until mariadb \
    -h "$MARIADB_HOST" \
    -u"$MARIADB_USER" \
    -p"$MARIADB_PASSWORD" \
    -e "SELECT 1" "$DB_NAME" >/dev/null 2>&1
do
    sleep 2
done

if [ ! -f /var/www/html/wordpress/wp-config.php ]; then
	wp config create \
		--dbname=$DB_NAME \
		--dbuser=$MARIADB_USER \
		--dbpass=$MARIADB_PASSWORD \
		--dbhost=$MARIADB_HOST \
		--path="/var/www/html/wordpress" \
		--allow-root >/dev/null 2>&1
fi

wp core install \
	--url=$URL \
	--title="Inception Project" \
	--admin_user=$ADMIN_USER \
	--admin_password=$ADMIN_PSSWD \
	--admin_email="inception42@gmail.com" \
	--path="/var/www/html/wordpress" \
	--allow-root >/dev/null 2>&1

if ! wp user get $USER_LOGIN \
	--path="/var/www/html/wordpress" \
	--allow-root >/dev/null 2>&1
then 
	wp user create \
		$USER_LOGIN \
		"docker42@gmail.com" \
		--user_pass=$USER_PSSWD \
		--path="/var/www/html/wordpress" \
		--allow-root >/dev/null 2>&1
fi

exec php-fpm8.2 -F