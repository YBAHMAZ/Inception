DB_DIR = /home/ybahmaz/data/db

WP_DIR = /home/ybahmaz/data/wp

DATA_DIR = /home/ybahmaz/data/

IMAGES = nginx:1337 mariadb:1337 wordpress:1337

COMPOSE = docker compose -f ./srcs/docker-compose.yml

all: create up

create:
	mkdir -p $(DB_DIR) $(WP_DIR)

up: create
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

clean: down

fclean:
	$(COMPOSE) down --rmi all -v
	rm -rf $(DATA_DIR)

re: fclean all
