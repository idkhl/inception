#!/bin/bash

if [ ! -d "/var/lib/mysql/mysql" ]; then
	mysqld --initialize --user=mysql --datadir=/var/lib/mysql
	/usr/bin/mysqld_safe --datadir=/var/lib/mysql &

	until mysqladmin ping > /dev/null 2>&1; do
		echo waiting for mariadb
		sleep 2
	done
	mysql -u root -e "CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;"
	mysql -u root -e "CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';"
	mysql -u root -e "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';"
	mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD';"
	mysql -u root -e "UPDATE mysql.user SET plugin='mysql_native_password' WHERE User='root';"
	mysql -u root -e "FLUSH PRIVILEGES;"
	mysqladmin -u root -p$MYSQL_ROOT_PASSWORD shutdown;
else
	/usr/bin/mysqld_safe --datadir=/var/lib/mysql &

	until mysqladmin ping >/dev/null 2>&1; do
		sleep 2
	done
	mysql -uroot -p${MYSQL_ROOT_PASSWORD} -e "SELECT User FROM mysql.user WHERE User='$MYSQL_USER'" | grep -q $MYSQL_USER
	USER_EXISTS=$?

	if [ $USER_EXISTS -ne 0 ]; then
		mysql -uroot -p$MYSQL_ROOT_PASSWORD -e "CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};"
		mysql -uroot -p$MYSQL_ROOT_PASSWORD -e "CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';"
		mysql -uroot -p$MYSQL_ROOT_PASSWORD -e "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';"
		mysql -uroot -p$MYSQL_ROOT_PASSWORD -e "FLUSH PRIVILEGES;"
	fi
	mysqladmin -uroot -p$MYSQL_ROOT_PASSWORD shutdown
fi
exec mysqld --user=mysql
