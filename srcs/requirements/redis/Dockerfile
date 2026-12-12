FROM alpine:3.23

RUN apk add --no-cache redis

USER redis
WORKDIR /defaults

COPY --chown=redis:redis --chmod=0500 tools/init.sh /defaults/

#runtime config of redis password
ENTRYPOINT /defaults/init.sh

#to disable warning in deployment host machine: https://redis.io/docs/latest/develop/get-started/faq/#background-saving-fails-with-a-fork-error-on-linux

#for checking that its working from container cmd, use commands like:
#redis-cli MONITOR
#redis-cli KEYS "*"
#redis-cli DBSIZE