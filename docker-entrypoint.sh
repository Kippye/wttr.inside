#!/usr/bin/env sh
set -e
CONFIG_IN="${WTTR_CONFIG:-/app/config.yaml}"
CONFIG_OUT="/app/config.runtime.yaml"
# Substitute ${VAR} from environment into the config file
envsubst '${WWO_KEY}' < "$CONFIG_IN" > "$CONFIG_OUT"
exec /app/bin/srv srv "$CONFIG_OUT"