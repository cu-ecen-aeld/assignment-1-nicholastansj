#!/bin/sh
#writer script for creating/overwriting a files with specified string

# check if both arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Error: Two arguments required. Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

# extract the directory path from full file path
writedir=$(dirname "$writefile")

#create the directory path if it doesn't exist
# -p ensures parents are created and no error is thrown if it already exists
if ! mkdir -p "$writedir"; then
    echo "Error: Could not create directory path $writedir"
    exit 1
fi

# attempt to write the string to the file, overwriting existing content
if ! echo "$writestr" > "$writefile"; then
    echo "Error: File $writefile could not be created or written to."
    exit 1
fi

exit 0
