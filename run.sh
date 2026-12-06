#!/bin/bash

PATH=/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin

set -x

# Certbot renewal loop. Check shortly after start (so frequent container restarts
# can't keep postponing renewal), then twice a day. certbot only renews certs that
# are near expiry; the deploy hook reloads nginx so renewed certs are actually served.
mkdir -p /tmp/acme-challenge
/bin/bash -c 'sleep 120; while true; do certbot renew -q --webroot -w /tmp/acme-challenge --deploy-hook "nginx -s reload"; sleep 43200; done' &

# Start nginx
exec /usr/sbin/nginx -g "daemon off;"

