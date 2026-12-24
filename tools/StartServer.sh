#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec java -Xms2G -Xmx8G -jar forge-1.12.2-14.23.5.2864.jar nogui
