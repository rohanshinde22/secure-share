#!/bin/bash

FILE_NAME=$1
PUBKEY=$2

if [ -z "$FILE_NAME" ] || [ -z "$PUBKEY" ]; then
    echo "Usage: ./send.sh <filename> <age-public-key>"
    exit 1
fi

FILE="alice/$FILE_NAME"
OUTPUT="bob/$FILE_NAME.age"

TIMESTAMP=$(date -Iseconds)
SENDER="alice"
RECIPIENT="bob"

# ❌ File not found case
if [ ! -f "$FILE" ]; then
    echo "Error: File not found!"
    echo "$TIMESTAMP | $SENDER | $RECIPIENT | $FILE_NAME | sha256:NA | FAILED (file not found)" >> transfer.log
    exit 1
fi

# ✅ Generate checksum
echo "Generating checksum..."
CHECKSUM=$(sha256sum "$FILE" | awk '{print $1}')
echo "Checksum: $CHECKSUM"

# 🔐 Encrypt file
echo "Encrypting file..."
age -r "$PUBKEY" -o "$OUTPUT" "$FILE"

# ❌ Encryption failure
if [ $? -ne 0 ]; then
    echo "Encryption FAILED!"
    echo "$TIMESTAMP | $SENDER | $RECIPIENT | $FILE_NAME | sha256:$CHECKSUM | FAILED (encryption error)" >> transfer.log
    exit 1
fi

# ✅ Success
STATUS="SUCCESS"
echo "$TIMESTAMP | $SENDER | $RECIPIENT | $FILE_NAME | sha256:$CHECKSUM | $STATUS" >> transfer.log

echo "Done: $STATUS"
