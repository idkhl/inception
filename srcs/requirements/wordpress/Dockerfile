FROM debian:bullseye

RUN apt update && apt install -y \
    php php-fpm php-mysql curl mariadb-client unzip && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
RUN curl -O https://wordpress.org/latest.tar.gz && \
    tar -xzf latest.tar.gz && \
    mv wordpress/* . && \
    rm -rf wordpress latest.tar.gz

COPY tools/wordpress.sh /wordpress.sh
RUN chmod +x /wordpress.sh

CMD ["/wordpress.sh"]

EXPOSE 9000
