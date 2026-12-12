#!/bin/sh

if [ ! -f /defaults/.started ]; then #first run, do config
    if [ ! -f /run/secrets/jellyfin_old_password ]; then
        echo "Jellyfin old pass not found, exiting..."
        exit 1
    fi
    if [ ! -f /run/secrets/jellyfin_password ]; then
        echo "Jellyfin pass not found, exiting..."
        exit 1
    fi

    echo "First time setup"
    #on first startup overwrite with defaults
    cp -a /defaults/config/. /root/.config/jellyfin/
    cp -a /defaults/data/. /root/.local/share/jellyfin/data/

    #start as bg process to configure
    jellyfin --webdir /usr/share/webapps/jellyfin-web &
    JELLYFIN_PID=$!

    export JELLYFIN_NEW_PASS=$(cat /run/secrets/jellyfin_old_password) #exporting variable for second script
    while ! /defaults/configure-jellyroller.sh
    do
        echo "Retrying initial config..."
        sleep 1
    done

    JELLYFIN_ROOT_PASS=$(cat /run/secrets/jellyfin_password)
    /bin/jellyroller reset-password ${JELLYFIN_ROOT_USER} ${JELLYFIN_ROOT_PASS}

    #export JELLYFIN_NEW_PASS=$(cat /run/secrets/jellyfin_password) #update cmd helper with new pass
    #/defaults/configure-jellyroller.sh

    kill $JELLYFIN_PID
    wait $JELLYFIN_PID 2>/dev/null

    touch /defaults/.started
fi

#start as fg process
echo "Starting Jellyfin..."
exec jellyfin --webdir /usr/share/webapps/jellyfin-web