#!/bin/sh

if [ ! -f /run/secrets/ftp_password ]; then
    echo "FTP pass not found, exiting..."
    exit 1
fi

FTP_PASS=$(cat /run/secrets/ftp_password)

adduser -h /wordpress -D ${FTP_USER}

echo "ftpuser:${FTP_PASS}" | chpasswd

#only allow configured user through ftp
echo ${FTP_USER} > /etc/vsftpd/user_list
#chown -R ${FTP_USER} /wordpress #not necessary?

exec tini -- vsftpd /etc/vsftpd/vsftpd.conf