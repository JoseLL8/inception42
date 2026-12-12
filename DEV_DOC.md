
# Developer Document: Inception

## How to set up the environment from scratch
Most of the configuration files, secrets, certificates, etc... are generated automatically or already bundled with the project. There is one exception, which is the configuration password for Jellyfin and cannot be automatically generated, since the subject specifically forbids from including sensitive information in the repository.  
Note that this password is only used during the first setup of the container, and afterwards does not grant any access to the container or its services.

## Build and launch the project
Using the Makefile  (*make* or *make bonus*) will configure and start the services, no further input is needed beyond what is specified in the previous section. Running the project for the first time will necessitate building the images first, which will take longer time.

## Use relevant commands to manage the containers and volumes
For managing containers:
- **docker ps** will list all currently running containers
- **docker start <container-id>** will start the specified container
- **docker stop <container-id>** will stop the specified container
- **docker rm <container-id>** will delete the specified container, only if it's not running
- **docker exec <container-id> <command>** will execute the specified command inside the container
- **docker exec -it -u <user> <container> sh** will open a shell in the specified container, with the session of the user
- **docker run --rm -it alpine:<tag> /bin/sh** will open a shell in a brand new alpine container, useful for testing

For managing volumes:
- **docker volume ls** will list all existing volumes
- **docker volume inspect <volume-id>** will return more details on the specified volume
- **docker volume rm <volume-id>** will delete the specified volume, only if no existing containers depend upon it

Additionally, the command **make clean** will stop and remove existing containers. **make fclean** will also remove the volumes, deleting any existing data.

## Identify where the project data is stored and how it persists
There are several different volumes:
- **db-data** stores the folder /var/lib/mysql from the MariaDB container. This is where all of the user information from Wordpress is stored.
- **wp-data** stores the Wordpress folder from the container. It is shared with the FTP container, for remote access.
- **wp-uploads** is the uploads folder from Wordpress. It is shared with the FTP container for remote access, and also with the Jellyfin container for viewing uploaded contents.
- **jf-config** and **jf-data** store all of the existing configuration from the Jellyfin container, each pointing to a different folder