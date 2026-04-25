# Model Context Protocol (MCP) Servers

Complete reference for all MCPs available in Vibecoding.

---

## What is MCP?

**Model Context Protocol** allows AI agents to use external tools and services. Each MCP server provides a set of tools the agent can invoke during development.

MCP = **Knowledge Graph** (context) + **Tools** (capabilities) = Supercharged development

---

## Essential MCPs (Start Here)

### Required for Full-Stack Vibecoding

| MCP | Install | Purpose |
|-----|---------|---------|
| **magic** | `npx @21st-dev/magic@latest` | Generate shadcn/ui components & pages |
| **supabase** | `npx @supabase/mcp-server@latest` | Database operations, SQL, migrations |
| **github** | `npx @github/github-mcp-server@latest` | GitHub API (PRs, issues, repos) |

These three cover 80% of use cases.

---

## Complete MCP Catalog

### UI & Frontend

| MCP | Command | Use Case |
|-----|---------|----------|
| magic | `npx @21st-dev/magic@latest` | Generate shadcn/ui components |
| UI Explainer | Built-in | Design system guidance |

### Database & Backend

| MCP | Command | Use Case |
|-----|---------|----------|
| supabase | `npx @supabase/mcp-server@latest` | DB + Auth + Storage |
| postgres | `npx @supabase/postgres-mcp@latest` | Raw PostgreSQL SQL |
| firebase | `npx @firebase/mcp@latest` | Firestore, Auth, Storage |
| planetscale | `npx @planetscale/mcp@latest` | Serverless MySQL |
| mongodb | `npx @mongodb/mcp@latest` | Document database |
| redis | `npx @redis/mcp@latest` | Caching, sessions, pub/sub |
| mysql | `npx @mysql/mcp@latest` | MySQL/MariaDB |
| sqlite | `npx @sqlite/mcp@latest` | Local embedded database |
| cockroachdb | `npx @cockroachdb/mcp@latest` | Distributed SQL |

### Payments & Billing

| MCP | Command | Use Case |
|-----|---------|----------|
| **stripe** | `npx @stripe/mcp@latest` | **Payments, subscriptions, invoices** |
| paddle | `npx @paddle/mcp@latest` | Alternative payments |
| gocardless | `npx @gocardless/mcp@latest` | Bank payments (ACH) |

### Email & Communication

| MCP | Command | Use Case |
|-----|---------|----------|
| sendgrid | `npx @sendgrid/mcp@latest` | Transactional email |
| resend | `npx @resend/mcp@latest` | Modern email API |
| mailgun | `npx @mailgun/mcp@latest` | Email service + validation |
| slack | `npx @slack/mcp@latest` | Team chat notifications |
| discord | `npx @discord/mcp@latest` | Community chat |
| telegram | `npx @telegram/mcp@latest` | Messaging |

### Cloud & Storage

| MCP | Command | Use Case |
|-----|---------|----------|
| aws-s3 | `npx @aws-s3/mcp@latest` | Object storage |
| cloudinary | `npx @cloudinary/mcp@latest` | Media (images/videos) |
| vercel | `npx @vercel/mcp@latest` | Deployment |
| netlify | `npx @netlify/mcp@latest` | Static site hosting |
| railway | `npx @railway/mcp@latest` | Infrastructure |
| docker | `npx @docker/mcp@latest` | Container management |

### Monitoring & Analytics

| MCP | Command | Use Case |
|-----|---------|----------|
| sentry | `npx @sentry/mcp@latest` | Error tracking |
| google-analytics | `npx @google-analytics/mcp@latest` | GA4 analytics |
| mixpanel | `npx @mixpanel/mcp@latest` | Product analytics |
| amplitude | `npx @amplitude/mcp@latest` | User behavior |
| datadog | `npx @datadog/mcp@latest` | Observability |

### Project Management

| MCP | Command | Use Case |
|-----|---------|----------|
| linear | `npx @linear/mcp@latest` | Issue tracking |
| jira | `npx @jira/mcp@latest` | Atlassian issues |
| asana | `npx @asana/mcp@latest` | Task management |
| clickup | `npx @clickup/mcp@latest` | Tasks + projects |
| notion | `npx @notionhq/mcp@latest` | Docs + databases |
| gitlab | `npx @gitlab/mcp@latest` | Git + CI/CD |

### Developer Tools

| MCP | Command | Use Case |
|-----|---------|----------|
| browser-tools | `npx @browserbase/mcp@latest` | Browser automation |
| playwright | `npx @microsoft/playwright-mcp@latest` | E2E testing |
| puppeteer | `npx @puppeteer/mcp@latest` | Headless Chrome |
| openai | `npx @openai/mcp@latest` | GPT-4, embeddings |
| anthropic | `npx @anthropic/mcp@latest` | Claude API |
| elevenlabs | `npx @elevenlabs/mcp@latest` | Text-to-speech |
| deepgram | `npx @deepgram/mcp@latest` | Speech-to-text |
| twilio | `npx @twilio/mcp@latest` | SMS/voice calls |
| cloudflare | `npx @cloudflare/mcp@latest` | Edge infrastructure |
| terraform | Built-in | Infrastructure as Code |
| kubernetes | `npx @kubernetes/mcp@latest` | K8s cluster |

---

### Authentication & Identity

| MCP | Command | Use Case |
|-----|---------|----------|
| clerk | Streamable HTTP | Auth snippets, SDK patterns |
| auth0 | `npx @auth0/mcp@latest` | Enterprise authentication |
| okta | `npx @okta/mcp@latest` | SSO + identity management |

### E-commerce & CRM

| MCP | Command | Use Case |
|-----|---------|----------|
| shopify | `npx @shopify/mcp@latest` | E-commerce platform |
| hubspot | `npx @hubspot/mcp@latest` | CRM + marketing |

---

## Installation

### Quick Install

```bash
# Core triad (covers 80% of use cases)
npx @21st-dev/magic@latest
npx @supabase/mcp-server@latest
npx @github/github-mcp-server@latest

# Additional essentials
npx @stripe/mcp@latest           # Payments
npx @playwright/mcp@latest       # Testing
npx @sentry/mcp@latest           # Monitoring
npx @vercel/mcp@latest           # Deploy

# Use local install (npx) or add to .mcp.json
```

### Configure in .mcp.json

```json
{
  "mcpServers": {
    "magic": {
      "command": "npx",
      "args": ["-y", "@21st-dev/magic@latest"],
      "env": {
        "API_KEY": "${MAGIC_API_KEY}"
      }
    },
    "stripe": {
      "command": "npx",
      "args": ["-y", "@stripe/mcp@latest"],
      "env": {
        "STRIPE_API_KEY": "${STRIPE_API_KEY}"
      }
    }
  }
}
```

**Use environment variables** (`${VAR}`) for secrets.

---

## Usage Examples

### Magic MCP (UI)

```
/magic component Button variant="primary" size="lg"
→ components/ui/button.tsx

/magic page Dashboard with stats cards
→ app/dashboard/page.tsx
```

### Stripe MCP (Payments)

```
Create subscription product "Pro Plan" at $29/mo
→ Creates product + price in Stripe dashboard
→ Returns product ID for code
```

### Clerk MCP (Auth)

```
Get clerk_sdk_snippet for "sign-up" with email
→ Returns Clerk SDK snippet for sign-up flow
```

### Supabase MCP (Database)

```
Create users table with email, name, created_at
→ Generates migration + updates schema
```

### GitHub MCP

```
Create PR for feature: add-user-auth
→ PR with title, body from MEMORY.md
```

### Sentry MCP (Monitoring)

```
Get latest errors from last 24h
→ Returns list with stack traces
```

### Vercel MCP (Deploy)

```
Deploy to production
→ Triggers deployment
→ Returns preview URL
```

### Kubernetes MCP (Infrastructure)

```
list pods in namespace "production"
→ Returns pod status, ages, conditions
```

### Slack MCP (Notifications)

```
Send message to #alerts channel
→ Posts formatted Slack message
```

### Playwright MCP (Testing)

```
Generate test for login page
→ Creates valid test script with assertions
```

---

## MCP + Graphify Workflow

```
Human: "Build paid subscription feature"
     ↓
Agent: graphify update . (build knowledge graph)
     ↓
Agent queries graph for relevant files
     ↓
Magic MCP → Generate PricingTable component
     ↓
Supabase MCP → Create subscription tables
     ↓
Stripe MCP → Create product + prices
     ↓
Agent implements API routes + pages
     ↓
GitHub MCP → Create PR
     ↓
Log to MEMORY.md (list MCPs used)
```

Graph = context, MCPs = tools.

---

## MCP Guardrails

### Allowed
- Use any MCP in `.mcp.json`
- Query read-only endpoints
- Generate code with Magic

### Ask First (log to MEMORY)
- Add/remove MCP servers
- Change API keys
- Write to production DB
- Make live payments
- Deploy to production

### Forbidden
- Commit MCP API keys
- Bypass graph queries
- Delete/edit MEMORY.md
- Use MCPs after task completion

---

## Security

1. **Env vars only** - Never commit keys (use `${VAR}` syntax)
2. **Restricted keys** - Use Stripe/Clerk restricted API keys with minimal permissions
3. **Least privilege** - Enable only needed MCPs
4. **Review actions** - Agent explains each MCP call
5. **Test mode** - Use test keys in dev (Stripe test, Clerk dev)
6. **Log everything** - Every MCP call to MEMORY.md
7. **OAuth preferred** - Use OAuth over API keys when available (Stripe, Clerk)

---

## Troubleshooting

### MCP not starting
```bash
npx @package@latest --version  # Test
echo $API_KEY                  # Check env var
python3 -m json.tool .mcp.json # Validate JSON
```

### Tool not found
Most MCPs list tools: `npx @package@latest --list-tools`

### Slow startup
Use persistent server (not `npx`):
```json
{
  "command": "node",
  "args": ["/path/to/mcp/build/index.js"]
}
```

---

## Resources

- MCP Spec: https://spec.modelcontextprotocol.io
- Claude Marketplace: https://claude.ai/marketplace
- 21st Dev Magic: https://21st.dev
- Supabase MCP: https://github.com/supabase-community/mcp-server
- Stripe MCP: https://github.com/stripe/stripe-mcp
- Clerk MCP: https://clerk.com/docs/mcp

---

## MCP Bundles by Use Case

### Full-Stack SaaS Application
```json
{
  "mcpServers": {
    "magic": "UI components",
    "supabase": "Database + auth",
    "stripe": "Billing",
    "clerk": "Authentication",
    "sentry": "Error tracking",
    "github": "PR management",
    "vercel": "Deployment"
  }
}
```

### E-Commerce Store
```json
{
  "mcpServers": {
    "magic": "UI components",
    "shopify": "Store management",
    "stripe": "Payments",
    "cloudinary": "Images",
    "sendgrid": "Emails",
    "google-analytics": "Analytics"
  }
}
```

### Mobile App Backend
```json
{
  "mcpServers": {
    "supabase": "Database + auth",
    "firebase": "Realtime",
    "stripe": "Subscriptions",
    "sentry": "Crash reports",
    "github": "CI/CD",
    "railway": "Hosting"
  }
}
```

### Developer Tools SaaS
```json
{
  "mcpServers": {
    "magic": "Dashboards",
    "mongodb": "Docs",
    "stripe": "Billing",
    "sentry": "Errors",
    "datadog": "Metrics",
    "github": "Integration"
  }
}
```
