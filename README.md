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

* Runs consistently across different machines ("works on my machine" → "works everywhere")
* Containers are isolated, apps and their dependencies don't conflict with each other or the host system
* Lightweight, faster and leaner than full virtual machines, since containers share the host kernel
* A Dockerfile defines the exact environment, so anyone can rebuild it identically

### Sources included in the project:

```
.
├── Makefile
├── README.md
└── srcs
    ├── docker-compose.yml
    └── requirements
        ├── bonus
        │   ├── adminer
        │   │   └── Dockerfile
        │   └── website
        │       ├── conf
        │       │   └── nginx.conf
        │       ├── Dockerfile
        │       └── static_web.html
        ├── mariadb
        │   ├── Dockerfile
        │   └── tools
        │       └── add_user.sh
        ├── nginx
        │   ├── conf
        │   │   └── nginx.conf
        │   ├── Dockerfile
        │   └── tools
        │       └── script.sh
        └── wordpress
            ├── Dockerfile
            └── tools
                └── init.sh
```

### Main design choices:

* Custom-built images: every Dockerfile starts from a minimal base image `debian:bookworm` and installs only what's strictly needed
* One service per container: `NGINX`, `WordPress/PHP-FPM`, and `MariaDB` each run in isolated
* Persistent data via volumes: WordPress files and the MariaDB database are stored outside the containers so data survives rebuilds/restarts.
* A single docker-compose.yml defines build context, network, volumes, and dependencies between services, making the whole stack reproducible with one command.

### Virtual Machines vs Docker

|                       | Virtual Machines                                                   | Docker |
|-----------------------|---------------------------------------------------------------------|--------|
| Virtualization level  | Hardware-level — each VM runs a full guest OS with its own kernel | OS-level — containers share the host kernel |
| Resource usage        | Heavy (GBs of RAM/disk per VM)                                     | Lightweight (MBs, shares host resources) |
| Boot time             | Minutes                                                            | Seconds |
| Isolation             | Very strong (separate kernel = stronger security boundary)        | Weaker (shared kernel = smaller isolation boundary) |
| Portability           | Less portable, larger images to move around                       | Highly portable, images are small and fast to distribute |
| Use case fit          | Running different OS types, strong isolation needs                | Running many lightweight, isolated services efficiently |