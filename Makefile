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

clean:
	$(COMPOSE) down --rmi all -v
	sudo rm -rf $(DATA_DIR)

fclean: clean
	docker system prune -f

re: fclean all
