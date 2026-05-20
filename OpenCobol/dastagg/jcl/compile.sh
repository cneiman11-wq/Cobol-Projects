#!/bin/bash

PGM="${1:-Listing16-2sub}"
SYSLIB="${DHOME}/dev/cobol/Cobol-Projects/common/cpy"

cobc -x "../cbl/${PGM}.cbl" -I "$SYSLIB" -o "../bin/${PGM}"

if [ "$?" -eq 0 ]; then
    echo "Compilation successful: ${PGM}"
else
    echo "Compiler return code not ZERO for ${PGM}."
    exit 1
fi
