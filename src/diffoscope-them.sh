#!/usr/bin/env bash
set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <dir1> <dir2>"
    exit 1
fi

RED='\033[0;31m'
NC='\033[0m'
DIR1="$1"
DIR2="$2"

TEMP_DIR=$(mktemp -d)

find "$DIR1" -type f | while read -r FILE1; do
    BASE_FILENAME=$(basename "$FILE1")
    FILE2="$DIR2/$BASE_FILENAME"
   if [ -f "$FILE2" ]; then
        DIFF_OUTPUT=$(diffoscope "$FILE1" "$FILE2")

        if [ -n "$DIFF_OUTPUT" ]; then
            echo -e "${RED}Differences found in $BASE_FILENAME:${NC}" >> "$TEMP_DIR/${BASE_FILENAME}.diff"
            echo "$DIFF_OUTPUT" >> "$TEMP_DIR/${BASE_FILENAME}.diff"
            echo "" >> "$TEMP_DIR/${BASE_FILENAME}.diff" 
            echo "Comparison done for $BASE_FILENAME"
        else
            echo "No differences found for $BASE_FILENAME."
        fi
    fi
done

echo "Diffoscope outputs are stored in: $TEMP_DIR"

