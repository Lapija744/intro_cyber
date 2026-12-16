#!/usr/bin/env bash
set -euo pipefail

file="$1"
type="${2,,}" # Normalize compression type to lowercase

# Compute and save the MD5 hash
echo "Computing MD5 hash for $file..."
md5sum "$file" > "${file}.md5"

# Compress using the requested format
echo "Compressing $file ($type)..."
case "$type" in
    gzip)  gzip -k -f "$file" ;;
    xz)    xz -k -f "$file" ;;
    bzip2) bzip2 -k -f "$file" ;;
    zip)   zip -q -r "${file}.zip" "$file" ;;
    tar)   tar -cf "${file}.tar" "$file" ;;
    *)     echo "Unsupported type: $2" >&2; exit 1 ;;
esac

echo "Done compressing $file."
