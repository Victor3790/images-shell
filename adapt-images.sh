#!/bin/bash
# This script will resize and crop images using imagick to adapt them for the gallery.
# The new images will be in the resiezed directory.

RESIZED_IMAGE_DIR="resized"

echo "Working..."

mkdir -p $RESIZED_IMAGE_DIR

~/magick mogrify -path resized -resize 500 *.jpg
~/magick mogrify -crop 500x300+0+0 ./resized/*.jpg
