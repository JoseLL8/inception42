FROM alpine:3.23

#install mariadb-client for locally connecting through shell
RUN apk add --no-cache mariadb mariadb-client openrc

#config
RUN mariadb-install-db --user=mysql --datadir=/var/lib/mysql
RUN mkdir /run/mysqld
RUN chown -R mysql:mysql /run/mysqld

RUN mkdir /run/openrc
RUN touch /run/openrc/softlevel

COPY config/mariadb-server.cnf /etc/my.cnf.d/

WORKDIR /mysql
COPY --chown=mysql:mysql --chmod=0500 tools/init.sh /defaults/

ENTRYPOINT /defaults/init.sh