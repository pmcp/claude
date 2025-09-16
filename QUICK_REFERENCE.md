# Quick Reference Card

## 🎯 Essential Commands

### Slash Commands
- `/brief [requirement]` - Structure vague tasks into clear plans
- `/test [feature]` - Generate comprehensive tests
- `/layer [domain]` - Create new domain layer

### Agents (use @)
- `@nuxt-ui-builder` - Create Nuxt UI 4 components
- `@api-designer` - Design type-safe APIs
- `@domain-architect` - Structure domain layers

## 🔧 Key Principles

1. **Tool Order**: Nuxt MCP → Context7 (never skip MCP!)
2. **One Domain = One Layer** (keep isolated)
3. **Always use pnpm** (never npm/yarn)
4. **Nuxt UI 4 only** (not v2/v3)
5. **Test with Playwright** for E2E

## 📁 Project Structure

```
your-project/
├── layers/
│   ├── core/        # Shared utilities
│   ├── [domain]/    # One per domain
├── app/             # Main application  
├── server/          # API routes
└── CLAUDE.md        # Config (you are here)
```

## 🚀 Common Workflows

### New Feature
1. `/brief` the requirement
2. Review the plan
3. Say "implement it"
4. `/test` to add tests

### New Component
```
@nuxt-ui-builder create a [component description]
```

### New API
```
@api-designer create [endpoint description] with NuxtHub
```

### New Domain
```
/layer create [domain-name] layer
```

## 💡 Testing Patterns

### Mock Auth in Tests
```typescript
vi.mock('~/composables/useAuth', () => ({
  useAuth: () => ({
    user: ref({ id: '1' }),
    isAuthenticated: ref(true)
  })
}))
```

### Playwright with Auth
```typescript
test.use({
  storageState: 'tests/.auth/user.json'
})
```

## 🔗 Quick Links

- Nuxt Docs: Use Nuxt MCP
- Nuxt UI: Context7 `/nuxt-ui/ui`
- NuxtHub: Context7 `/nuxthub/core`

---
*Keep this handy while working with Claude Code!*