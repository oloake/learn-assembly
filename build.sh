#!/bin/bash

# Usage: ./build.sh sourcefile.s

set -e

if [ $# -ne 1 ]; then
  echo "Usage: $0 <sourcefile.s>"
  exit 1
fi

src="$1"
base=$(basename "$src" .s)
obj="${base}.o"
out="bin/${base}"

mkdir -p bin

as "$src" -o "$obj" && ld "$obj" -o "$out"
