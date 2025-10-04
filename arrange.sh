#!/bin/bash

# Use relative paths so it works anywhere
BASE_DIR="."
FILES_DIR="$BASE_DIR/files"

# Check if 'files' folder exists
if [ ! -d "$FILES_DIR" ]; then
  echo "Directory $FILES_DIR not found!"
  exit 1
fi

# Loop through a–z
for letter in {a..z}; do
  TARGET_DIR="$BASE_DIR/$letter"  # existing a, b, c, ... folder

  # Check if the target folder exists (skip if not)
  if [ ! -d "$TARGET_DIR" ]; then
    echo "Folder $TARGET_DIR does not exist, skipping..."
    continue
  fi

  # Find files in 'files' starting with this letter (case-insensitive)
  matches=$(find "$FILES_DIR" -maxdepth 1 -type f -iname "${letter}*")

  if [ -n "$matches" ]; then
    echo "Moving files starting with '$letter' into $TARGET_DIR/"
    for file in $matches; do
      mv "$file" "$TARGET_DIR/"
    done
  fi
done

echo "✅ Files successfully arranged into existing a–z folders!"
