#!/bin/bash

# Quick Setup for Existing Projects
# Safe, non-destructive installation

echo "🔄 Claude Code Setup for Existing Projects"
echo ""

SETUP_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_DIR="$(pwd)"

# Check if we're in a Nuxt project
if [ ! -f "nuxt.config.ts" ] && [ ! -f "nuxt.config.js" ]; then
    echo "⚠️  Warning: No nuxt.config found. Is this a Nuxt project?"
    read -p "Continue anyway? (y/n): " confirm
    if [ "$confirm" != "y" ]; then
        exit 1
    fi
fi

# Backup existing CLAUDE.md if it exists
if [ -f "CLAUDE.md" ]; then
    echo "📦 Backing up existing CLAUDE.md to CLAUDE.backup.md"
    cp CLAUDE.md CLAUDE.backup.md
    
    echo ""
    echo "You have an existing CLAUDE.md. Choose an option:"
    echo "1) Merge with new configuration (recommended)"
    echo "2) Replace with new configuration"
    echo "3) Keep existing (agents/commands only)"
    read -p "Choice (1-3): " merge_choice
    
    case $merge_choice in
        1)
            echo "📝 Creating CLAUDE.enhanced.md for you to merge manually"
            cp "$SETUP_DIR/CLAUDE.md" CLAUDE.enhanced.md
            echo "✅ Review CLAUDE.enhanced.md and merge what you need"
            ;;
        2)
            cp "$SETUP_DIR/CLAUDE.md" CLAUDE.md
            echo "✅ Replaced with new CLAUDE.md (backup saved)"
            ;;
        3)
            echo "✅ Keeping your existing CLAUDE.md"
            ;;
    esac
else
    cp "$SETUP_DIR/CLAUDE.md" CLAUDE.md
    echo "✅ Added CLAUDE.md"
fi

# Add agents and commands
mkdir -p .claude/agents .claude/slash-commands

# Copy agents (won't overwrite existing)
for agent in "$SETUP_DIR/.claude/agents/"*.md; do
    filename=$(basename "$agent")
    if [ ! -f ".claude/agents/$filename" ]; then
        cp "$agent" ".claude/agents/"
        echo "✅ Added agent: $filename"
    else
        echo "⏭️  Skipped existing agent: $filename"
    fi
done

# Copy commands (won't overwrite existing)
for cmd in "$SETUP_DIR/.claude/slash-commands/"*.md; do
    filename=$(basename "$cmd")
    if [ ! -f ".claude/slash-commands/$filename" ]; then
        cp "$cmd" ".claude/slash-commands/"
        echo "✅ Added command: $filename"
    else
        echo "⏭️  Skipped existing command: $filename"
    fi
done

# Copy guides to docs folder
mkdir -p docs/setup docs/guides
cp "$SETUP_DIR/docs/setup/EXISTING_PROJECTS_GUIDE.md" docs/setup/
cp "$SETUP_DIR/docs/guides/QUICK_REFERENCE.md" docs/guides/

echo ""
echo "✨ Setup complete!"
echo ""
echo "📚 Start with these commands:"
echo "  • /brief - Structure your next task"
echo "  • /track init - Start tracking decisions"
echo "  • @template-scout - Find existing solutions"
echo ""
echo "📖 Read docs/setup/EXISTING_PROJECTS_GUIDE.md for integration tips"
echo ""
echo "🎯 Your existing code and patterns are preserved!"
