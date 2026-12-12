DATA_PATH := $(shell grep '^DATA_PATH=' srcs/.env | cut -d '=' -f2)
DATA_FOLDERS := \
	$(DATA_PATH)/db-data \
	$(DATA_PATH)/wp-data \
	$(DATA_PATH)/wp-uploads \
	$(DATA_PATH)/jf-config \
	$(DATA_PATH)/jf-data

SECRETS := ./secrets/.generated
FIXED_SECRETS := ./secrets/jellyfin_old_password.txt #cannot be generated automatically, needed for bonus service jellyfin
CERT := ./srcs/requirements/nginx/config/inception.pem ./srcs/requirements/nginx/config/inception.key

all: ./srcs/docker-compose.yml $(DATA_FOLDERS) $(CERT) $(SECRETS)
	BONUS=0 docker compose -f srcs/docker-compose.yml up -d --build

bonus: ./srcs/docker-compose.yml $(DATA_FOLDERS) $(CERT) $(SECRETS) $(FIXED_SECRETS)
	BONUS=1 docker compose -f srcs/docker-compose.yml --profile bonus up -d --build

$(DATA_FOLDERS):
	mkdir -p $@

$(CERT): ./srcs/requirements/tools/generate_certificate.sh
	./srcs/requirements/tools/generate_certificate.sh

$(SECRETS): ./srcs/requirements/tools/generate_secrets.sh
	./srcs/requirements/tools/generate_secrets.sh

#set bonus variable so docker doesnt complain
clean: ./srcs/docker-compose.yml
	BONUS=1 docker compose -f srcs/docker-compose.yml --profile bonus down --remove-orphans

fclean: clean
	BONUS=1 docker compose -f srcs/docker-compose.yml --profile bonus down --volumes --rmi all --remove-orphans
	./srcs/requirements/tools/wipe_volumes.sh
	rm -f $(CERT)
	rm -fr ./secrets

re: fclean all

.PHONY: all bonus clean fclean re