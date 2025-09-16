# Claude Code Workflow Scenarios

Practice these common development scenarios to master the Claude Code workflow. Each scenario shows the optimal command sequence and decision points.

## Complete Feature Development with /workflow

For complete features, use the workflow command that orchestrates the entire lifecycle:

```
You: /workflow create a complete user dashboard with stats

[Claude orchestrates planning → implementation → testing → review]
```

This automatically:
- Plans the architecture
- Implements components
- Adds tests
- Reviews code quality
- Suggests next steps

## Scenario 1: Building a User Authentication System

### Your Commands:
```
1. /brief I need a complete authentication system with login, register, password reset, and social login options

2. [After brief] "Yes, check for existing solutions first"

3. [After templates found] "Adapt the auth from SaaS template but add Google and GitHub OAuth"

4. [After implementation] "Add comprehensive tests including edge cases"

5. [If you notice issues] "Check for code smells and fix any issues"

6. /track feature "authentication"

7. "Create a PR with a good description"
```

### Key Decision Points:
- Choose between JWT or session-based auth
- Decide on OAuth providers
- Set token expiration times
- Choose email service for password reset

---

## Scenario 2: Adding a Real-time Notification System

### Your Commands:
```
1. /brief Users need real-time notifications for messages, alerts, and system updates. Should work across browser tabs

2. "Check what notification patterns exist in templates"

3. "Use SSE for real-time updates, not WebSockets since we're on Cloudflare"

4. /parallel Run these in parallel:
   - Design the notification API
   - Create notification UI components  
   - Set up notification preferences schema
   - Create test fixtures for different notification types

5. "Add toast notifications for immediate feedback and a notification center for history"

6. [After implementation] "@code-smell-detector review the implementation"

7. /test Generate E2E tests for notification delivery

8. /track feature "notifications"
```

### Key Decision Points:
- SSE vs WebSockets vs Polling
- Notification persistence strategy
- Cross-tab synchronization method
- Notification grouping logic

---

## Scenario 3: Migrating Existing Code to Layers Architecture

### Your Commands:
```
1. "Analyze the current structure and identify domains"

2. /layer Create a user domain layer

3. "Move all user-related code to the user layer without breaking existing imports"

4. /refine Improve the code while moving it

5. "Ensure all tests still pass"

6. "@code-smell-detector check for any issues introduced during migration"

7. /track custom "migration-to-layers"

8. "Document the new architecture in a README"
```

### Key Decision Points:
- Which domains to extract first
- How to handle shared utilities
- Whether to maintain backward compatibility
- Migration timeline (all at once vs gradual)

---

## Scenario 4: Performance Optimization Task

### Your Commands:
```
1. "Analyze the dashboard page load performance"

2. /brief The dashboard takes 3+ seconds to load, optimize it to under 1 second

3. "Check for unnecessary API calls and redundant component renders"

4. /parallel Optimize these areas:
   - Implement lazy loading for heavy components
   - Add caching to API responses
   - Optimize images with Nuxt Image
   - Add loading skeletons

5. "Measure performance before and after changes"

6. /test Add performance tests to prevent regression

7. "@code-smell-detector check if optimizations introduced complexity"

8. /track custom "performance-optimization"
```

### Key Decision Points:
- Client vs server-side caching
- Which components to lazy load
- Image optimization strategy
- Loading state UX

---

## Scenario 5: Creating a Public API with Documentation

### Your Commands:
```
1. /brief Create a public REST API for our service with rate limiting, API keys, and documentation

2. "Check templates for API documentation patterns"

3. "@api-designer Design RESTful endpoints following best practices"

4. "Implement API key authentication and rate limiting using KV storage"

5. "Generate OpenAPI/Swagger documentation"

6. /test Create tests for rate limiting and auth

7. "@code-smell-detector review API design patterns"

8. "Create an API documentation page using the docs template"

9. /track feature "public-api"
```

### Key Decision Points:
- REST vs GraphQL
- API versioning strategy
- Rate limit thresholds
- API key rotation policy

---

## Scenario 6: Building a Complex Form with Multi-step Wizard

### Your Commands:
```
1. /brief Create a multi-step onboarding form with validation, file upload, and progress saving

2. "@template-scout Find form wizard examples"

3. "Build using Nuxt UI form components with Zod validation"

4. "Save progress to localStorage between steps"

5. /parallel Implement:
   - Form step components
   - Validation schemas
   - File upload to blob storage
   - Progress persistence

6. /test Generate tests for each step and validation rules

7. "@code-smell-detector check form complexity"

8. /refine Simplify the form logic if too complex

9. /track feature "onboarding-wizard"
```

### Key Decision Points:
- Validation strategy (per step vs on submit)
- Progress saving frequency
- File upload size limits
- Mobile responsive approach

---

## Scenario 7: Implementing Search with Filters

### Your Commands:
```
1. /brief Add search functionality with filters, sorting, and pagination to product listings

2. "@template-scout Find search UI patterns"

3. "Implement using Nuxt UI's search and filter components"

4. "Use URL query params for filter state to enable sharing"

5. "Add debouncing to search input"

6. /test Test search with edge cases like special characters

7. "@code-smell-detector review search implementation"

8. "Add search analytics tracking"

9. /track feature "product-search"
```

### Key Decision Points:
- Client vs server-side filtering
- Search algorithm (exact vs fuzzy)
- Filter persistence strategy
- Results per page

---

## Scenario 8: Setting Up CI/CD Pipeline

### Your Commands:
```
1. /brief Set up automated testing and deployment with GitHub Actions to NuxtHub

2. "Create GitHub Actions workflow for testing on PR"

3. "Add deployment workflow for main branch"

4. /parallel Set up:
   - Linting and type checking
   - Unit and E2E tests
   - Build verification
   - Automatic deployment

5. "Add status badges to README"

6. /test Verify workflows work correctly

7. /track custom "ci-cd-setup"

8. "Document the deployment process"
```

### Key Decision Points:
- Test coverage requirements
- Deployment environments (staging/prod)
- Secret management
- Rollback strategy

---

## Scenario 9: Debugging Production Issue

### Your Commands:
```
1. "Check the error logs for the reported issue"

2. "Reproduce the issue locally with the same data"

3. /brief Fix the billing calculation error affecting pro users

4. "@test-mock-specialist Create tests that reproduce the bug"

5. "Fix the calculation logic"

6. "Verify all edge cases are handled"

7. "@code-smell-detector ensure fix doesn't introduce new issues"

8. "@git-specialist Create hotfix branch and PR"

9. /track custom "hotfix-billing-calculation"
```

### Key Decision Points:
- Hotfix vs normal release
- Regression test requirements
- User communication
- Data correction needs

---

## Scenario 10: Creating a Mobile-Responsive Landing Page

### Your Commands:
```
1. /brief Create a high-converting landing page with hero, features, testimonials, pricing, and CTA

2. "@template-scout Find the best landing page template"

3. "Adapt the landing template with our brand colors and content"

4. "Ensure perfect mobile responsiveness"

5. /parallel Create:
   - Hero section with animation
   - Features grid
   - Testimonials carousel
   - Pricing table
   - Contact form

6. "Add micro-interactions and smooth scrolling"

7. "@code-smell-detector check for performance issues"

8. /test Add visual regression tests

9. "Optimize for Core Web Vitals"

10. /track feature "landing-page"
```

### Key Decision Points:
- Animation library choice
- Image optimization strategy
- Form handler (server vs client)
- A/B testing setup

---

## Pro Tips for All Scenarios:

### Start Every Feature:
```
/brief [clear description]
/track feature "[name]"
```

### During Development:
```
- Ask for template checks first
- Use /parallel when possible
- Request tests as you go
- Run @code-smell-detector before finishing
```

### End Every Feature:
```
@git-specialist create PR
/track feature "[name]"
```

### Daily Habits:
```
Morning: /track init
Evening: /track daily
Friday: /track report weekly
```

---

## Quick Decision Framework:

When Claude asks for decisions, consider:

1. **Simplest solution first** - Can existing templates solve this?
2. **Performance from start** - Don't optimize later, design for it
3. **Test critical paths** - Not everything needs 100% coverage
4. **Document why** - Decisions are more important than implementations
5. **Review before commit** - Always run code smell detector

Remember: The commands guide Claude, but your decisions shape the result!