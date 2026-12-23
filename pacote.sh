#!/bin/sh
# Run on the modern computer: download and check the sources and gather
# everything in one file for Rhapsody.
# usage: ./pacote.sh DIR     (DIR: a new directory; makes DIR/links-rhapsody.tar)
set -e
[ $# -eq 1 ] && [ ! -e "$1" ] || { echo "usage: $0 DIR (must not exist)"; exit 2; }
repo=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$1/src/links-rhapsody"
out=$(cd "$1" && pwd)
top=$out/src/links-rhapsody
sh "$repo/tls/fetch.sh" "$out/tls"
sh "$repo/fetch.sh" "$top/links-src"
rm -f "$top"/links-src/*.tar.*
tar xf "$out/tls/bearssl-0.6.tar.gz" -C "$top"
cp "$out/tls/cacert.pem" "$top/"
for f in app patches src tls build.sh build-libs.sh instalar.sh COPYING; do cp -R "$repo/$f" "$top/"; done
# old tar: no extended headers, no Mac metadata
cd "$out/src" && COPYFILE_DISABLE=1 tar --format ustar -cf "$out/links-rhapsody.tar" links-rhapsody
ls -l "$out/links-rhapsody.tar"
