#!/bin/bash
# scripts/process_image.sh
# Usage: ./process_image.sh <input_png> <slug> [output_dir]

INPUT_PNG="$1"
SLUG="$2"
OUTPUT_DIR="${3:-static/images/blog}"
OUTPUT_WEBP="${OUTPUT_DIR}/${SLUG}.webp"

if [ -z "$INPUT_PNG" ] || [ -z "$SLUG" ]; then
  echo "Error: Missing arguments. Usage: ./process_image.sh <input_png> <slug> [output_dir]"
  exit 1
fi

if [ ! -f "$INPUT_PNG" ]; then
  echo "Error: Input file '$INPUT_PNG' not found."
  exit 1
fi

# Check for dependencies
if ! command -v cwebp &> /dev/null; then
    echo "Error: 'cwebp' not found. Please install webp (e.g., 'brew install webp' or 'apt install webp')."
    exit 1
fi

mkdir -p "$OUTPUT_DIR"
cwebp -q 80 "$INPUT_PNG" -o "$OUTPUT_WEBP"

if [ $? -eq 0 ]; then
  echo "Success: Converted and saved to $OUTPUT_WEBP"
else
  echo "Error: WebP conversion failed."
  exit 1
fi
