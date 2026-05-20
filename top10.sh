#!/bin/bash

dir="${1:-.}"

if [ ! -d "$dir" ]; then
    echo "Error: '$dir' no es un directorio válido"
    exit 1
fi

find "$dir" -type f -exec du -b {} + 2>/dev/null | sort -rn | head -10 | while read size file; do
    if [ "$size" -ge 1073741824 ]; then
        human=$(echo "scale=2; $size / 1073741824" | bc)G
    elif [ "$size" -ge 1048576 ]; then
        human=$(echo "scale=2; $size / 1048576" | bc)M
    elif [ "$size" -ge 1024 ]; then
        human=$(echo "scale=2; $size / 1024" | bc)K
    else
        human="${size}B"
    fi
    printf "%s\t%s\n" "$human" "$file"
done
