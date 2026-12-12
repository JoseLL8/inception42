FROM alpine:3.23

#php84-xml php84-simplexml php84-xmlreader php84-xmlwriter php84-dom php84-mbstring php84-curl
RUN apk add --no-cache php84 php84-fpm php84-iconv php84-json php84-phar php84-mysqli php84-tokenizer mariadb-client redis #redis for redis-cli

#RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN wget https://github.com/wp-cli/wp-cli/releases/download/v2.12.0/wp-cli-2.12.0.phar
RUN chmod 755 wp-cli-2.12.0.phar && mv wp-cli-2.12.0.phar /usr/local/bin/wp
RUN mkdir -p /var/www/html
RUN addgroup -S wordpress && adduser -S wordpress -G wordpress
RUN chown -R wordpress:wordpress /var/www/html
RUN chown -R wordpress:wordpress /var/log/php84
USER wordpress
RUN mkdir -p /var/www/html/wp-content/uploads #create manually so volume creation does not leave folder owner as root
COPY --chown=wordpress config/www.conf /etc/php84/php-fpm.d/
COPY --chown=wordpress config/php.ini /etc/php84/

WORKDIR /var/www/html
RUN wp core download

COPY --chown=wordpress --chmod=500 tools/init.sh /defaults/
ENTRYPOINT [ "/bin/sh", "/defaults/init.sh" ]

#https://linux.die.net/man/8/php-fpm
#CMD ["php-fpm84", "-F", "--allow-to-run-as-root"]