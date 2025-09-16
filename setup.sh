#!/bin/bash

# Claude Code Setup Script - Enhanced Edition
# Based on Anthropic best practices and cookbook patterns

echo "🚀 Setting up Claude Code Environment (Enhanced)..."
echo ""

# Get the directory where this script is located
SETUP_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Function to copy files to project
setup_project() {
    local PROJECT_DIR="$1"
    
    if [ ! -d "$PROJECT_DIR" ]; then
        echo "❌ Directory $PROJECT_DIR does not exist"
        return 1
    fi
    
    echo "📁 Setting up in: $PROJECT_DIR"
    echo ""
    
    # Copy CLAUDE.md
    if [ -f "$SETUP_DIR/CLAUDE.md" ]; then
        cp "$SETUP_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md"
        echo "✅ Copied CLAUDE.md (Enhanced with Anthropic patterns)"
    else
        echo "⚠️  CLAUDE.md not found"
    fi
    
    # Create .claude directory structure
    mkdir -p "$PROJECT_DIR/.claude/agents"
    mkdir -p "$PROJECT_DIR/.claude/slash-commands"
    echo "✅ Created .claude directory structure"
    
    # Copy agents
    if [ -d "$SETUP_DIR/.claude/agents" ] && [ "$(ls -A $SETUP_DIR/.claude/agents)" ]; then
        cp -r "$SETUP_DIR/.claude/agents/"* "$PROJECT_DIR/.claude/agents/"
        agent_count=$(ls -1 $SETUP_DIR/.claude/agents | wc -l)
        echo "✅ Copied $agent_count specialized agents:"
        echo -e "${CYAN}   • nuxt-ui-builder - UI component specialist${NC}"
        echo -e "${CYAN}   • api-designer - API endpoint expert${NC}"
        echo -e "${CYAN}   • domain-architect - DDD layer specialist${NC}"
        echo -e "${CYAN}   • git-specialist - Git workflow automation${NC}"
        echo -e "${CYAN}   • test-mock-specialist - Testing with mocks${NC}"
    fi
    
    # Copy slash commands
    if [ -d "$SETUP_DIR/.claude/slash-commands" ] && [ "$(ls -A $SETUP_DIR/.claude/slash-commands)" ]; then
        cp -r "$SETUP_DIR/.claude/slash-commands/"* "$PROJECT_DIR/.claude/slash-commands/"
        command_count=$(ls -1 $SETUP_DIR/.claude/slash-commands | wc -l)
        echo "✅ Copied $command_count slash commands:"
        echo -e "${CYAN}   • /brief - Structure vague requirements${NC}"
        echo -e "${CYAN}   • /test - Generate comprehensive tests${NC}"
        echo -e "${CYAN}   • /layer - Create domain layers${NC}"
        echo -e "${CYAN}   • /refine - Iterative code improvement${NC}"
        echo -e "${CYAN}   • /parallel - Orchestrate parallel tasks${NC}"
    fi
    
    # Copy documentation files to docs folder
    mkdir -p "$PROJECT_DIR/docs/setup" "$PROJECT_DIR/docs/guides"

    if [ -f "$SETUP_DIR/docs/guides/QUICK_REFERENCE.md" ]; then
        cp "$SETUP_DIR/docs/guides/QUICK_REFERENCE.md" "$PROJECT_DIR/docs/guides/"
        echo "✅ Copied docs/guides/QUICK_REFERENCE.md"
    fi

    if [ -f "$SETUP_DIR/docs/setup/SETUP_INSTRUCTIONS.md" ]; then
        cp "$SETUP_DIR/docs/setup/SETUP_INSTRUCTIONS.md" "$PROJECT_DIR/docs/setup/"
        echo "✅ Copied docs/setup/SETUP_INSTRUCTIONS.md"
    fi
    
    echo ""
    echo "🎉 Setup complete for $PROJECT_DIR!"
    echo ""
    echo "📊 Configuration Summary:"
    echo "  • Framework: Nuxt with Nuxt UI 4"
    echo "  • Architecture: Domain-Driven Layers"
    echo "  • Testing: Vitest + Playwright"
    echo "  • Deployment: NuxtHub (Cloudflare)"
    echo "  • Patterns: Anthropic best practices"
}

# Check if setup files exist
check_setup_files() {
    local missing=0
    
    echo "Checking setup files..."
    echo ""
    
    if [ ! -f "$SETUP_DIR/CLAUDE.md" ]; then
        echo "❌ Missing: CLAUDE.md"
        missing=1
    fi
    
    if [ ! -d "$SETUP_DIR/.claude/agents" ]; then
        echo "❌ Missing: .claude/agents directory"
        missing=1
    fi
    
    if [ ! -d "$SETUP_DIR/.claude/slash-commands" ]; then
        echo "❌ Missing: .claude/slash-commands directory"
        missing=1
    fi
    
    if [ $missing -eq 1 ]; then
        echo ""
        echo "⚠️  Some setup files are missing. Make sure you're running this from the claudeSetup directory."
        return 1
    fi
    
    echo "✅ All setup files found"
    echo ""
    return 0
}

# Main script
check_setup_files
if [ $? -ne 0 ]; then
    exit 1
fi

# Interactive mode
echo -e "${GREEN}Claude Code Setup - Enhanced Edition${NC}"
echo "Based on Anthropic's best practices and cookbook patterns"
echo ""
echo "Where would you like to install the setup?"
echo ""
echo "1) Current directory: $(pwd)"
echo "2) Specify a different directory"
echo "3) Cancel"
echo ""
read -p "Choose (1-3): " choice

case $choice in
    1)
        if [ "$SETUP_DIR" = "$(pwd)" ]; then
            echo ""
            echo "⚠️  Cannot install in the setup directory itself."
            echo "Please choose a different directory."
            exit 1
        fi
        setup_project "$(pwd)"
        ;;
    2)
        read -p "Enter project directory path: " custom_dir
        # Expand ~ to home directory
        custom_dir="${custom_dir/#\~/$HOME}"
        
        if [ "$SETUP_DIR" = "$custom_dir" ]; then
            echo ""
            echo "⚠️  Cannot install in the setup directory itself."
            echo "Please choose a different directory."
            exit 1
        fi
        
        setup_project "$custom_dir"
        ;;
    3)
        echo "Installation cancelled."
        exit 0
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

echo "📚 Next steps:"
echo ""
echo -e "${GREEN}Key Features (NEW):${NC}"
echo "  • Parallel execution for faster development"
echo "  • Git workflow automation (90% of operations)"
echo "  • Advanced testing with auth mocks"
echo "  • Iterative refinement patterns"
echo "  • Claude 4 prompt engineering"
echo ""
echo -e "${GREEN}Quick Start:${NC}"
echo "1. Open your project in Claude Code"
echo "2. Try: /brief to structure your next task"
echo "3. Use: @git-specialist for commits and PRs"
echo "4. Run: /parallel for multi-task execution"
echo ""
echo -e "${GREEN}Documentation:${NC}"
echo "  • Read docs/setup/SETUP_INSTRUCTIONS.md for detailed guide"
echo "  • Keep docs/guides/QUICK_REFERENCE.md handy while coding"
echo ""
echo -e "${YELLOW}Pro Tip:${NC} Start with /brief for any new feature!"
echo ""
echo "Happy coding! 🚀"
