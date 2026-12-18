#!/bin/bash

# Read input arguments
FILE="$1"
TYPE=$(echo "$2" | tr '[:lower:]' '[:upper:]')

echo "Checking file '$FILE'..."
[ -f "$FILE" ] || { echo "Error: '$FILE' not found." >&2; exit 1; }

# Compute and save the MD5 hash
echo "Computing MD5 hash for '$FILE'..."
HASH=$(md5sum "$FILE" | awk '{print $1}')
echo "$HASH" > "${FILE}.md5"
echo "Saved MD5 hash to '${FILE}.md5'."

# Compress the file based on the requested type
echo "Compressing '$FILE' with $TYPE..."
case "$TYPE" in
    GZIP)  gzip -k -f "$FILE" ;;
    XZ)    xz -k -f "$FILE" ;;
    BZIP2) bzip2 -k -f "$FILE" ;;
    ZIP)   zip -q "${FILE}.zip" "$FILE" ;;
    TAR)   tar -cf "${FILE}.tar" "$FILE" ;;
    *)     echo "Error: Unsupported type '$2'." >&2; exit 1 ;;
esac

echo "Compression complete."