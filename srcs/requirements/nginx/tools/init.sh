#!/bin/sh

if [ "$BONUS" = "1" ]; then
    cp /defaults/bonus.conf /etc/nginx/http.d/default.conf
else
    cp /defaults/default.conf /etc/nginx/http.d/default.conf
fi

chown nginx /etc/nginx/http.d/default.conf

#generate certificate
#if [ ! -f /etc/nginx/inception.pem ]; then #todo move to makefile
#    openssl req -x509 -newkey rsa:4096 -nodes -keyout /etc/nginx/inception.key -out /etc/nginx/inception.pem -sha256 -days 42 -subj "/C=ES/ST=Madrid/L=Telefonica/O=42Madrid/CN=${DOMAIN_NAME}" || echo "Certificate generation failed"
#    chown nginx /etc/nginx/inception.pem
#    chown nginx /etc/nginx/inception.key
#fi

echo "Starting nginx..."
exec nginx -g "daemon off;"