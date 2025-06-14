
all:
	mkdir -p /home/idakhlao/data/wordpress /home/idakhlao/data/mariadb
	docker-compose -f srcs/docker-compose.yml up --build -d

down:
	docker-compose -f srcs/docker-compose.yml down
	docker volume rm srcs_mariadb_data srcs_wordpress_data

re:
	$(MAKE) down
	$(MAKE) all

fclean: clean
	rm -rf /home/idakhlao/data
	docker system prune -af --volumes
	docker volume rm srcs_mariadb_data srcs_wordpress_data

.PHONY: all down re clean fclean