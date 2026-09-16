# What services are provided:

* `NGINX`: is a web server software. It's used to serve websites, handle incoming HTTP requests, and can also act as a reverse proxy
* `WordPress/PHP-FPM`: WordPress is a software that lets people create and manage websites without needing to write code, while PHP-FPM is the process manager that executes PHP code on a web server
* `Mariadb`: is a database management that used to store, manage and retrieve data using SQL
* `Adminer`: is a database management in a single php file
* `Website`: is just a static website served by nginx

<br>

# Start and stop the project:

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

# Access the website:

To access the website visit in browser:

```
https://ybahmaz.42.fr
```

To access the administration panel:

```
https://ybahmaz.42.fr/wp-admin
```
<br>

# Locate and manage credentials:

To set variables, add these variables to `.env`:
- `DB_NAME`: name of database
- `MARIADB_USER`: name of the database user
- `MARIADB_HOST`: host of mariadb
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

# Check that the services are running correctly:

You can see the list of running services by using this command:

```
docker ps
```