#!/bin/bash

SCRIPTFILE="/mc/c10t/scripts/google-api/google-api.sh"
WORLDFILE="/mc/minecraft-beta/world"
SAVEDIR="/your/web/root"

[[ -d $SAVEDIR ]] || mkdir -p $SAVEDIR
cd /mc/c10t || exit 1

/bin/nice $SCRIPTFILE -w $WORLDFILE -o $SAVEDIR -O "-s -z -M 256 -m 1 -R 200 --show-players --cache-dir /mc/c10t/cache --cache-key googmap --cache-compress -C /mc/c10t/cache/googmap.bin"
