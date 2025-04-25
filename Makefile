.PHONY: all down re

all:
	docker-compose -f srcs/docker-compose.yml up --build -d

down:
	docker-compose -f srcs/docker-compose.yml down
	docker volume rm srcs_mariadb_data srcs_wordpress_data

re:
	$(MAKE) down
	$(MAKE) all
