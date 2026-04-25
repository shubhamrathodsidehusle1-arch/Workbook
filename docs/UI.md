# UI Development

Guidelines for building great user interfaces with Vibecoding.

---

## Principles

### 1. Magic MCP-First

For any UI component, ask Magic MCP first:

```
/magic component Card with image and actions
→ Gets production-ready shadcn/ui component
```

**Why:** Magic generates accessible, responsive, well-designed components following best practices.

### 2. Server Components by Default

Next.js App Router: components are Server Components unless they need:
- Event handlers (onClick, onChange)
- State (useState, useEffect)
- Browser APIs

```typescript
// ✅ Server Component (default)
export default async function Dashboard({ userId }) {
  const data = await fetchData(userId);
  return <DashboardUI data={data} />;
}

// ❌ Force client only when needed
'use client';
export function Counter() {
  const [count, setCount] = useState(0);
  return <button onClick={() => setCount(c => c + 1)}>{count}</button>;
}
```

---

## Component Strategy

### Atomic Design

```
 atoms/       (buttons, inputs, labels)
  ↓
 molecules/  (search bar, card header)
  ↓
 organisms/  (nav bar, sidebar, table)
  ↓
 templates/  (page layouts)
  ↓
 pages/      (actual pages)
```

**Implementation:**
```
components/
├── ui/          # atoms - shadcn/ui primitives
│   ├── button.tsx
│   ├── input.tsx
│   ├── card.tsx
│   └── ...
├── features/   # molecules + organisms
│   ├── auth/
│   │   ├── SignInForm.tsx
│   │   └── SignUpForm.tsx
│   ├── dashboard/
│   │   ├── StatsCards.tsx
│   │   ├── RecentActivity.tsx
│   │   └── QuickActions.tsx
│   └── generator/
│       ├── PromptInput.tsx
│       ├── OutputDisplay.tsx
│       └── HistoryList.tsx
└── layouts/    # templates
    ├── DashboardLayout.tsx
    ├── LandingLayout.tsx
    └── AuthLayout.tsx
```

---

## shadcn/ui Components

### Installation

```bash
# Add component
npx shadcn@latest add button

# Add multiple
npx shadcn@latest add card input label select dialog dropdown-menu
```

### Usage

```typescript
import { Button } from '@/components/ui/button';
import { Card, CardHeader, CardTitle, CardContent } from '@/components/ui/card';

export function MyComponent() {
  return (
    <Card>
      <CardHeader>
        <CardTitle>Title</CardTitle>
      </CardHeader>
      <CardContent>
        <Button variant="default">Click me</Button>
      </CardContent>
    </Card>
  );
}
```

### Customization

Edit `components/ui/*.tsx` directly. They're your components now.

Edit `tailwind.config.ts` for theme:
```typescript
theme: {
  extend: {
    colors: {
      border: "hsl(var(--border))",
      primary: "hsl(var(--primary))",
    }
  }
}
```

---

## Tailwind CSS

### Utility Classes

```typescript
// Layout
<div className="container mx-auto px-4 py-8">

// Flexbox
<div className="flex justify-between items-center gap-4">

// Grid
<div className="grid grid-cols-1 md:grid-cols-3 gap-6">

// Typography
<h1 className="text-4xl font-bold tracking-tight">
<p className="text-muted-foreground text-sm">

// Responsive
<div className="hidden md:block lg:hidden">
<button className="w-full sm:w-auto">
```

### Common Patterns

**Centered content:**
```typescript
className="flex items-center justify-center min-h-screen"
```

**Card:**
```typescript
className="rounded-lg border bg-card text-card-foreground shadow-sm"
```

**Button variants:**
```typescript
<Button variant="default">Primary</Button>
<Button variant="secondary">Secondary</Button>
<Button variant="outline">Outline</Button>
<Button variant="ghost">Ghost</Button>
<Button variant="destructive">Destructive</Button>
```

**Input:**
```typescript
<input className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background" />
```

---

## Magic MCP for UI

### Generating Components

```
/magic component Button variant="ghost" size="icon"
→ Generates components/ui/button.tsx with icon variant

/magic component DataTable with columns: id, name, email, actions
→ Generates table with sorting, pagination

/magic page Dashboard with stats cards and recent activity table
→ Generates complete dashboard page
```

### Design System

Magic respects your Tailwind config. Define theme in `tailwind.config.ts`:

```typescript
module.exports = {
  theme: {
    extend: {
      colors: {
        border: "hsl(var(--border))",
        background: "hsl(var(--background))",
        foreground: "hsl(var(--foreground))",
      }
    }
  }
}
```

Then Magic generates components using those variables.

---

## Layout Patterns

### Dashboard Layout

```typescript
// app/dashboard/layout.tsx
export default function DashboardLayout({ children }) {
  return (
    <div className="flex h-screen">
      <aside className="w-64 border-r">
        <Sidebar />
      </aside>
      <main className="flex-1 overflow-auto">
        <Header />
        {children}
      </main>
    </div>
  );
}
```

### Auth Layout

```typescript
export default function AuthLayout({ children }) {
  return (
    <div className="min-h-screen flex items-center justify-center bg-muted/40">
      <div className="w-full max-w-md">
        {children}
      </div>
    </div>
  );
}
```

### Landing Page

```typescript
export default function LandingPage() {
  return (
    <div>
      <Navbar />
      <Hero />
      <Features />
      <Pricing />
      <Footer />
    </div>
  );
}
```

---

## Data Display

### Tables

Use shadcn/ui Table component:

```typescript
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';

<Table>
  <TableHeader>
    <TableRow>
      <TableHead>Name</TableHead>
      <TableHead>Email</TableHead>
    </TableRow>
  </TableHeader>
  <TableBody>
    {users.map(user => (
      <TableRow key={user.id}>
        <TableCell>{user.name}</TableCell>
        <TableCell>{user.email}</TableCell>
      </TableRow>
    ))}
  </TableBody>
</Table>
```

### Forms

Use React Hook Form + shadcn/ui:

```typescript
import { useForm } from 'react-hook-form';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';

export function UserForm() {
  const { register, handleSubmit } = useForm();

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <Input {...register('email')} />
      <Button type="submit">Save</Button>
    </form>
  );
}
```

### Loading States

```typescript
// Skeleton loaders
import { Skeleton } from '@/components/ui/skeleton';

<div className="space-y-2">
  <Skeleton className="h-4 w-3/4" />
  <Skeleton className="h-4 w-1/2" />
</div>
```

---

## Dark Mode

### Theme Provider

```typescript
// components/providers/theme-provider.tsx
'use client';
import { ThemeProvider } from 'next-themes';

export function Providers({ children }) {
  return (
    <ThemeProvider attribute="class" defaultTheme="system">
      {children}
    </ThemeProvider>
  );
}
```

### Theme Toggle

```typescript
import { useTheme } from 'next-themes';
import { Button } from '@/components/ui/button';

export function ThemeToggle() {
  const { theme, setTheme } = useTheme();
  return <Button onClick={() => setTheme(theme === 'dark' ? 'light' : 'dark')}>Toggle</Button>;
}
```

---

## Accessibility

### ARIA Labels

```typescript
<button aria-label="Close dialog">×</button>
<input aria-describedby="email-help" />
```

### Keyboard Navigation

Ensure focus management:
```typescript
<button onKeyDown={(e) => {
  if (e.key === 'Enter') { /* handle */ }
}}>
```

### Color Contrast

Tailwind's `muted-foreground` is WCAG AA compliant. Verify contrast ratios.

---

## Performance

### Image Optimization

```typescript
import Image from 'next/image';

<Image
  src="/photo.jpg"
  alt="Description"
  width={500}
  height={300}
  loading="lazy"
  priority // for above-the-fold
/>
```

### Code Splitting

```typescript
import dynamic from 'next/dynamic';

const HeavyComponent = dynamic(
  () => import('@/components/HeavyComponent'),
  { loading: () => <Skeleton /> }
);
```

### Memoization

```typescript
import { useMemo, useCallback } from 'react';

const expensiveValue = useMemo(() => compute(), [deps]);
const memoizedFn = useCallback(() => { ... }, [deps]);
```

---

## Animations

### Framer Motion (optional)

```typescript
import { motion } from 'framer-motion';

<motion.div
  initial={{ opacity: 0, y: 20 }}
  animate={{ opacity: 1, y: 0 }}
  transition={{ duration: 0.3 }}
>
  Content
</motion.div>
```

### CSS Transitions

```typescript
<div className="transition-all duration-200 ease-in-out hover:scale-105">
```

---

## Testing UI

### Component Tests (Vitest + React Testing Library)

```typescript
// tests/components/Button.test.tsx
import { render, screen, fireEvent } from '@testing-library/react';
import { Button } from '@/components/ui/button';

test('Button click', () => {
  const onClick = jest.fn();
  render(<Button onClick={onClick}>Click</Button>);
  fireEvent.click(screen.getByText('Click'));
  expect(onClick).toHaveBeenCalled();
});
```

### E2E Tests (Playwright)

```typescript
// tests/e2e/dashboard.spec.ts
import { test, expect } from '@playwright/test';

test('dashboard loads with stats', async ({ page }) => {
  await page.goto('/dashboard');
  await expect(page.locator('h1')).toHaveText('Dashboard');
  await expect(page.locator('[data-testid="stat-cards"]')).toHaveCount(4);
});
```

---

## Vibecoding UI Workflow

```
1. Human: "Add user profile page with edit form"
2. Agent: Queries graph - finds existing patterns
3. Agent: Uses Magic MCP - generates ProfileCard component
4. Agent: Generates ProfileForm with validation
5. Agent: Creates app/profile/page.tsx
6. Agent: Logs to MEMORY.md with MCP usage noted
7. Human: Reviews, approves
```

---

## Common Components to Generate with Magic

- **Card** - Container with header, content, footer
- **Button** - Various styles (primary, secondary, ghost, destructive)
- **Input** - Text, email, password with labels
- **Select** - Dropdown with options
- **Table** - With sort, filter, pagination
- **Dialog/Modal** - Popup with form
- **Toast** - Notifications
- **Tabs** - Tabbed interface
- **Avatar** - User avatar with fallback
- **Badge** - Status indicators

All available via `/magic component <name>`.

---

## Resources

- shadcn/ui: https://ui.shadcn.com
- Tailwind CSS: https://tailwindcss.com
- Magic MCP: https://21st.dev
- Next.js: https://nextjs.org/docs/app
- Radix UI: https://www.radix-ui.com

---

**Next:** `docs/FULLSTACK.md` for full-stack patterns, `docs/MCP.md` for MCP details.
EOF