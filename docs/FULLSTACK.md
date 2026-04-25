# Full-Stack Development

Patterns for building full-stack applications with Vibecoding.

---

## Stack Recommendation

### Frontend

**Framework:** Next.js 14+ (App Router)
- React Server Components by default
- Client components for interactivity
- Built-in routing, API routes, SSR

**UI Library:** shadcn/ui + Tailwind CSS
- Accessible components out of the box
- Fully customizable with Tailwind
- No npm install needed (copy-paste components)
- Dark mode support

**Styling:** Tailwind CSS
- Utility-first
- Design system via `tailwind.config.ts`
- CSS variables for theming

**State Management:**
- Server state: TanStack Query (if needed)
- Client state: Zustand or React Context
- Form state: React Hook Form + Zod

### Backend

**API:** Next.js API Routes (or standalone FastAPI/Express)
- Write APIs in `app/api/`
- Type-safe with TypeScript
- Automatic OpenAPI docs (if needed)

**Database:** Supabase (PostgreSQL)
- Auth built-in
- Real-time subscriptions
- Row-level security
- Auto-generated TypeScript types

**ORM:** Drizzle ORM (recommended) or Prisma
- Type-safe SQL queries
- Migrations as code
- Schema validation with Zod

### Auth

**Clerk** (recommended) or NextAuth.js
- Drop-in authentication UI
- Role-based access control
- Session management
- Social logins

---

## Project Structure

```
app/
├── api/                    # API routes
│   ├── auth/              # Authentication endpoints
│   ├── users/             # User CRUD
│   └── generate/          # AI generation endpoint
├── dashboard/             # Protected pages
│   ├── page.tsx          # Dashboard home
│   └── layout.tsx        # Dashboard layout
├── sign-in/              # Authentication pages
├── sign-up/
├── layout.tsx            # Root layout (with auth provider)
├── page.tsx              # Landing page
└── globals.css           # Tailwind imports

components/
├── ui/                   # shadcn/ui components (button, card, etc.)
├── features/            # Feature-specific components
│   ├── auth/
│   ├── dashboard/
│   └── generator/
├── layouts/             # Page layouts
└── providers/           # Context providers

lib/
├── db/                  # Database client (Supabase)
├── services/            # Business logic
├── utils/               # Utilities
├── validations/         # Zod schemas
└── types/               # TypeScript types

hooks/                  # Custom React hooks
middleware.ts           # Next.js middleware (auth)
```

---

## UI Component Strategy

### shadcn/ui + Magic MCP

Use Magic MCP to generate shadcn/ui components:

```
/magic component Card with header and footer
→ Generates:
  components/ui/card.tsx
  components/ui/button.tsx (if needed)
```

**Benefits:**
- Production-ready (accessible, responsive)
- Copy-paste (no package bloat)
- Full customization via Tailwind

### Component Hierarchy

```
Layouts (app/layout.tsx)
  └── Pages (app/page.tsx, app/dashboard/page.tsx)
       └── Features (components/features/generator/)
            └── UI Components (components/ui/)
```

**Rule:** Feature components compose UI components. UI components are atomic.

---

## Database Patterns

### Supabase + Drizzle ORM

**Setup:**
```typescript
// lib/db/index.ts
import { drizzle } from 'drizzle-orm/node-postgres';
import { Pool } from 'pg';

const pool = new Pool({ connectionString: process.env.DATABASE_URL });
export const db = drizzle(pool);
```

**Schema:**
```typescript
// lib/db/schema.ts
import { pgTable, serial, text, timestamp } from 'drizzle-orm/pg-core';

export const users = pgTable('users', {
  id: serial('id').primaryKey(),
  email: text('email').notNull().unique(),
  createdAt: timestamp('created_at').defaultNow(),
});
```

**Queries:**
```typescript
// lib/services/userService.ts
import { db } from '@/lib/db';
import { users } from '@/lib/db/schema';

export async function getUser(id: number) {
  return await db.select().from(users).where(eq(users.id, id)).limit(1);
}
```

---

## API Patterns

### RESTful Routes

```
GET    /api/users           List users
GET    /api/users/:id       Get user
POST   /api/users           Create user
PATCH  /api/users/:id       Update user
DELETE /api/users/:id       Delete user
```

**Implementation:**
```typescript
// app/api/users/route.ts
export async function GET(request: Request) {
  const users = await getAllUsers();
  return NextResponse.json(users);
}

export async function POST(request: Request) {
  const data = await request.json();
  const user = await createUser(data);
  return NextResponse.json(user);
}
```

---

## Authentication Flow

### Clerk Integration

**1. Setup:**
```typescript
// app/layout.tsx
import { ClerkProvider } from '@clerk/nextjs';

export default function RootLayout({ children }) {
  return (
    <ClerkProvider>
      <html>
        <body>{children}</body>
      </html>
    </ClerkProvider>
  );
}
```

**2. Middleware:**
```typescript
// middleware.ts
import { authMiddleware } from '@clerk/nextjs';

export default authMiddleware({
  publicRoutes: ['/', '/sign-in', '/sign-up'],
  ignoredRoutes: ['/api/health']
});

export const config = { matcher: ['/((?!.+\\.[\\w]+$|_next).*)'] };
```

**3. Protect pages:**
```typescript
// app/dashboard/page.tsx
import { auth } from '@clerk/nextjs/server';

export default async function Dashboard() {
  const { userId } = await auth();
  if (!userId) redirect('/sign-in');

  return <div>Dashboard</div>;
}
```

---

## State Management Patterns

### Server State (Database)

Use React Server Components (RSC) by default. Fetch data directly:

```typescript
// app/dashboard/page.tsx (Server Component by default)
export default async function Dashboard() {
  const user = await getUser(); // Direct DB call
  return <DashboardUI user={user} />;
}
```

### Client State (UI)

Use `useState` or Zustand for UI state:

```typescript
'use client';
import { useState } from 'react';

export function Counter() {
  const [count, setCount] = useState(0);
  return <button onClick={() => setCount(c => c + 1)}>{count}</button>;
}
```

---

## Form Handling

### React Hook Form + Zod

**Schema:**
```typescript
// lib/validations/user.ts
import { z } from 'zod';

export const userSchema = z.object({
  email: z.string().email(),
  name: z.string().min(2),
});
```

**Form:**
```typescript
'use client';
import { useForm } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';

export function UserForm() {
  const { register, handleSubmit } = useForm({
    resolver: zodResolver(userSchema),
  });

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <input {...register('email')} />
    </form>
  );
}
```

---

## Error Handling

### API Errors

```typescript
// app/api/users/route.ts
export async function GET() {
  try {
    const users = await db.query.users.findMany();
    return NextResponse.json(users);
  } catch (error) {
    console.error('Failed to fetch users:', error);
    return NextResponse.json(
      { error: 'Failed to fetch users' },
      { status: 500 }
    );
  }
}
```

### Client Error States

```typescript
'use client';
import { useQuery } from '@tanstack/react-query';

export function UserList() {
  const { data, error, isLoading } = useQuery({
    queryKey: ['users'],
    queryFn: fetchUsers,
  });

  if (isLoading) return <Loading />;
  if (error) return <ErrorMessage error={error} />;
  return <UserListUI users={data} />;
}
```

---

## Testing Strategy

### Unit Tests

Test utilities, services, validations:

```typescript
// tests/lib/db.test.ts
import { getUser } from '@/lib/services/userService';

describe('getUser', () => {
  it('returns user by id', async () => {
    const user = await getUser(1);
    expect(user.id).toBe(1);
  });
});
```

### Integration Tests

Test API routes:

```typescript
// tests/app/api/users.test.ts
import { GET } from '@/app/api/users/route';

describe('GET /api/users', () => {
  it('returns 200 with user list', async () => {
    const request = new Request('http://localhost/api/users');
    const response = await GET(request);
    expect(response.status).toBe(200);
  });
});
```

### E2E Tests

Use Playwright (with MCP):

```typescript
// tests/e2e/dashboard.spec.ts
import { test, expect } from '@playwright/test';

test('dashboard loads', async ({ page }) => {
  await page.goto('/dashboard');
  await expect(page.locator('h1')).toHaveText('Dashboard');
});
```

---

## Deployment

### Vercel (recommended)

```bash
# Link project
vercel link

# Deploy
vercel --prod
```

**Environment variables in Vercel dashboard:**
- `DATABASE_URL` - Supabase connection
- `NEXT_PUBLIC_SUPABASE_URL` - Supabase URL
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` - Public key
- `CLERK_SECRET_KEY` - Clerk API key
- `NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY` - Clerk publishable key

### Other hosts

- **Railway** - Database + backend
- **Netlify** - Frontend only
- **DigitalOcean** - Full VPS

---

## Performance

### Image Optimization

Use Next.js Image component:

```typescript
import Image from 'next/image';

<Image src="/photo.jpg" alt="Photo" width={500} height={300} />
```

### Database Queries

- Index frequently queried columns
- Use Supabase connection pooling
- Implement caching with Redis (if needed)

### Code Splitting

Next.js auto-splits. Manually split heavy components:

```typescript
const HeavyComponent = dynamic(() => import('@/components/Heavy'));
```

---

## Security

### Environment Variables

- `.env.local` for development (gitignored)
- Vercel dashboard for production
- Never commit `.env`

### Row-Level Security (RLS)

Enable RLS in Supabase:
```sql
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own data" ON users
  FOR SELECT USING (auth.uid() = id);
```

### API Route Protection

```typescript
// app/api/secret/route.ts
import { auth } from '@clerk/nextjs/server';

export async function GET() {
  const { userId } = await auth();
  if (!userId) return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  // ...
}
```

---

## Monitoring

### Logging

```typescript
// lib/logging.ts
export function log(level: 'info'|'error', message: string, meta?: any) {
  console[level](JSON.stringify({ message, ...meta, timestamp: new Date() }));
}
```

### Error Tracking

Use Sentry or similar:
```typescript
import * as Sentry from '@sentry/nextjs';

Sentry.init({ dsn: process.env.SENTRY_DSN });
```

---

## Vibecoding + Full-Stack

### Graph Queries for Full-Stack

```bash
# Find all API routes
graphify query "where are API endpoints?" --budget 200

# Find database models
graphify query "where is the database schema?" --budget 200

# Find UI components
graphify query "where are React components?" --budget 200
```

### Magic MCP + Graphify

```
1. graphify update .  # Understand existing codebase
2. /magic component Card  # Generate component
3. Graph updates automatically
4. Agent places component in correct location
5. Logs to MEMORY.md
```

---

## Common Tasks

### Add a new page

1. Create `app/dashboard/stats/page.tsx`
2. Use Magic: `/magic page Stats with charts and tables`
3. Connect to API route
4. Add to navigation
5. Update tests

### Add a new API endpoint

1. Create `app/api/users/route.ts`
2. Implement GET/POST/PATCH/DELETE
3. Add Zod validation
4. Write tests in `tests/app/api/users.test.ts`
5. Update API documentation

### Add a database table

1. Update `lib/db/schema.ts`
2. Run Drizzle migration: `drizzle-kit push`
3. Generate types: `drizzle-kit generate`
4. Create service in `lib/services/`
5. Add API route
6. Create UI with Magic MCP

---

## Troubleshooting

### "Module not found" after MCP generation

MCP may use different import style. Adjust to project conventions:

```typescript
// MCP generated: import { Button } from "@/components/ui/button"
// Your project: import { Button } from "@/components/ui/button"  (same)
```

### Supabase connection fails

Check env vars:
```bash
echo $SUPABASE_URL
echo $SUPABASE_ANON_KEY
```

### Build fails on Vercel

Ensure all dependencies in `package.json` (not devDependencies if needed at runtime).

---

## Best Practices

1. **Server Components by default** - Only use 'use client' when needed
2. **Colocate logic** - Keep API routes close to components that use them
3. **Type everything** - TypeScript strict mode
4. **Validate all input** - Zod schemas for API routes
5. **Use MCPs** - For UI generation, DB queries, testing
6. **Keep graph current** - `graphify update .` after structural changes
7. **Log decisions** - MEMORY.md for every significant change
8. **Write tests** - ≥80% coverage for new code

---

**Next:** Read `docs/MCP.md` for detailed MCP usage, `STYLEGUIDE.md` for conventions.
EOF