#!/bin/sh

# check if both arguments are provided
if [ "$#" -lt 2 ]; then
    echo "Error: Two arguments are required."
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

# check if first argument (filesdir) is a valid directory
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a valid directory or does not exist."
    exit 1
fi

# count the number of files in the directory and subdirectories
# type -f ensures we count only regular files
number_of_files=$(find "$filesdir" -type f | wc -l)

# count the number of matching lines containing "searchstr"
# grep -r searches recursively and counting of lines we use -r and pipe to wordcount wc, lines -l 
number_of_matching_lines=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $number_of_files and the number of matching lines are $number_of_matching_lines"
