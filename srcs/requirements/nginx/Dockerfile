FROM debian:bookworm

RUN apt-get update && \
	apt-get install nginx openssl -y && \
	rm -rf /var/lib/apt/lists/*

COPY conf/nginx.conf /etc/nginx/nginx.conf

COPY --chmod=755 ./tools/script.sh /script.sh

ENTRYPOINT [ "/script.sh" ]
# CMD ["nginx", "-g", "daemon off;"]
