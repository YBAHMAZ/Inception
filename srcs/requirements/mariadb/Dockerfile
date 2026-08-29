FROM debian:bookworm

RUN apt-get update && \
	apt-get install mariadb-server -y && \
	rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/mysqld && \
	chown -R mysql:mysql /run/mysqld

# CMD ["mysqld", "--user=mysql"]
COPY tools/add_user.sh /add_user.sh

RUN chmod +x /add_user.sh

ENTRYPOINT ["/add_user.sh"]