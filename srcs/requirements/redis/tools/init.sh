#!/bin/sh
if [ ! -f /run/secrets/redis_password ]; then
    echo "Redis pass not found, exiting..."
    exit 1
fi
REDIS_WP_PASS=$(cat /run/secrets/redis_password)
cat > /defaults/users.acl << EOF
user default on >${REDIS_WP_PASS} ~* &* +@all
EOF

exec redis-server \
    --aclfile /defaults/users.acl \
    --protected-mode yes \
    --bind 0.0.0.0