#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# rename-photos-by-date
# Problem: hundreds of photos named IMG_1234, DSC_0001, ... mean nothing.
# This script renames every photo in a folder to the date and time it was
# last modified (YYYY-MM-DD_HH-MM-SS), so photos sort chronologically and
# you can tell when each one was taken at a glance.
#
# Usage:
#   ./rename-photos.sh [directory]
#   ./rename-photos.sh ~/Pictures/vacation
#
# Notes: uses the file modification time. Files that would collide get
# a -1, -2, ... suffix. Only .jpg, .jpeg and .png files are renamed.

set -euo pipefail

DIR="${1:-.}"

if [ ! -d "$DIR" ]; then
    echo "Directory not found: $DIR"
    exit 1
fi

shopt -s nullglob nocaseglob

RENAMED=0
for f in "$DIR"/*.{jpg,jpeg,png}; do
    [ -f "$f" ] || continue

    ts=$(date -r "$f" +"%Y-%m-%d_%H-%M-%S")
    ext="${f##*.}"
    ext=$(echo "$ext" | tr 'A-Z' 'a-z')

    new="$DIR/$ts.$ext"
    n=1
    while [ -e "$new" ] && [ "$new" != "$f" ]; do
        new="$DIR/${ts}-${n}.$ext"
        n=$((n + 1))
    done

    if [ "$new" != "$f" ]; then
        mv -- "$f" "$new"
        echo "$(basename "$f") -> $(basename "$new")"
        RENAMED=$((RENAMED + 1))
    fi
done

echo
echo "Renamed $RENAMED photo(s) in $DIR"
