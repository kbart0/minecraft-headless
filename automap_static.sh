#!/bin/bash

export WORLDFILE="/mc/minecraft-beta/WATERWORLD"
export FONTFILE="/usr/share/fonts/dejavu/DejaVuSans-Bold.ttf"
export MAPFILE="static.png"
export SMALLMAPFILE="static-nq8.png"
export SAVEDIR="/web/root/maps"

[[ -d $SAVEDIR ]] || mkdir -p $SAVEDIR
cd /mc/c10t || exit 1

/bin/nice /mc/c10t/c10t -w $WORLDFILE -o $SAVEDIR/$MAPFILE -s -y -M 256 -m 1 -R 200 --show-players --ttf-path $FONTFILE --ttf-size 30 --ttf-color 0,255,255,0 \
        --cache-dir /mc/c10t/cache --cache-key staticmap --cache-compress -C /mc/c10t/cache/staticmap.bin 

cd $SAVEDIR || exit 1

/bin/nice /usr/bin/pngnq $MAPFILE
mv -f $SMALLMAPFILE $MAPFILE
