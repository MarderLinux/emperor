#!/bin/sh
# Builds two packages, signs a repository and installs from it into an empty
# directory. Needs root, but everything happens in a temporary directory.
set -eu
top=$(cd "$(dirname "$0")/.." && pwd)
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
export SOURCES="$dir/sources" WORK="$dir/work"

show() { printf '\n$ %s\n' "$*"; }
emperor() { show "emperor $*"; sh "$top/emperor" --root "$dir/system" -y "$@"; }

for name in greeting-text greeting; do
	show "emperor-build recipes/$name packages"
	bash "$top/emperor-build" "$top/example/recipes/$name" "$dir/packages"
done

show "emperor-index packages stable $(uname -m) my.key"
openssl genpkey -algorithm ed25519 -out "$dir/my.key"
bash "$top/emperor-index" "$dir/packages" stable "$(uname -m)" "$dir/my.key"

# This is all a new system needs: one public key and one settings file
mkdir -p "$dir/system/etc/emperor/keys"
openssl pkey -in "$dir/my.key" -pubout -out "$dir/system/etc/emperor/keys/my.pem"
printf 'channel=stable\nserver=file://%s\n' "$dir/packages" > "$dir/system/etc/emperor/emperor.conf"

emperor update
emperor install greeting
emperor list
emperor files greeting
emperor check
emperor history
emperor remove greeting
emperor autoremove
