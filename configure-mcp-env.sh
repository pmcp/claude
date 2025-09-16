#!/bin/bash

# MCP Environment Configuration Helper
# This script helps you set up API keys and environment variables for MCP servers

set -e

echo "🔧 MCP Environment Configuration Helper"
echo "======================================="
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Shell profile detection
detect_shell_profile() {
    if [[ "$SHELL" == *"zsh"* ]]; then
        echo "$HOME/.zshrc"
    elif [[ "$SHELL" == *"bash"* ]]; then
        if [[ -f "$HOME/.bash_profile" ]]; then
            echo "$HOME/.bash_profile"
        else
            echo "$HOME/.bashrc"
        fi
    else
        echo "$HOME/.profile"
    fi
}

SHELL_PROFILE=$(detect_shell_profile)
echo -e "${BLUE}Detected shell profile: $SHELL_PROFILE${NC}"
echo ""

# Function to add environment variable
add_env_var() {
    local var_name=$1
    local var_value=$2
    local description=$3

    # Check if already exists
    if grep -q "export $var_name=" "$SHELL_PROFILE" 2>/dev/null; then
        echo -e "${YELLOW}⚠️  $var_name already exists in $SHELL_PROFILE${NC}"
        echo "Current value: $(grep "export $var_name=" "$SHELL_PROFILE" | cut -d'=' -f2)"
        read -p "Do you want to update it? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            # Comment out old value
            sed -i.bak "s/^export $var_name=/#export $var_name=/" "$SHELL_PROFILE"
        else
            return
        fi
    fi

    # Add to profile
    echo "" >> "$SHELL_PROFILE"
    echo "# $description" >> "$SHELL_PROFILE"
    echo "export $var_name=\"$var_value\"" >> "$SHELL_PROFILE"

    echo -e "${GREEN}✓ Added $var_name to $SHELL_PROFILE${NC}"
}

# Brave Search API Configuration
echo -e "${YELLOW}1. Brave Search API Configuration${NC}"
echo "   Get your API key from: https://api.search.brave.com/app/keys"
echo ""
read -p "Enter your Brave Search API key (or press Enter to skip): " BRAVE_KEY
if [ ! -z "$BRAVE_KEY" ]; then
    add_env_var "BRAVE_API_KEY" "$BRAVE_KEY" "Brave Search MCP API Key"
fi
echo ""

# GitHub Token Configuration
echo -e "${YELLOW}2. GitHub Token Configuration${NC}"
echo "   Create a token at: https://github.com/settings/tokens"
echo "   Required scopes: repo, read:org, read:user"
echo ""
read -p "Enter your GitHub Personal Access Token (or press Enter to skip): " GITHUB_TOKEN
if [ ! -z "$GITHUB_TOKEN" ]; then
    add_env_var "GITHUB_TOKEN" "$GITHUB_TOKEN" "GitHub MCP Personal Access Token"
fi
echo ""

# SQLite Database Configuration
echo -e "${YELLOW}3. SQLite Database Configuration${NC}"
echo "   SQLite MCP will use database paths specified at runtime"
echo "   No configuration needed here"
echo ""

# PostgreSQL Configuration (optional)
echo -e "${YELLOW}4. PostgreSQL Configuration (Optional)${NC}"
read -p "Do you want to configure PostgreSQL connection? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    read -p "Enter PostgreSQL connection string: " PG_CONNECTION
    if [ ! -z "$PG_CONNECTION" ]; then
        add_env_var "DATABASE_URL" "$PG_CONNECTION" "PostgreSQL MCP Connection String"
    fi
fi
echo ""

# Summary
echo -e "${GREEN}✅ Configuration Complete!${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Reload your shell configuration:"
echo -e "   ${BLUE}source $SHELL_PROFILE${NC}"
echo ""
echo "2. Restart Claude Code"
echo ""
echo "3. The following MCP servers are now configured:"
[ ! -z "$BRAVE_KEY" ] && echo "   ✓ Brave Search"
[ ! -z "$GITHUB_TOKEN" ] && echo "   ✓ GitHub"
echo "   ✓ Playwright (no API key needed)"
echo "   ✓ SQLite (no API key needed)"
[ ! -z "$PG_CONNECTION" ] && echo "   ✓ PostgreSQL"
echo ""
echo -e "${GREEN}Your environment variables have been saved to: $SHELL_PROFILE${NC}"