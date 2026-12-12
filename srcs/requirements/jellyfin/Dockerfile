#FROM alpine:3.23 AS build

#first install cmd utility with cargo to delete toolchain later
#RUN apk add --no-cache cargo
#RUN cargo install --git https://github.com/LSchallot/JellyRoller

#FROM alpine:3.23 AS final
FROM alpine:3.23

RUN apk add --no-cache jellyfin jellyfin-web ffmpeg expect #ffmpeg needed for codecs, expect used for automated setup

#RUN adduser -D jellyfin
#USER jellyfin

#jellyfin-web folder is installed in the path /usr/share/webapps/jellyfin-web, jellyfin searchs by default in /usr/lib/jellyfin/jellyfin-web
COPY config/jellyfin /defaults/config
COPY config/db/data /defaults/data
COPY --chmod=0500 tools/init.sh /defaults/
COPY --chmod=0500 tools/configure-jellyroller.sh /defaults/
#COPY --chown=jellyfin config/jellyfin /defaults/config
#COPY --chown=jellyfin config/db/data /defaults/data
#COPY --chown=jellyfin --chmod=0500 tools/init.sh /defaults/
#COPY --chown=jellyfin --chmod=0500 tools/configure-jellyroller.sh /defaults/

#COPY --from=build --chmod=0500 /root/.cargo/bin/jellyroller /bin/

#copy precompiled executable to save time
COPY --chmod=0500 tools/jellyroller /bin/

ENTRYPOINT /bin/sh /defaults/init.sh