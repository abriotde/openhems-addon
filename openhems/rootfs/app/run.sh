#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# Inject Home Assistant URL and token from add-on options
HA_URL=$(bashio::config 'ha_url')
HA_TOKEN=$(bashio::config 'ha_token')

export HA_URL
export HA_TOKEN

mkdir -p /etc/openhems

# Files the user must be able to reach (database, logs) live in /share.
SHARE_DIR=/share/openhems
DB_NAME=openhems.sqlite3
OLD_DB=/data/${DB_NAME}
NEW_DB=${SHARE_DIR}/${DB_NAME}
mkdir -p "${SHARE_DIR}"

# Up to 0.4.0 the database was in /data (private to the add-on) : move it once.
if [ -f "${OLD_DB}" ] && [ ! -L "${OLD_DB}" ]; then
  if [ -e "${NEW_DB}" ]; then
    echo "WARNING: both ${OLD_DB} and ${NEW_DB} exist. Nothing migrated, ${OLD_DB} stays in use."
  else
    echo "Move database ${OLD_DB} to ${NEW_DB}"
    # The database itself last : its presence means the migration is complete.
    for suffix in -wal -shm -journal ""; do
      if [ -f "${OLD_DB}${suffix}" ]; then
        cp -p "${OLD_DB}${suffix}" "${NEW_DB}${suffix}.tmp"
        mv "${NEW_DB}${suffix}.tmp" "${NEW_DB}${suffix}"
      fi
    done
    for suffix in -wal -shm -journal ""; do
      if [ -f "${OLD_DB}${suffix}" ]; then
        mv "${OLD_DB}${suffix}" "${OLD_DB}${suffix}.migrated"
      fi
    done
  fi
fi
# Configurations which still set 'server.db.path: /data/openhems.sqlite3' keep working.
if [ ! -e "${OLD_DB}" ]; then
  ln -sfn "${NEW_DB}" "${OLD_DB}"
fi

# Start OpenHEMS
exec openhems --conf /etc/openhems/openhems.yaml --logfile "${SHARE_DIR}/openhems.log"
