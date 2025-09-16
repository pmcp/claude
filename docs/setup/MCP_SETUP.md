# MCP (Model Context Protocol) Setup Guide

## Recommended MCP Servers for Nuxt Development

### 1. Context7 (Already mentioned in CLAUDE.md)
**Purpose**: Up-to-date library documentation
**Installation**: Built into Claude Code
**Usage**: Automatic when looking up docs

### 2. Brave Search MCP
**Purpose**: Web search with better control than built-in
**Installation**:
```bash
npx @modelcontextprotocol/create-server brave-search
```
**Benefits**: 
- 2000 free searches/month
- Better for subagents
- More reliable results

### 3. Playwright MCP
**Purpose**: Browser automation and testing
**Installation**:
```bash
npx @modelcontextprotocol/create-server playwright
```
**Usage**: Perfect for E2E testing and screenshot-based development

### 4. GitHub MCP
**Purpose**: Issue management, PR creation
**Installation**:
```bash
npx @modelcontextprotocol/create-server github
```
**Configuration**: Needs GitHub token

### 5. PostgreSQL/SQLite MCP (if using database)
**Purpose**: Direct database access
**Installation**:
```bash
npx @modelcontextprotocol/create-server sqlite  # or postgresql
```

## Setup Instructions

### Adding MCP Servers to Claude Code

1. **Interactive Setup** (Recommended):
   ```bash
   claude mcp add [server-name]
   ```

2. **Manual Configuration**:
   Edit `~/.claude/settings.json`:
   ```json
   {
     "mcpServers": {
       "brave-search": {
         "command": "node",
         "args": ["/path/to/brave-search-server"],
         "env": {
           "BRAVE_API_KEY": "your-api-key"
         }
       }
     }
   }
   ```

### Security Considerations

⚠️ **Only install MCP servers you trust**
- They can access your system
- Review permissions carefully
- Use environment variables for secrets
- Never expose MCP servers to the internet

### Testing MCP Servers

```bash
# List configured servers
claude mcp list

# Test a server
claude mcp test [server-name]
```

## Integration with Your Workflow

### For Testing (Playwright MCP)
```
You: @test-fixer use Playwright MCP to debug the failing E2E test
```

### For Research (Brave Search)
```
You: Use Brave Search MCP to find the latest Nuxt UI 4 changelog
```

### For Git Operations (GitHub MCP)
```
You: Use GitHub MCP to create an issue for the bug we just found
```

## Best Practices

1. **Limit MCP access per subagent** - Don't give all tools to all agents
2. **Use local MCP servers** when possible (faster, more secure)
3. **Monitor MCP usage** - Some have API limits
4. **Version control MCP configs** - Add to your project's .claude/settings.json

## Troubleshooting

### MCP Not Working?
1. Check server is running: `claude mcp list`
2. Verify permissions in agent config
3. Check API keys/credentials
4. Review debug logs: `claude --debug`

### Performance Issues?
- Use local servers over remote
- Cache responses when possible
- Limit concurrent MCP calls

Remember: MCP servers extend Claude's capabilities significantly but require careful configuration and security consideration.