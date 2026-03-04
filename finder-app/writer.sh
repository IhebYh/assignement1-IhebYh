#!/bin/sh

writefile=$1
writestr=$2

if [ -z "$writefile" ] || [ -z "$writestr" ]; then
  echo "Usage: $0 <filename> <string>"
  exit 1
fi

mkdir -p "$(dirname "$writefile")"
touch "$writefile"
echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
  echo "Error writing to file: $writefile"
  exit 1
fi