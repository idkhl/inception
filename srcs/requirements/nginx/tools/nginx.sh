#!/bin/bash

while [ ! -f /var/www/html/START ]; do
	sleep 2
done

chown -R www-data:www-data /var/www/html

nginx -g "daemon off;"