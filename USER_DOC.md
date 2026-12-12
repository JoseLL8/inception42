# User Document: Inception

## What services are provided by the stack
- **Wordpress**: The main service of the project. Most of the other services exist to support this one.
- **MariaDB**: Database storing the data of Wordpress.
- **Nginx**: Webserver forwarding Wordpress webpages through HTTPS with a configured certificate.
- **Redis (bonus)**: External cache memory for Wordpress query optimization.
- **Jellyfin (bonus)**: Web multimedia player with access to Wordpress upload server, for displaying saved videos and images.
- **FTP (bonus)**: File upload/download service with access to Wordpress folder.
- **Adminer (bonus)**: Service to access and manage the MariaDB database from the web browser.
- **Static (bonus)**: Serving a single static webpage. Not sure why it is included in the bonus...

## Start and stop the project
Using the Makefile for this is recommended. The command *make* or *make bonus* will start the project and all of the containers. If *make* is used, the containers relevant to the project bonus will be excluded.  
*make clean* will stop the project. *make fclean* will also delete the persistent data, only use this if you want to reset the project back to the initial state.

## Locate and manage credentials
Usernames should be specified inside the .env file located in the root folder of the project. A template file .env.example is provided for showing what variables need to be defined.
Passwords will be generated automatically inside the *secrets* folder when first starting the project. Each password will be stored in a .txt file with a descriptive name. For example, the password needed for Wordpress administration will be in the *wordpress_admin_password.txt*  
If changing a username is desired, it should be edited in the .env file. For a password, the relevant .txt file should be changed.

## Access the website and the administration panel
Username and password configuration are discussed in the previous section. The website is accessible at the URL *https://jllamas-.42.fr*  
- For gaining access to the admin dashboard, use the URL  *https://jllamas-.42.fr/wp-admin/*
- The static website will be available at the URL *https://jllamas-.42.fr/static/*
- Adminer can be accessed from the URL *https://jllamas-.42.fr/adminer/*
- Jellyfin can be accessed from *https://jllamas-.42.fr/jellyfin/*

## Check that the services are running correctly
Each service is provided with an automated healthcheck. Using commands such as *docker ps* or *docker compose ps* will list all of the containers. If running correctly, they should all be displayed as "Up" and "Healthy". If the service inside the container is failing, it will display "Unhealthy" instead, and if the container itself crashes, it will not be "Up" but "Stopped".
- nginx is the reverse proxy serving all the other webpages, if it goes down, none of the webpages will be accessible
- wordpress, adminer, jellyfin and static each have their own webpages, if they are working then their webpages should be accessible (unless nginx is down)
- mariadb status can be checked from either wordpress or adminer showing connection errors to the database
- ftp can be checked through the CMD client "lftp", with the command "lftp <username>@<host>"