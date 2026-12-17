#!/usr/bin/env bash

# Honor UMASK like the hotio and linuxserver images
umask "${UMASK:-022}"

exec \
    /app/sonarr/bin/Sonarr \
        --nobrowser \
        --data=/config \
        "$@"
