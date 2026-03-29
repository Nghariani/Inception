
DC=docker compose
DC_FILE=srcs/docker-compose.yml

build: 
	sudo mkdir -p /home/ngharian/data/mariadb /home/ngharian/data/wordpress
	$(DC) -f $(DC_FILE) build

start:
	$(DC) -f $(DC_FILE) up -d

stop:
	$(DC) -f $(DC_FILE) down

fclean:
	$(DC) -f $(DC_FILE) down -v --rmi all --remove-orphans
	sudo rm -rf /home/ngharian/data/mariadb /home/ngharian/data/wordpress

re: fclean build

.PHONY: build start stop fclean re
	
