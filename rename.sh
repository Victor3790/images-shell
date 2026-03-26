#!/bin/bash
# Rename .JPG, .jpeg and .JPEG if needed.

shopt -s nullglob
files=(*.JPG *.jpeg *.JPEG)

if [ ${#files[@]} -gt 0 ]; then
	for file in "${files[@]}"; do
		name="${file%.*}"
		mv -n "$file" "${name}.jpg"
	done
fi
