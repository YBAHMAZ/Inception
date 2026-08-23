#!/bin/bash

set -e

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
fi

mysqld --user=mysql --skip-networking &

pid="$!"

until mariadb-admin ping --silent; do
    sleep 1
done

mariadb -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME};"

mariadb -e "CREATE USER IF NOT EXISTS '${MARIADB_USER}'@'${MARIADB_HOST}' IDENTIFIED BY '${MARIADB_PASSWORD}';"

mariadb -e "GRANT ALL PRIVILEGES ON *.* TO '${MARIADB_USER}'@'${MARIADB_HOST}';"

mariadb -e "FLUSH PRIVILEGES;"

kill "$pid"

wait "$pid"

exec mysqld --user=mysql --bind-address=0.0.0.0