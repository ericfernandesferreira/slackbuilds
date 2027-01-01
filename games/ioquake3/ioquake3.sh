#!/bin/bash

cd /home/backup/games/quake3
./ioquake3 "$@"
exit $?
