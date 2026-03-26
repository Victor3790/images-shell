#!/bin/bash

#enable nullglob and list heic files
shopt -s nullglob
files=(*.heic)

if [ ${#files[@]} -gt 0 ]; then
	for file in "${files[@]}"; do
		echo "$file"
	done
fi
