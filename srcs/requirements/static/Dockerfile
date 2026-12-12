FROM alpine:3.23

RUN apk add --no-cache python3 tini

WORKDIR /site

COPY website/ .

ENTRYPOINT ["tini", "--", "python3", "-m", "http.server", "8080"]