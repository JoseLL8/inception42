#!/bin/sh

if [ ! -f /run/secrets/mariadb_wordpress_password ]; then
    echo "MariaDB pass not found, exiting..."
    exit 1
fi

MARIADB_WP_PASS=$(cat /run/secrets/mariadb_wordpress_password)

wp core config --dbname=wordpress --dbuser=${MARIADB_WP_USER} --dbpass=${MARIADB_WP_PASS} --dbhost=mariadb
if [ $? -ne 0 ]; then
    echo "Wordpress is already configured, starting..."
    exec php-fpm84 -F
    exit 1 #exec fail, error
fi

wp db create

if [ ! -f /run/secrets/wordpress_admin_password ]; then
    echo "Wordpress admin pass not found, exiting..."
    exit 1
fi

WP_ROOT_PASS=$(cat /run/secrets/wordpress_admin_password)

#todo remove port
wp core install --skip-email --url=${DOMAIN_NAME}:8000 --title='Inception42' --admin_user=${WP_ROOT_USER} --admin_email=jllamas-@student.42 --admin_password=${WP_ROOT_PASS}

if [ ! -f /run/secrets/wordpress_author_password ]; then
    echo "Wordpress author pass not found, exiting..."
    exit 1
fi
if [ ! -f /run/secrets/wordpress_subscriber_password ]; then
    echo "Wordpress subscriber pass not found, exiting..."
    exit 1
fi

WP_AUTHOR_PASS=$(cat /run/secrets/wordpress_author_password)
WP_SUBSCRIBER_PASS=$(cat /run/secrets/wordpress_subscriber_password)
#create regular users
wp user create ${WP_AUTHOR_USER} ${WP_AUTHOR_USER}@auth.com --role=author --user_pass=${WP_AUTHOR_PASS}
wp user create ${WP_SUBSCRIBER_USER} ${WP_SUBSCRIBER_USER}@sub.com --role=subscriber --user_pass=${WP_SUBSCRIBER_PASS}

#wp plugin install disable-gutenberg --activate #so new post page works again

#redis bonus
if [ "$BONUS" = "1" ]; then
    if [ ! -f /run/secrets/redis_password ]; then
        echo "Redis pass not found, exiting..."
        exit 1
    fi
    REDIS_WP_PASS=$(cat /run/secrets/redis_password)
    wp plugin install redis-cache --activate
    wp config set WP_REDIS_HOST redis
    wp config set WP_REDIS_PASSWORD ${REDIS_WP_PASS}
    wp config set WP_REDIS_PORT 6379 --raw

    until redis-cli -h redis -a ${REDIS_WP_PASS} ping >/dev/null 2>&1
    do
        echo "Waiting for redis..."
        sleep 1
    done

    wp redis enable
    #wp redis status | head -n 2 #print error if connection failed
fi

#debug
#wp config set WP_DEBUG true --raw --allow-root
#wp config set WP_DEBUG_LOG true --raw --allow-root
#wp config set WP_DEBUG_DISPLAY true --raw --allow-root

#wp config set SCRIPT_DEBUG true --raw --allow-root

echo "Starting wordpress..."
exec php-fpm84 -F