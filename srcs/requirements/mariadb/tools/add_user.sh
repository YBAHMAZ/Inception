#!/bin/bash

set -e

if [ -z "$DB_NAME" ] || \
    [ -z "$MARIADB_USER" ] || \
    [ -z "$MARIADB_PASSWORD" ] || \
    [ -z "$ROOT_PSSWD" ] || \
    [ -z "$MARIADB_PORT" ];
then
	echo "Variables are unset or empty string" && exit 1
fi

if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql

    mariadbd --user=mysql --skip-networking &

    pid="$!"

    until mariadb-admin ping --silent; do
        sleep 1
    done

    mariadb -u root -e "
    ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PSSWD';
    CREATE DATABASE IF NOT EXISTS \`$DB_NAME\`;
    CREATE USER IF NOT EXISTS '$MARIADB_USER'@'%' IDENTIFIED BY '$MARIADB_PASSWORD';
    GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$MARIADB_USER'@'%';
    FLUSH PRIVILEGES;
    "

    kill "$pid"

    wait "$pid"

fi

exec mariadbd -P "$MARIADB_PORT" --user=mysql --bind-address=0.0.0.0