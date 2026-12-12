FROM alpine:3.23

#install iproute2 for ss for healthcheck
#pam needed for user login with ftp server
RUN apk add --no-cache linux-pam vsftpd tini iproute2

COPY config/vsftpd.conf /etc/vsftpd/vsftpd.conf
COPY config/pam /etc/pam.d/vsftpd

#empty folder for vsftpd secure config
RUN mkdir -p /var/run/vsftpd/empty

COPY --chmod=0500 tools/init.sh /defaults/init.sh
#RUN chown -R ftp_user /wordpress

ENTRYPOINT [ "/bin/sh", "/defaults/init.sh" ]