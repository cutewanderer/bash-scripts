#!/bin/bash

files=()
old_ext=""
new_ext=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --file)
            files+=("$2")
            shift 2
            ;;
        --extension)
            old_ext="$2"
            shift 2
            ;;
        --replacement)
            new_ext="$2"
            shift 2
            ;;
        *)
            shift
            ;;
    esac
done

if [[ -z "$old_ext" || -z "$new_ext" || ${#files[@]} -eq 0 ]]; then
    echo "Usage: $0 --file <file1> [--file <file2> ...] --extension <old_ext> --replacement <new_ext>"
    exit 1
fi

for file in "${files[@]}"; do
    abs_path=$(readlink -f "$file") || continue
    dir=$(dirname "$abs_path")
    base=$(basename "$abs_path")
    name="${base%.*}"
    ext="${base##*.}"

    if [[ "$ext" == "$old_ext" ]]; then
        new_file="$dir/$name.$new_ext"
        mv "$abs_path" "$new_file"
        echo "$new_file"
    else
        echo "$abs_path"
    fi
done