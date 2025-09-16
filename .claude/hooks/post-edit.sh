#!/bin/bash

# Post-edit hook - Formats and validates code after editing

FILE_PATH="$1"

# Only process TypeScript/Vue/JavaScript files
if [[ "$FILE_PATH" == *".ts"* ]] || [[ "$FILE_PATH" == *".vue"* ]] || [[ "$FILE_PATH" == *".js"* ]]; then
    
    # Format with Prettier if available
    if command -v pnpm &> /dev/null && [ -f "package.json" ]; then
        echo "🎨 Formatting $FILE_PATH with Prettier..."
        pnpm prettier --write "$FILE_PATH" 2>/dev/null || true
    fi
    
    # Run type checking on TypeScript files
    if [[ "$FILE_PATH" == *".ts"* ]] && command -v pnpm &> /dev/null; then
        echo "🔍 Type checking $FILE_PATH..."
        pnpm tsc --noEmit "$FILE_PATH" 2>/dev/null || echo "⚠️  Type checking failed - review types"
    fi
    
    echo "✅ Post-processing complete for: $FILE_PATH"
fi

exit 0