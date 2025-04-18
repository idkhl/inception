FROM debian:bullseye

RUN apt update && apt install -y \
    php php-fpm php-mysql curl mariadb-client unzip && \
    rm -rf /var/lib/apt/lists/*

RUN apt update && apt install -y \
    php7.4 php7.4-fpm php7.4-mysql curl mariadb-client unzip && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

RUN curl -O https://wordpress.org/latest.tar.gz && \
    tar -xzf latest.tar.gz && \
    mv wordpress/* . && \
    rm -rf wordpress latest.tar.gz

COPY tools/wordpress.sh /wordpress.sh
RUN chmod +x /wordpress.sh

CMD ["/wordpress.sh"]

EXPOSE 9000
