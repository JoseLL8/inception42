#!/bin/sh
DATA_PATH=$(grep '^DATA_PATH=' srcs/.env | cut -d '=' -f2)

[ -n "$DATA_PATH" ] || {
    echo "DATA_PATH is empty"
    exit 1
}

case "$DATA_PATH" in
    /home/*/data)
        printf "Data detected in path %s. Delete? [y/N] " "$DATA_PATH"
        read REPLY
        echo #newline
        case "$REPLY" in
            [Yy])
                echo "Deleting volumes..."
                docker run --rm -v "${DATA_PATH}:/data" alpine /bin/sh -c '/bin/rm -rf /data/*' #run as command inside shell so asterisk gets expanded INSIDE the container
                ;;
            *)
                echo "Aborted."
                exit 1
                ;;
        esac
        ;;
    *)
    echo "Refusing to delete unexpected path: $DATA_PATH"
    exit 1
    ;;
esac