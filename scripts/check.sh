#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

luac5.1 -p OlympusMytikas/*.lua OlympusMytikas/libs/*.lua
if grep -rIl 'OlympusMytikasV2' OlympusMytikas; then
    echo "The files above still name OlympusMytikasV2" >&2
    exit 1
fi
lua5.1 tests/addon-load.lua
lua5.1 tests/forever-map.lua
python3 -m unittest discover -s tests -p 'test_*.py' -v
