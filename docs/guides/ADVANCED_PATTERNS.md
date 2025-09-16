# Advanced Claude Code Patterns

## Based on Anthropic's Internal Best Practices

### Cost Optimization (From Anthropic's Experience)

- **Use Sonnet for simple tasks** - Save 80% on cost
- **Clear context at 50% usage** - Prevents slowdown
- **Batch operations together** - Multiple edits in one message
- **Use subagents** - Separate context = fewer tokens
- **Enable hooks** - Reduces manual commands

### The "Anthropic Way" of Using Claude Code

1. **Clear aggressively** - Don't accumulate context
2. **Use subagents liberally** - They're more efficient
3. **Think for complex tasks** - Not for simple ones
4. **Automate with hooks** - Reduce manual work
5. **Test-driven development** - Write tests first
6. **Visual-driven UI** - Mock → implementation

### 1. The "Plan → Act → Review" Pattern

**Anthropic's most successful pattern for complex tasks:**

```bash
# Step 1: Plan (with thinking)
You: /think hard about implementing user authentication with social logins

# Step 2: Act (with subagents)
You: implement the plan using appropriate subagents

# Step 3: Review (automatic)
# The @code-reviewer-proactive will trigger automatically
```

### 2. Headless Mode for Automation

**For CI/CD integration:**

```bash
# Run migrations automatically
claude -p "migrate all .vue files from Options API to Composition API" \
  --output-format stream-json \
  --allowed-tools Edit,Write,Read

# Automated PR reviews
claude -p "review PR #123 for security issues" \
  --allowed-tools Read \
  --output-format json > review.json
```

### 3. Git Worktree Pattern

**Work on multiple features simultaneously:**

```bash
# Create worktrees for parallel development
git worktree add ../feature-auth auth-feature
git worktree add ../feature-dashboard dashboard-feature

# Run separate Claude sessions in each
cd ../feature-auth
claude  # Work on auth

# In another terminal
cd ../feature-dashboard
claude  # Work on dashboard
```

### 4. Context Preservation Strategy

**Anthropic's approach to managing context:**

1. **Clear frequently**: `/clear` after each feature
2. **Use CLAUDE.md**: Store project knowledge persistently
3. **Leverage subagents**: They have separate context windows
4. **Document in task files**: Keep implementation details in tasks/

### 5. The "Visual Mock → Implementation" Pattern

**For frontend development:**

```bash
# Step 1: Provide mock
You: [drag and drop image] implement this design using Nuxt UI 4

# Step 2: Claude implements
Claude: [creates components]

# Step 3: Screenshot comparison
You: take a screenshot and compare to the mock

# Step 4: Iterate
You: adjust the spacing and colors to match exactly
```

### 6. Test-Driven Claude Development

**How Anthropic builds features:**

```bash
# Step 1: Write tests first
You: write Playwright tests for a user registration flow with email verification

# Step 2: Run tests (they fail)
You: run the tests

# Step 3: Implement until green
You: implement the registration flow to make these tests pass

# Step 4: Refactor with confidence
You: refactor the implementation for better performance
```

### 7. The "Spike → Implement → Refactor" Pattern

```bash
# Spike: Quick and dirty
You: quickly prototype a dashboard with fake data

# Implement: Make it real
You: now connect to real API endpoints and handle errors

# Refactor: Make it good
You: refactor for maintainability and add proper types
```

### 8. Proactive Subagent Chaining

**Configure agents to trigger each other:**

```yaml
# In @domain-architect
After designing architecture, suggest: "Use @api-designer for endpoints"

# In @api-designer  
After creating APIs, suggest: "Use @nuxt-ui-builder for UI"

# In @nuxt-ui-builder
After building UI, suggest: "Use @test-fixer to verify"
```

### 9. The "Context Manifest" Pattern

**For complex features spanning multiple files:**

```markdown
## Context Manifest: User Authentication

### Required Files
- layers/auth/composables/useAuth.ts
- layers/auth/server/api/login.post.ts
- layers/auth/pages/login.vue
- layers/auth/middleware/auth.ts

### Load with:
You: read all files in the auth context manifest above
```

### 10. Intelligent Compaction

**Before context hits 75%:**

```bash
# Manual compaction with instructions
You: /compact focusing on keeping the auth implementation details

# Or let hooks handle it automatically
# The pre-compact hook backs up important context
```

## Performance Tips from Anthropic Engineers

1. **Batch file operations**: Read/edit multiple files in one command
2. **Use parallel subagents**: They can work simultaneously
3. **Minimize tool calls**: Plan operations to reduce back-and-forth
4. **Strategic thinking**: Use "think" for planning, not simple tasks
5. **Clear aggressively**: Don't carry unnecessary context

## Cost Optimization

1. **Use Sonnet for simple tasks**: Save Opus for complex work
2. **Leverage subagents**: They're more efficient than main thread
3. **Batch similar operations**: Process multiple files together
4. **Use hooks for automation**: Reduces manual commands
5. **Clear context often**: Reduces token usage

## Debugging Patterns

### When Claude gets stuck:
```bash
# Reset and reload context
/clear
You: read CLAUDE.md and current task file

# Use a subagent for fresh perspective
You: @code-reviewer-proactive analyze why the tests are failing
```

### When performance degrades:
```bash
# Check context usage
You: show context usage

# Clear if above 70%
/clear

# Reload only essential context
You: read only the files we're currently working on
```

Remember: These patterns come from Anthropic's own development of Claude Code with Claude Code. They're battle-tested and continuously refined.