#!/bin/bash

# Usage: ./build.sh source1.s [source2.s ...] output_binary

set -e

if [ $# -lt 2 ]; then
  echo "Usage: $0 <source1.s> [source2.s ...] <output_binary>"
  exit 1
fi

out="bin/${!#}"
mkdir -p bin

obj_files=()
for src in "${@:1:$(($#-1))}"; do
  base=$(basename "$src" .s)
  obj="${base}.o"
  as "$src" -o "$obj"
  obj_files+=("$obj")
done

ld "${obj_files[@]}" -o "$out"