set -e
mkdir -p build
haxe build.hxml && hl build/main.hl
