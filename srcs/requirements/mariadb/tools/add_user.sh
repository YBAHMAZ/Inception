#!/bin/bash

set -e

if [ -z $DB_NAME ] || \
    [ -z $MARIADB_USER ] || \
    [ -z $MARIADB_PASSWORD ];
then
	echo "Variables are unset or empty string" && exit 1
fi

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
fi

mysqld --user=mysql --skip-networking &

pid="$!"

until mariadb-admin ping --silent; do
    sleep 1
done

mariadb -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${ROOT_PSSWD}'; FLUSH PRIVILEGES;"
mariadb -u root -p$ROOT_PSSWD -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME};"
mariadb -u root -p$ROOT_PSSWD -e "CREATE USER IF NOT EXISTS '${MARIADB_USER}'@'%' IDENTIFIED BY '${MARIADB_PASSWORD}';"
mariadb -u root -p$ROOT_PSSWD -e "GRANT ALL PRIVILEGES ON *.* TO '${MARIADB_USER}'@'%'; FLUSH PRIVILEGES"

kill "$pid"

wait "$pid"

exec mysqld --user=mysql --bind-address=0.0.0.0