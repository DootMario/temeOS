#!/bin/bash

mkdir -p /data/processed_csv

files=$(find /data/csv -type f -name "*.csv")

for f in $files; do
    # permisiuni citire altfel ceau
    [ -r "$f" ] || continue
    # unde il salvez
    out="/data/processed_csv/$(basename "$f")"
    # elimina liniile duplicate cu magie neagra a bufferului de hold space(?)
    sed -n 'G; s|\n|&&|; /^\([^\n]*\n\).*\n\1/d; s|\n||; h; p' "$f" > "$out"
done
