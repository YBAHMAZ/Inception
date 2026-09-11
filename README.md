_This project has been created as part of the 42 curriculum by ybahmaz_

```
██╗███╗   ██╗ ██████╗███████╗██████╗ ████████╗██╗ ██████╗ ███╗   ██╗
██║████╗  ██║██╔════╝██╔════╝██╔══██╗╚══██╔══╝██║██╔═══██╗████╗  ██║
██║██╔██╗ ██║██║     █████╗  ██████╔╝   ██║   ██║██║   ██║██╔██╗ ██║
██║██║╚██╗██║██║     ██╔══╝  ██╔═══╝    ██║   ██║██║   ██║██║╚██╗██║
██║██║ ╚████║╚██████╗███████╗██║        ██║   ██║╚██████╔╝██║ ╚████║
╚═╝╚═╝  ╚═══╝ ╚═════╝╚══════╝╚═╝        ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝
```
<br>

# Description:

**Inception** is a 42 School system administration project whose objective is to deploy a fully functional web infrastructure inside a linux virtual machine, using docker Compose exclusively.<br>
Every service must be isolated in its own container, built from a custom Dockerfile (no pulling pre-built application images), wired together over a private docker bridge network, and persisted via docker volumes stored under `/home/<login>/data`

<br>

# Instructions:

### Install docker & docker dompose:

Check first if you have 'Docker' and 'Docker Compose' installed. If not, install them

### Fill in the Variables:

Before running the services, you'll find a file named `.env` with some empty variables, and you can change the others as well. You must fill them in. If you run the services without doing so, you will encounter errors

### Run services:

To run containers use make command like this:
```sh
make
```
or:
```sh
make up
```

<br>

# Resources:

### Documentation:

* Docker docs: https://docs.docker.com
* TLS & SSL: https://nginx.org/en/docs/http/configuring_https_servers.html#certificate_with_several_names
* Wordpress CLI: https://developer.wordpress.org/cli/commands
* Mariadb: https://mariadb.com/docs/server
* Adminer: https://www.adminer.org/en

### AI use:

* Improving the clarity and structure of the `README`
* Searching and identifying relevant documentation and learning resources

<br>

# Project Description:

Before explaining the use of Docker, we need to know what Docker is?<br>
Docker is a platform that lets you package an application together with everything it needs to run code, libraries, dependencies, and configuration into a lightweight, portable unit called a `container`.

### Why Use Docker:

