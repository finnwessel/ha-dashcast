#!/bin/sh
# Reads the app's options and starts dashcast with them.
set -eu
OPTS=/data/options.json

HA_URL="$(jq -r '.ha_url' "$OPTS")"
HA_TOKEN="$(jq -r '.ha_token' "$OPTS")"
DASHCAST_KEY="$(jq -r '.dashcast_key' "$OPTS")"
DASHCAST_WARM_FOR="$(jq -r '.warm_for // "12h"' "$OPTS")"
DASHCAST_WARM_COUNT="$(jq -r '.warm_count // 2' "$OPTS")"

if [ -z "$HA_TOKEN" ] || [ -z "$DASHCAST_KEY" ]; then
  echo "ha_token und dashcast_key müssen in der App-Konfiguration gesetzt sein." >&2
  exit 1
fi

export HA_URL HA_TOKEN DASHCAST_KEY DASHCAST_WARM_FOR DASHCAST_WARM_COUNT
export HOME=/tmp LISTEN=:9555
# Drop root: Chrome runs without its sandbox, so it must not run as root.
exec setpriv --reuid=65534 --regid=65534 --clear-groups --inh-caps=-all /usr/local/bin/dashcast
