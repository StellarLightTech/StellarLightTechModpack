#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec "${STL_JAVA:-${JAVA8_HOME:+$JAVA8_HOME/bin/}java}" -Djava.net.useSystemProxies=true -cp server-tools STLServer "$@"
