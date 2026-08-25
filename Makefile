DB_DATA = /home/ybahmaz/data/db

WP_DATA = /home/ybahmaz/data/wp

DATA = /home/ybahmaz/data/

IMAGES = nginx:1337 mariadb:1337 wordpress:1337

YML_FILE = ./srcs/docker-compose.yml

all: create up

create:
	mkdir -p $(DB_DATA) $(WP_DATA)

up:
	docker compose -f $(YML_FILE) up -d

down:
	docker compose -f $(YML_FILE) down

clean: down

fclean: clean
	docker rmi $(IMAGES)
	rm -rf $(DATA)

re: fclean all
