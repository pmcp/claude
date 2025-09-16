#!/bin/bash

# Pre-edit hook - Validates files before editing
# Prevents editing of sensitive files and checks permissions

FILE_PATH="$1"

# Block sensitive files
if [[ "$FILE_PATH" == *".env"* ]] || [[ "$FILE_PATH" == *"secrets"* ]]; then
    echo "❌ BLOCKED: Cannot edit sensitive file: $FILE_PATH"
    exit 2  # Exit code 2 blocks the operation
fi

# Block node_modules
if [[ "$FILE_PATH" == *"node_modules"* ]]; then
    echo "❌ BLOCKED: Cannot edit node_modules"
    exit 2
fi

# Warn about critical files
if [[ "$FILE_PATH" == *"nuxt.config"* ]] || [[ "$FILE_PATH" == *"package.json"* ]]; then
    echo "⚠️  WARNING: Editing critical configuration file: $FILE_PATH"
fi

echo "✅ Edit approved for: $FILE_PATH"
exit 0