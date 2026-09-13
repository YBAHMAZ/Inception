# Explain every environment variables:

- `DB_NAME`: name of database
- `MARIADB_USER`: name of the database user
- `MARIADB_HOST`: host of mariadb
- `URL`: <!--! Delete -->
- `ADMIN_USER`: name of wordpress admin user
- `USER_LOGIN`: name of wordpress normal user
- `MARIADB_PORT`: port of mariadb
- `NGINX_PORT`: port of nginx
- `WP_PORT`: port of wordpress
- `MARIADB_PASSWORD`: password of the database
- `ADMIN_PSSWD`: password of wordpress admin user
- `USER_PSSWD`: password of wordpress normal user
- `ROOT_PSSWD`: password of root

<br>

# Build and launch the project:

### Run services:

Before running, you must copy `.env`:

```
cp ../.env srcs/
```

This file contains the variables needed by the services.

<br>

To run the services (must be in the root repository), use:

```
make
```

or

```
make up
```

### Stop Services:

To stop and remove containers use:

```
make down
```

To stop, remove containers and volumes use:

```
make clean
```

To stop, remove containers, volumes and cash use:

```
make fclean
```

To Restart use :

```
make re
```
<br>

# Docker Compose Commands:


To run services:

```
docker compose -f srcs/docker-compose.yml up
```

To stop containers use:

```
docker compose -f srcs/docker-compose.yml stop
```

To start containers use:

```
docker compose -f srcs/docker-compose.yml start
```

To stop and remove containers use:

```
docker compose -f srcs/docker-compose.yml down
```

To see the list of running services by using this command:

```
docker compose -f srcs/docker-compose.yml ps
```

To see logs use:

```
docker compose -f srcs/docker-compose.yml logs
```

<br>

# Docker Volumes Commands:

To create volume:
```
docker volume create <name>
```

To list all volumes:
```
docker volume ls
```

To inspect a volume (see its host path, mount info):
```
docker volume inspect <volume_name>
```

To remove a specific volume:
```
docker volume rm <volume_name>
```

<br>

# Where Project Data Is Stored and How It Persists:

### Where stored:

The project stores its persistent data in two Docker volumes, defined in `docker-compose.yml`:
- `db-data`: contains database files
- `wp-data`: contains wordpress files

Physically, these volumes are stored on the **host machine**, not inside the containers, at a fixed path defined for this project:
- /home/ybahmaz/data/db
- /home/ybahmaz/data/wp

### How persistence works:

By default, anything written inside a container's own filesystem is **lost** when that container is removed — containers are meant to be disposable. Volumes solve this by living **outside** the container's lifecycle:

1. The `wordpress` and `mariadb` containers write their data into paths mounted from these volumes (e.g. `/var/www/html` and `/var/lib/mysql` respectively).
2. Because the actual data sits on the host filesystem (via the volume), it survives even if the container is stopped, removed, or rebuilt.
3. The next time the containers start, they mount the same volumes again and pick up right where the data left off — no reinstallation of WordPress, no lost articles or users.