# Testing with Authentication - Claude Code Solutions

## The Problem
Claude needs to test features but can't log in to your app directly. Here are battle-tested solutions.

## Solution 1: Test User with Environment Variables (Simplest)

### Setup Test Credentials
```bash
# .env.local
TEST_USER_EMAIL=claude@test.local
TEST_USER_PASSWORD=test-password-12345
TEST_USER_TOKEN=static-jwt-token-for-testing
```

### Create Test Mode Middleware
```typescript
// server/middleware/test-auth.ts
export default defineEventHandler(async (event) => {
  // Only in development
  if (process.env.NODE_ENV !== 'development') return
  
  // Check for test mode header or cookie
  const testMode = getHeader(event, 'x-test-mode') || 
                   getCookie(event, 'test-mode')
  
  if (testMode === 'claude-testing') {
    // Inject test user into context
    event.context.user = {
      id: 'test-user-001',
      email: process.env.TEST_USER_EMAIL,
      name: 'Claude Test User',
      role: 'admin' // Give Claude admin for testing
    }
  }
})
```

### Tell Claude How to Use It
```markdown
# In your CLAUDE.md

## Testing with Authentication

When you need to test authenticated features:

1. Add cookie: `test-mode=claude-testing`
2. Or add header: `x-test-mode: claude-testing`
3. You'll be authenticated as admin user

Example:
```bash
curl -H "x-test-mode: claude-testing" http://localhost:3000/api/protected
```
```

---

## Solution 2: Bypass Routes for Development (Quick)

### Create Bypass Endpoints
```typescript
// server/api/auth/test-login.post.ts
export default defineEventHandler(async (event) => {
  // Only available in development
  if (process.env.NODE_ENV === 'production') {
    throw createError({ statusCode: 404 })
  }
  
  const { role = 'user' } = await readBody(event)
  
  // Generate test session
  const testUser = {
    id: `test-${Date.now()}`,
    email: 'claude@test.local',
    name: 'Claude Tester',
    role
  }
  
  // Set auth cookie
  setCookie(event, 'auth-token', generateTestToken(testUser), {
    httpOnly: true,
    secure: false, // For local testing
    sameSite: 'lax',
    maxAge: 60 * 60 * 24 // 24 hours
  })
  
  return {
    user: testUser,
    message: 'Test login successful'
  }
})
```

### Usage
```bash
# Claude can run this to get authenticated
curl -X POST http://localhost:3000/api/auth/test-login \
  -H "Content-Type: application/json" \
  -d '{"role": "admin"}'
```

---

## Solution 3: Seeded Test Users (Professional)

### Database Seeders
```typescript
// server/api/admin/seed.post.ts
export default defineEventHandler(async (event) => {
  if (process.env.NODE_ENV === 'production') {
    throw createError({ statusCode: 404 })
  }
  
  const db = useDatabase()
  
  // Create test users with known credentials
  const testUsers = [
    {
      email: 'admin@test.local',
      password: await hashPassword('admin123'),
      role: 'admin',
      name: 'Admin Tester'
    },
    {
      email: 'user@test.local', 
      password: await hashPassword('user123'),
      role: 'user',
      name: 'User Tester'
    },
    {
      email: 'pro@test.local',
      password: await hashPassword('pro123'),
      role: 'pro',
      name: 'Pro Tester',
      subscription: 'pro_plan'
    }
  ]
  
  for (const user of testUsers) {
    await db.insert(users).values(user).onConflictDoNothing()
  }
  
  return {
    message: 'Test users created',
    users: testUsers.map(u => ({ email: u.email, password: u.password }))
  }
})
```

### Tell Claude the Credentials
```markdown
# In QUICK_REFERENCE.md or CLAUDE.md

## Test Users

Run seed first: `curl -X POST http://localhost:3000/api/admin/seed`

Then use these accounts:
- Admin: admin@test.local / admin123
- User: user@test.local / user123  
- Pro: pro@test.local / pro123
```

---

## Solution 4: Mock Mode (Most Elegant)

### Global Mock Mode Toggle
```typescript
// composables/useAuth.ts
export const useAuth = () => {
  // Check for mock mode
  const mockMode = process.env.MOCK_AUTH === 'true' || 
                   useState('mockAuth', () => false)
  
  if (mockMode.value) {
    return {
      user: ref({
        id: 'mock-user',
        email: 'mock@test.local',
        role: 'admin'
      }),
      isAuthenticated: ref(true),
      login: async () => true,
      logout: async () => true
    }
  }
  
  // Normal auth implementation
  return useRealAuth()
}
```

### Enable via Config
```typescript
// nuxt.config.ts
export default defineNuxtConfig({
  runtimeConfig: {
    public: {
      mockAuth: process.env.MOCK_AUTH === 'true'
    }
  }
})
```

### Usage
```bash
# Start with mock auth
MOCK_AUTH=true pnpm dev
```

---

## Solution 5: Playwright Auth State (For E2E)

### Pre-authenticate and Save State
```typescript
// tests/auth.setup.ts
import { test as setup, expect } from '@playwright/test'

const authFile = 'tests/.auth/user.json'

setup('authenticate', async ({ page }) => {
  // Use test credentials
  await page.goto('/login')
  await page.fill('[name="email"]', 'test@test.local')
  await page.fill('[name="password"]', 'testpass123')
  await page.click('button[type="submit"]')
  
  await page.waitForURL('/dashboard')
  
  // Save authentication state
  await page.context().storageState({ path: authFile })
})
```

### Reuse in Tests
```typescript
// playwright.config.ts
export default defineConfig({
  projects: [
    {
      name: 'setup',
      testMatch: /.*\.setup\.ts/
    },
    {
      name: 'tests',
      dependencies: ['setup'],
      use: {
        storageState: 'tests/.auth/user.json'
      }
    }
  ]
})
```

---

## Solution 6: API Key for Claude (Recommended)

### Create API Key System
```typescript
// server/api/[...].ts - API middleware
export default defineEventHandler(async (event) => {
  const apiKey = getHeader(event, 'x-api-key')
  
  if (apiKey === process.env.CLAUDE_API_KEY) {
    // Give Claude full access
    event.context.user = {
      id: 'claude-api-user',
      email: 'claude@api.local',
      role: 'admin',
      isApiUser: true
    }
    event.context.authenticated = true
  }
})
```

### Configure for Claude
```bash
# .env.local
CLAUDE_API_KEY=claude-dev-key-12345
```

### Tell Claude
```markdown
# CLAUDE.md

## API Testing

For authenticated requests, add header:
`x-api-key: claude-dev-key-12345`

This gives you admin access to all endpoints.
```

---

## Best Practices Setup

### 1. Create Test Helper
```typescript
// server/utils/test-helpers.ts
export function isTestMode() {
  return process.env.NODE_ENV === 'development' && 
         (process.env.TEST_MODE === 'true' ||
          process.env.CLAUDE_TESTING === 'true')
}

export function getTestUser(role = 'user') {
  return {
    id: `test-${role}-${Date.now()}`,
    email: `${role}@test.local`,
    name: `Test ${role}`,
    role,
    isTest: true
  }
}
```

### 2. Add to Middleware
```typescript
// server/middleware/01.auth.ts
export default defineEventHandler(async (event) => {
  // Normal auth check
  const user = await normalAuthCheck(event)
  
  // Fallback to test mode if no user
  if (!user && isTestMode()) {
    const testHeader = getHeader(event, 'x-test-role')
    if (testHeader) {
      event.context.user = getTestUser(testHeader)
    }
  }
})
```

### 3. Document for Claude
```markdown
# Testing Guide

## Quick Authentication

1. **For API calls**: Add header `x-test-role: admin`
2. **For browser**: Visit `/api/auth/test-login` first
3. **For E2E**: Tests auto-authenticate

## Test Scenarios by Role

### Admin Testing
`x-test-role: admin` - Full access

### User Testing  
`x-test-role: user` - Standard access

### Pro Testing
`x-test-role: pro` - Premium features
```

---

## Recommended Approach

For most projects, combine:

1. **API Key** for Claude's direct API testing
2. **Test Login Endpoint** for browser testing
3. **Seeded Users** for consistent test data

This gives Claude flexibility while keeping security intact.

## Security Note

⚠️ **NEVER deploy test modes to production!**

Add safeguards:
```typescript
if (process.env.NODE_ENV === 'production') {
  throw new Error('Test mode not available in production')
}
```

Use environment variables to ensure test features only work locally.