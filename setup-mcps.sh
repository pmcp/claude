#!/bin/bash

# MCP Setup Script for Claude Code
# This script configures all recommended MCP servers

set -e

echo "🚀 Setting up MCP servers for Claude Code..."

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Claude Code settings file location (macOS)
SETTINGS_FILE="$HOME/Library/Application Support/Claude/claude_desktop_config.json"

# Check if settings file exists
if [ ! -f "$SETTINGS_FILE" ]; then
    echo -e "${YELLOW}Creating Claude Code settings file...${NC}"
    mkdir -p "$(dirname "$SETTINGS_FILE")"
    echo '{"mcpServers": {}}' > "$SETTINGS_FILE"
fi

# Backup existing settings
cp "$SETTINGS_FILE" "$SETTINGS_FILE.backup.$(date +%Y%m%d_%H%M%S)"
echo -e "${GREEN}✓ Backed up existing settings${NC}"

# Read existing settings
EXISTING_SETTINGS=$(cat "$SETTINGS_FILE")

# Function to add or update MCP server configuration
add_mcp_server() {
    local name=$1
    local command=$2
    shift 2
    local args=("$@")

    # Convert args array to JSON array
    local args_json=$(printf '%s\n' "${args[@]}" | jq -R . | jq -s .)

    # Create the server config
    local server_config=$(jq -n \
        --arg cmd "$command" \
        --argjson args "$args_json" \
        '{command: $cmd, args: $args}')

    # Add to settings
    EXISTING_SETTINGS=$(echo "$EXISTING_SETTINGS" | jq \
        --arg name "$name" \
        --argjson config "$server_config" \
        '.mcpServers[$name] = $config')

    echo -e "${GREEN}✓ Configured $name MCP${NC}"
}

# Check for jq
if ! command -v jq &> /dev/null; then
    echo -e "${RED}jq is required but not installed. Installing...${NC}"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        brew install jq
    else
        echo -e "${RED}Please install jq manually${NC}"
        exit 1
    fi
fi

# Configure Brave Search MCP
echo -e "${YELLOW}Configuring Brave Search MCP...${NC}"
add_mcp_server "brave-search" "npx" "-y" "@modelcontextprotocol/server-brave-search"

# Configure Playwright MCP
echo -e "${YELLOW}Configuring Playwright MCP...${NC}"
add_mcp_server "playwright" "npx" "-y" "@modelcontextprotocol/server-playwright"

# Configure GitHub MCP
echo -e "${YELLOW}Configuring GitHub MCP...${NC}"
add_mcp_server "github" "npx" "-y" "@modelcontextprotocol/server-github"

# Configure SQLite MCP
echo -e "${YELLOW}Configuring SQLite MCP...${NC}"
add_mcp_server "sqlite" "npx" "-y" "@modelcontextprotocol/server-sqlite"

# Configure PostgreSQL MCP (optional, uncomment if needed)
# echo -e "${YELLOW}Configuring PostgreSQL MCP...${NC}"
# add_mcp_server "postgresql" "npx" "-y" "@modelcontextprotocol/server-postgresql"

# Write updated settings
echo "$EXISTING_SETTINGS" | jq '.' > "$SETTINGS_FILE"

echo -e "${GREEN}✅ All MCP servers configured successfully!${NC}"
echo ""
echo -e "${YELLOW}⚠️  Important next steps:${NC}"
echo "1. Restart Claude Code for changes to take effect"
echo ""
echo "2. Some MCPs need API keys or configuration:"
echo "   - Brave Search: Set BRAVE_API_KEY environment variable"
echo "   - GitHub: Set GITHUB_TOKEN environment variable"
echo "   - SQLite: Specify database path when using"
echo ""
echo "3. You can test MCPs after restart by checking if they appear in Claude Code's tool list"
echo ""
echo -e "${GREEN}Settings saved to: $SETTINGS_FILE${NC}"
echo -e "${GREEN}Backup saved to: $SETTINGS_FILE.backup.*${NC}"