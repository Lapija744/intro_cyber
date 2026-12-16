#!/usr/bin/env bash
set -euo pipefail

archive="$1"
hash_file="$2"

# Extract based on extension and set target file for hash check
echo "Extracting $archive..."
case "$archive" in
    *.gz)  gunzip -k -f "$archive"; target="${archive%.gz}" ;;
    *.xz)  unxz -k -f "$archive";   target="${archive%.xz}" ;;
    *.bz2) bunzip2 -k -f "$archive"; target="${archive%.bz2}" ;;
    *.zip) unzip -q -o "$archive";   target="${archive%.zip}" ;;
    *.tar) tar -xf "$archive";       target="${archive%.tar}" ;;
    *)     echo "Unsupported archive: $archive" >&2; exit 1 ;;
esac

# Compare computed MD5 hash against the hash file
echo "Verifying MD5 hash against $hash_file..."
expected=$(awk '{print $1}' "$hash_file")
actual=$(md5sum "$target" | awk '{print $1}')

if [ "$actual" = "$expected" ]; then
    echo "MD5 match: $actual"
else
    echo "MD5 mismatch (expected $expected, got $actual)" >&2
    exit 1
fi