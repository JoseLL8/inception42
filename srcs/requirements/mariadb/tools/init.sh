#!/bin/sh

if [ ! -f /var/lib/mysql/.started ]; then #first run, do config
    if [ ! -f /run/secrets/mariadb_local_password ]; then
        echo "Mariadb local pass not found, cancelling..."
        exit 1
    fi

    if [ ! -f /run/secrets/mariadb_wordpress_password ]; then
        echo "Mariadb wordpress pass not found, cancelling..."
        exit 1
    fi

    if [ "$BONUS" = "1" && ! -f /run/secrets/mariadb_adminer_password ]; then
        echo "Mariadb adminer pass not found, cancelling..."
        exit 1
    fi

    MARIADB_LC_PASS=$(cat /run/secrets/mariadb_local_password)
    MARIADB_WP_PASS=$(cat /run/secrets/mariadb_wordpress_password)

    rc-service mariadb start
    until /usr/bin/mariadb --execute 'SHOW DATABASES;'; do
        sleep 1
    done

    #mariadb -e "CREATE DATABASE wordpress;"

    #mariadb-secure-installation hardening
    mariadb -e "DELETE FROM mysql.user WHERE User='';" #delete anonymous users
    mariadb -e "DROP DATABASE IF EXISTS test;" #delete test database
    mariadb -e "DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');" #disable existing remote access config

    #create users for access
    echo "Creating local user"
    mariadb -e "CREATE USER IF NOT EXISTS '${MARIADB_LC_USER}'@'localhost' IDENTIFIED BY '${MARIADB_LC_PASS}';"
    mariadb -e "GRANT ALL PRIVILEGES ON wordpress.* TO '${MARIADB_LC_USER}'@'localhost';"

    echo "Creating wordpress user"
    mariadb -e "CREATE USER IF NOT EXISTS '${MARIADB_WP_USER}'@'wordpress.inception' IDENTIFIED BY '${MARIADB_WP_PASS}';"
    mariadb -e "GRANT ALL PRIVILEGES ON wordpress.* TO '${MARIADB_WP_USER}'@'wordpress.inception';"

    if [ "$BONUS" = "1" ]; then
        echo "Creating adminer user"
        MARIADB_AM_PASS=$(cat /run/secrets/mariadb_adminer_password)
        mariadb -e "CREATE USER IF NOT EXISTS '${MARIADB_AM_USER}'@'adminer.inception' IDENTIFIED BY '${MARIADB_AM_PASS}';"
        mariadb -e "GRANT ALL PRIVILEGES ON wordpress.* TO '${MARIADB_AM_USER}'@'adminer.inception';"
    fi

    #mariadb -e "DROP USER 'root'@'localhost'"; #drop root right at the end
    mariadb -e "FLUSH PRIVILEGES;" #make changes effective
    rc-service mariadb stop

    touch /var/lib/mysql/.started #for healthcheck
fi

#start service
exec mariadbd --user=mysql #exec makes the last command PID 1 and docker-compose can properly manage it