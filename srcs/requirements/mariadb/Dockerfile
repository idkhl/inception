FROM debian:bullseye

RUN apk update && apk add --no-cache mariadb mariadb-client

COPY tools/init.sql /docker-entrypoint-initdb.d/

VOLUME /var/lib/mysql

EXPOSE 3306

