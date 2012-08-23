#!/bin/bash

export S3BIN="/usr/bin/s3cmd"
export TRICKLE="/usr/bin/trickle -s -u 75"
export S3CMD="$TRICKLE $S3BIN"
export NETBAK_DIR="s3://your-s3-bucket"

cd /mc/ || exit 1

#### S3 options
# -r recursive
# -p preserve
# -H human readable sizes
# -rr reduced redundancy

$S3CMD -r -p -H -rr --no-progress --delete-removed sync /mc/minecraft-beta "$NETBAK_DIR"/current/
