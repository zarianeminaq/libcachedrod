#!/usr/bin/env bash
set -e
LIB="scripted-ferry.a"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/zarianeminaq/libcachedrod/releases/download/golden-canyon-crimson-forest/scripted-ferry.a"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
