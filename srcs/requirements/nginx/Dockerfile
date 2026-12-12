FROM alpine:3.23

#curl for local healthcheck
RUN apk add --no-cache nginx curl
EXPOSE 443

RUN mkdir /www
RUN chown nginx /www

COPY config/default.conf /defaults/
COPY config/bonus.conf /defaults/

COPY --chmod=0500 tools/init.sh /defaults

COPY --chown=nginx config/inception.pem /etc/nginx
COPY --chown=nginx config/inception.key /etc/nginx

ENTRYPOINT /defaults/init.sh