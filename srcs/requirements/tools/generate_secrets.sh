#!/bin/sh
mkdir -p secrets

openssl rand -base64 32 > secrets/mariadb_local_password.txt
openssl rand -base64 32 > secrets/mariadb_wordpress_password.txt
openssl rand -base64 32 > secrets/mariadb_adminer_password.txt

openssl rand -base64 32 > secrets/wordpress_admin_password.txt
openssl rand -base64 32 > secrets/wordpress_author_password.txt
openssl rand -base64 32 > secrets/wordpress_subscriber_password.txt

openssl rand -base64 32 > secrets/redis_password.txt

openssl rand -base64 32 > secrets/ftp_password.txt

openssl rand -base64 32 > secrets/jellyfin_password.txt
#openssl rand -base64 32 > secrets/jellyfin_old_password.txt #fixed

touch secrets/.generated #for makefile dependency checking