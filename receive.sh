#!/bin/bash

FILE_NAME=$1
ORIGINAL_CHECKSUM=$2

if [ -z "$FILE_NAME" ] || [ -z "$ORIGINAL_CHECKSUM" ]; then
    echo "Usage: ./receive.sh <file.age> <checksum>"
    exit 1
fi

ENCRYPTED_FILE="bob/$FILE_NAME"
KEY="bob/key.txt"
OUTPUT="decrypted.txt"

echo "Decrypting file..."
age -d -i "$KEY" -o "$OUTPUT" "$ENCRYPTED_FILE"

if [ $? -ne 0 ]; then
    echo "Decryption FAILED!"
    exit 1
fi

echo "Generating checksum..."
NEW_CHECKSUM=$(sha256sum "$OUTPUT" | awk '{print $1}')

if [ "$NEW_CHECKSUM" == "$ORIGINAL_CHECKSUM" ]; then
    echo "Integrity check PASSED"
else
    echo "Integrity check FAILED"
fi
