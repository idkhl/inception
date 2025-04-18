FROM debian:bullseye

RUN apt-get update -y && apt-get install mariadb-server mariadb-client -y

RUN mkdir -p /run/mysqld && chown mysql:mysql /var/run/mysqld /var/lib/mysql

COPY ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/mariadb.sh /mariadb.sh
RUN chmod +x /mariadb.sh

VOLUME /var/lib/mysql

EXPOSE 3306

CMD ["/mariadb.sh"]
