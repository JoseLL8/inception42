FROM alpine:3.23

#tini is for properly handling signals, since php -S doesnt shutdown correctly https://github.com/krallin/tini
RUN apk add --no-cache php php-mysqli php84-session tini

RUN adduser -D adminer
USER adminer
WORKDIR /var/www/html
RUN wget https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php -O /var/www/html/index.php

ENTRYPOINT [ "tini", "--", "php", "-S", "0.0.0.0:8080", "-t", "/var/www/html" ]