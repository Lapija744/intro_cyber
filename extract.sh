#!/bin/bash

# Read input arguments
ARCHIVE="$1"
HASH_FILE="$2"

echo "Checking '$ARCHIVE' and '$HASH_FILE'..."
[ -f "$ARCHIVE" ] && [ -f "$HASH_FILE" ] || { echo "Error: Missing file." >&2; exit 1; }

# Extract based on file extension and track the output filename
echo "Extracting '$ARCHIVE'..."
case "$ARCHIVE" in
    *.gz)   gzip -dk -f "$ARCHIVE"; FILE="${ARCHIVE%.gz}" ;;
    *.xz)   xz -dk -f "$ARCHIVE";   FILE="${ARCHIVE%.xz}" ;;
    *.bz2)  bzip2 -dk -f "$ARCHIVE"; FILE="${ARCHIVE%.bz2}" ;;
    *.zip)  unzip -qo "$ARCHIVE";    FILE="${ARCHIVE%.zip}" ;;
    *.tar)  tar -xf "$ARCHIVE";      FILE=$(tar -tf "$ARCHIVE" | head -n 1) ;;
    *)      echo "Error: Unsupported archive." >&2; exit 1 ;;
esac

# Compute actual MD5 and compare with expected hash
echo "Verifying MD5 hash of '$FILE'..."
ACTUAL=$(md5sum "$FILE" | awk '{print $1}')
EXPECTED=$(awk '{print $1}' "$HASH_FILE")

if [ "$ACTUAL" = "$EXPECTED" ]; then
    echo "MD5 match: integrity verified."
else
    echo "MD5 mismatch: file may be corrupted." >&2
    exit 1
fi