#!/bin/bash

set -e

if [ -z $NGINX_PORT ] || [ -z $WP_PORT ]; then
	echo "Variables are unset or empty string" && exit 1
fi

mkdir -p /etc/nginx/ssl
openssl req -x509 -nodes -days 365 \
    -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/private.key \
    -out /etc/nginx/ssl/certificate.crt \
    -subj "/CN=ybahmaz.42.fr:${NGINX_PORT}"

if ! grep -q "listen ${NGINX_PORT}" /etc/nginx/nginx.conf; then
    sed -i "s|listen [0-9]*|listen ${NGINX_PORT}|" /etc/nginx/nginx.conf
fi

if ! grep -q "fastcgi_pass wordpress:${WP_PORT}" /etc/nginx/nginx.conf; then
    sed -i "s|fastcgi_pass wordpress:[0-9]*|fastcgi_pass wordpress:${WP_PORT}|" /etc/nginx/nginx.conf
fi

exec nginx -g "daemon off;"