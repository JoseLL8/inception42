*This project has been created as part of the 42 curriculum by jllamas-.*

# Inception: First Docker Project

## Description

This project serves as an introduction to Docker, developing your own dockerfiles from generic images and managing data persistence through volumes.

The subject lists a variety of services:
- **Wordpress**: The main service of the project. Most of the other services exist to support this one.
- **MariaDB**: Database storing the data of Wordpress.
- **Nginx**: Webserver forwarding Wordpress webpages through HTTPS with a configured certificate.
- **Redis (bonus)**: External cache memory for Wordpress query optimization.
- **FTP (bonus)**: File upload/download service with access to Wordpress folder.
- **Adminer (bonus)**: Service to access and manage the MariaDB database from the web browser.
- **Static (bonus)**: Serving a single static webpage. Not sure why it is included in the bonus...
- **Choice (bonus)**: For this project I used Jellyfin. It's a web multimedia player with access to Wordpress upload server, for displaying saved videos and images.

## Project description
The subject specifies to choose between either Alpine or Debian. Debian is more similar to the operating systems a user might be familiar with, such as Ubuntu. Alpine is a more niche distribution specifically made to be as lightweight as possible, and for this reason it is most often used in Docker containers, since it results in much smaller images.  
For this project Alpine was chosen. It works slightly differently from Debian and most other systems, but the difference is not that big, and the memory gains are very noticeable. It is used very often in real projects as well, there are many images that also include an "Alpine" tag.
- ### Virtual Machines vs Docker
Virtual machines are a technology that allows to execute different operating systems as "guests" on a host system that may have a different operating system. Most often, virtual machines are used because a single, specific aspect is desired of the host system, and a full replication of the target operating system is much heavier to replicate in the host.  
Docker is a more recent technology that exists to solve that problem, allowing to execute only the most basic part of the guest operating system, resulting in much lighter and manageable virtual machines that are called containers. It has grown in popularity recently thanks to the replicability and scalability allowed by the containers.
- ### Secrets vs Environment Variables
Containers often need access to passwords and/or API tokens in order to work. Unlike configuration files, this is sensible data that is better not to store as a plain file.  
Exposing this data can be done in several ways. Environment variables is one of them, and is also used for other information that might change on each deployment, such as usernames or IP addresses. However, it is not the preferred way since it is not designed for secure information, and can accidentally be exposed in logs and accessed by all processes.  
Docker secrets allows to specify the filepath in which the key is stored, instead of writing the text itself inside the configuration files. It is then mounted inside the folder "/run/secrets/" in the container with restricted access. For sensible data, it is the preferred way over environment variables.
- ### Docker Network vs Host Network
Containers often need to communicate with other containers, such as in this project, because ideally containers should only expose a single service, which most often depend on other services as well. For this, Docker offers a variety of ways of exposing container ports (all ports are unreachable by default from the outside).  
Host network mode is exactly what it sounds like, the network abstraction is removed from the container. For example, a host in the IP 1.2.3.4 is running a nginx container exposing the port 80 through HTTP. Then, the container will be accessible in the URL "http://1.2.3.4", no further configuration needed. This can have its uses, but is most often not desired, since the whole point of containers is the isolation and the fine-grained control the host has over what the containers expose.  
The default network mode (bridge) instead makes all ports unavailable by default, each one needs to be specified, and can be mapped to a different port in the host. In the previous example, maybe I already have a different service running in the port 80, so I could simply map my nginx container to the port 8000, and it would then be available in the URL "http://1.2.3.4:8000". Note that other containers can reach each other normally through hostnames equivalent to their containers if they are within the same network. As is the case in the project, my nginx container could redirect HTTP requests to a wordpress container within the same network, allowing the wordpress files to be served without exposing a single port in the container itself.
- ### Docker Volumes vs Bind Mounts
A bind mount simply consists of mounting a folder from the host machine onto the container filesystem. This way, files can be shared between them in real time. Docker volumes are persistent folders managed by Docker itself. This allows the developer to specify which folders should persist when a container is deleted. Putting mariadb as an example, the folder "/var/lib/mysql" stores the database tables and configuration, so specifying that folder as a volume will mean that data is not lost when the container goes down.  
Both ways are a way to make sure important files are not lost when a container is deleted, but whereas bind mounts need the host to track and remember where those folders are saved in its filesystem, Docker volumes are managed automatically.

## Instructions
Instructions for setting up, deploying and managing the environment are included in a different document, **DEV_DOC.md**. Instructions for using each service are explained in the document **USER_DOC.md**.

## Resources
This section is the sources for the project, relevant documentation and such.

### **Docker**
Docker is the protagonist of this project, and has very good official documentation.

- [Docker documentation](https://docs.docker.com/)
- [Docker volumes](https://docs.docker.com/engine/storage/volumes/)
- [Docker network](https://docs.docker.com/engine/network/)

**Docker Compose** is an additional layer on top of Docker, which uses a docker-compose.yaml file to specify containers, volumes, networks and secrets inside a single file. Its documentation mostly consists of how each option maps to Docker's behavior.
- [Compose docs](https://docs.docker.com/compose/)
- [Docker compose secrets](https://docs.docker.com/compose/how-tos/use-secrets/)


### **NGINX**
A lightweight webserver. The documentation in this project is mostly relevant for knowing what the config file should look like.  
- [NGINX documentation](https://nginx.org/en/docs/index.html) 
- [Configuring server with NGINX](https://nginx.org/en/docs/http/configuring_https_servers.html).
- [Beginner’s Guide](https://nginx.org/en/docs/beginners_guide.html)

### **MariaDB**
A basic database mostly used for its ease to deploy and manage.
- [Official documentation](https://mariadb.com/docs/)
- [Alpine installation guide](https://wiki.alpinelinux.org/wiki/MariaDB)


### **Wordpress**
The protagonist of the services. For ease of installation, a CMD command utility called "wp-cli" has been used alongside the official Wordpress installation.
- [Official documentation](https://wordpress.org/documentation/)
- [Alpine installation guide](https://wiki.alpinelinux.org/wiki/WordPress)
- [WP-Cli installation guide](https://make.wordpress.org/cli/handbook/guides/installing/)
- [WP-Cli command help](https://developer.wordpress.org/cli/commands/)

### **Redis (bonus)**
Used as an external cache memory for wordpress.
- [Redis configuration](https://redis.io/docs/latest/operate/oss_and_stack/management/config/)
- [Wordpress Redis integration](https://wordpress.org/plugins/wp-redis/)

### **Adminer (bonus)**
Access to the database through webbrowser.
- [Official page](https://www.adminer.org/)

### **FTP (bonus)**
FTP server with direct access to Wordpress folder. vsftpd was the software used.
- [Alpine configuration guide](https://wiki.alpinelinux.org/wiki/FTP)

### **Jellyfin (bonus)**
Webbrowser media player. An additional CMD utility was used for automation, **Jellyroller**.
- [Official documentation](https://jellyfin.org/docs/)
- [Jellyroller repo](https://github.com/LSchallot/JellyRoller)

### **Static (bonus)**
The Dockerfile itself is quite simple. There is not much to explain. As for the webpage itself, it is reused from my webserv project. Efficient, is it not?

### **Others**
Ideally, the main service of a container would run as the first process (PID 1) and stop upon receiving a signal. Some processes, however don't stop correctly, such as Adminer, and need to be timed out every time before stopping.  
Tini is a small wrapper for other programs that solves this, catching signals and stopping the child program immediately. It is specifically designed for containers.
- [Tini Github repo](https://github.com/krallin/tini)

### **AI Usage**
This project utilized Copilot (basic) mainly for the templates of the configuration files needed for nginx, wordpress and redis.  
It was also helpful in the development of the Jellyfin image, since there was not much documentation on how to automate a Jellyfin installation.  
Lastly, it was useful for the scripts in charge of automatizing project deployment and cleanup, such as wiping volume files or generating a certificate automatically.
Other than that, AI has not been used in this project. That's right, I wrote this manually despite knowing no one would read this, mainly because I like writing documentation :^]