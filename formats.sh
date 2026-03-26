#!/bin/bash

#enable nullglob and list heic files
shopt -s nullglob
files=(*.heic)

if [ ${#files[@]} -gt 0 ]; then
	for file in "${files[@]}"; do
		name="${file%.*}"
		~/magick "$file" "${name}.jpg"
	done
fi
