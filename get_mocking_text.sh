#!/usr/bin/env bash

# Randomly alters the casing of alphabetic characters in a string.
# Usage: ./get_mocking_text.sh "Your text here" [-v]
# https://github.com/dwhiteplume/Mocking-Text-Generator

TEXT="$1"
VERBOSE=false

# Check for verbose flag
if [[ "$2" == "-v" ]]; then
    VERBOSE=true
fi

RESULT=""

for (( i=0; i<${#TEXT}; i++ )); do
    CHAR="${TEXT:$i:1}"
    if [[ "$CHAR" =~ [A-Za-z] ]]; then
        if (( RANDOM % 2 )); then
            RESULT+="${CHAR^^}"
            $VERBOSE && echo "VERBOSE: true"
        else
            RESULT+="${CHAR,,}"
            $VERBOSE && echo "VERBOSE: false"
        fi
    else
        RESULT+="$CHAR"
        $VERBOSE && echo "VERBOSE: not letter"
    fi
done

echo "$RESULT"
