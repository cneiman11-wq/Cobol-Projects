#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: compile.sh <program-name>"
    echo "Must provide name of program."
    exit 1
fi

PGM="$1"
SYSLIB="${DHOME}/dev/cobol/Cobol-Projects/common/cpy"

cobc -x "../cbl/${PGM}.cbl" -I "$SYSLIB" -o "../bin/${PGM}"

if [ "$?" -eq 0 ]; then
    echo "Compilation successful: ${PGM}"
else
    echo "Compiler return code not ZERO for ${PGM}."
    exit 1
fi
