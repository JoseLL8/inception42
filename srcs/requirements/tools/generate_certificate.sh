#!/bin/sh

openssl req -x509 -newkey rsa:4096 -nodes -keyout srcs/requirements/nginx/config/inception.key -out srcs/requirements/nginx/config/inception.pem -sha256 -days 42 -subj "/C=ES/ST=Madrid/L=Telefonica/O=42Madrid/CN=${DOMAIN_NAME}" || echo "Certificate generation failed"