#! /bin/bash 

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <dir1> <dir2>"
    exit 1
fi
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

DIR1="$1"
DIR2="$2"

TEMP_DIR=$(mktemp -d)

find "$DIR1" -type f | while read -r FILE1; do
    TREE_FILENAME=${FILE1#*/}
    FILE2="$DIR2/$TREE_FILENAME"
    if [ -f "$FILE2" ]; then
        DIFF_OUTPUT=$(diffoscope "$FILE1" "$FILE2")

        if [ -n "$DIFF_OUTPUT" ]; then
            FILE_DIFF=$(tr '/' '_' ${TREE_FILENAME})
            echo "Differences found in $TREE_FILENAME:" >> "${FILE_DIFF}.diff"
            echo "$DIFF_OUTPUT" >> "$TEMP_DIR/${FILE_DIFF}.diff"
            echo "" >> "$TEMP_DIR/${FILE_DIFF}.diff" 
            echo -e "${RED}Comparison done for $TREE_FILENAME${NC}"
            echo "Diffoscope output is stored in: $TEMP_DIR"
        fi
    fi
done


