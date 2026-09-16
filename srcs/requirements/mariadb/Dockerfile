FROM debian:bookworm

RUN apt-get update && \
	apt-get install mariadb-server -y

RUN mkdir -p /run/mysqld && \
	chown -R mysql:mysql /run/mysqld

COPY --chmod=755 tools/add_user.sh /add_user.sh

ENTRYPOINT ["/add_user.sh"]