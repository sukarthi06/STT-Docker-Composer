#!/bin/sh
set -eu

TUNNEL_ID="${TUNNEL_ID:-stt-compose-storage.use}"
RELAY_PORT="${RELAY_PORT:-10100}"
RELAY_TARGET="${RELAY_TARGET:-azurite:10000}"

# Any arguments mean "run this instead", for example the one-time sign-in:
#   docker compose run --rm --no-deps devtunnel devtunnel user login -d
if [ "$#" -gt 0 ]; then
    exec "$@"
fi

echo "Relaying port ${RELAY_PORT} to ${RELAY_TARGET}"
socat "TCP-LISTEN:${RELAY_PORT},fork,reuseaddr" "TCP:${RELAY_TARGET}" &

echo "Hosting dev tunnel ${TUNNEL_ID}"
exec devtunnel host "${TUNNEL_ID}" --allow-anonymous