#!/bin/sh
set -e
echo "$ORIGIN_CERT" | base64 -d > /app/cert.pem
echo "$ORIGIN_KEY"  | base64 -d > /app/key.pem
socat TCP4-LISTEN:8080,reuseaddr,fork TCP4:127.0.0.1:8443 &
exec ./app -c app.json