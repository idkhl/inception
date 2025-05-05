#!/bin/bash

set -x

if [[ "$WP_ADMIN_USER" =~ admin ]]; then
	echo "Error: Admin name cannot contains 'admin'"
	exit 1
fi

mkdir -p /run/php
chown -R www-data:www-data /var/www/html

if [ ! -f /var/www/html/wp-config.php ]; then
	rm -rf /var/www/html/*
	wp core download --allow-root
	echo "Waiting for MariaDB..."
	until echo "SHOW DATABASES;" | mysql -h"$DB_HOST" -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" &>/dev/null
	do
		echo "Waiting for MariaDB to be ready..."
		sleep 2
	done

	wp config create --dbname=${MYSQL_DATABASE} \
			--dbuser=${MYSQL_USER} \
			--dbpass=${MYSQL_PASSWORD} \
			--dbhost=${DB_HOST} \
			--allow-root
	wp core install --url=${DOMAIN_NAME} \
			--title="Wordpress" \
			--admin_user=${WP_ADMIN_USER} \
			--admin_password=${WP_ADMIN_PASSWORD} \
			--admin_email=${WP_ADMIN_EMAIL} \
			--allow-root
	wp user create ${WP_USER} ${WP_USER_EMAIL} \
			--role=author \
			--user_pass=${WP_USER_PASSWORD} \
			--allow-root
	chown -R www-data:www-data /var/www/html
	find /var/www/html -type d -exec chmod 755 {} \;
	find /var/www/html -type f -exec chmod 644 {} \;
fi

if [ -d /var/www/html ]; then
	chown -R www-data:www-data /var/www/html
	find /var/www/html -type d -exec chmod 755 {} \;
	find /var/www/html/ -type f -exec chmod 644 {} \;
fi

wp option update siteurl "https://$DOMAIN_NAME" --allow-root
wp option update home "https://$DOMAIN_NAME" --allow-root
wp search-replace "https://example.com" "https://$DOMAIN_NAME" --all-tables --allow-root
wp cache flush --allow-root
wp rewrite flush --allow-root

touch /var/www/html/START

exec php-fpm7.3 -F



# docker exec -it wordpress bash
# wp core install --url=${DOMAIN_NAME} \
#     --title="Wordpress" \
#     --admin_user=${WP_ADMIN_USER} \
#     --admin_password=${WP_ADMIN_PASSWORD} \
#     --admin_email=${WP_ADMIN_EMAIL} \
#     --allow-root


# docker exec -it wordpress bash
# mysql -h"$DB_HOST" -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" -e "SHOW DATABASES;"


# docker exec -it wordpress bash
# ls -l /var/www/html/

# docker exec -it wordpress bash
# chown -R www-data:www-data /var/www/html
# find /var/www/html -type d -exec chmod 755 {} \;
# find /var/www/html -type f -exec chmod 644 {} \;