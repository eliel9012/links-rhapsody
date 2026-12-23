#!/bin/sh
# Run inside Rhapsody DR2, as root, in the folder made by pacote.sh: builds
# BearSSL, the TLS library and Links, and installs /Local/Applications/Links.app.
cd `dirname $0` || exit 1
top=`pwd`
year=`date +%Y`
if [ $year -lt 2025 ]; then
	echo "The clock says $year; set it first: date -u YYYYMMDDhhmm"
	exit 1
fi
[ -d bearssl-0.6 ] || { echo "no bearssl-0.6 here: use pacote.sh"; exit 1; }
echo "== TLS (takes some 10 minutes the first time)"
(cd tls && make BEARSSL=$top/bearssl-0.6 BSSL=$top/bearssl-build && \
    make BEARSSL=$top/bearssl-0.6 BSSL=$top/bearssl-build install CA=$top/cacert.pem) || exit 1
echo "== Links"
BEARSSL=$top/bearssl-0.6 sh build.sh $top/links-src install || exit 1
echo "each user must run /usr/local/bin/rhrand-init once"
