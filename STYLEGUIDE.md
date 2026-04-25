# Style Guide

Code and documentation standards for Vibecoding.

---

## Code Style

### Python

- Indentation: 4 spaces
- Line length: 100 chars max
- Quotes: Double quotes (`"`)
- Trailing commas: Yes in multiline

### Type Hints

Required on all functions:

```python
def process(data: list[str]) -> dict[str, Any]:
    return {}
```

### Docstrings

Google-style:

```python
def fetch(url: str) -> Response:
    """Fetch URL and return response.

    Args:
        url: The URL to fetch

    Returns:
        HTTP response object

    Raises:
        ConnectionError: If network fails
    """
```

---

## Frontend Conventions

### TypeScript / React

**TypeScript:**
```typescript
function processData(input: string[]): Promise<Result> {
  return Promise.resolve({ success: true });
}

interface User {
  id: number;
  email: string;
  name: string;
}
```

**React Components:**
```typescript
// Server Component (default - no 'use client')
export default async function Dashboard({ userId }: { userId: string }) {
  const data = await fetchData(userId);
  return <DashboardUI data={data} />;
}

// Client Component (only when needed)
'use client';
export function Counter() {
  const [count, setCount] = useState(0);
  return <button onClick={() => setCount(c => c + 1)}>{count}</button>;
}
```

**Component Naming:**
- Files: PascalCase for components (`Button.tsx`), kebab-case for utilities (`utils.ts`)
- Components: PascalCase (`<UserCard />`)
- Variables/Methods: camelCase (`handleSubmit`, `userName`)
- Constants: UPPER_SNAKE_CASE (`MAX_RETRIES`)

---

## Tailwind CSS

**Class ordering:**
1. Layout (flex, grid, block)
2. Spacing (p, m, w, h)
3. Typography (text, font)
4. Colors (bg, text, border)
5. Effects (shadow, rounded)
6. States (hover:, focus:)

Example:
```typescript
className="flex items-center justify-between p-4 text-sm font-medium bg-white border rounded-lg shadow-sm hover:shadow-md"
```

**Responsive:** Mobile-first
```typescript
className="w-full sm:w-auto md:w-1/2 lg:w-1/4"
```

**Common patterns:**
```typescript
// Center content
className="flex items-center justify-center min-h-screen"

// Card
className="rounded-lg border bg-card text-card-foreground shadow-sm"

// Container
className="container mx-auto px-4 py-8"
```

---

## shadcn/ui Components

**Usage:**
```typescript
import { Button } from '@/components/ui/button';
import { Card, CardHeader, CardTitle, CardContent } from '@/components/ui/card';

<Button variant="default">Click me</Button>
<Card>
  <CardHeader><CardTitle>Title</CardTitle></CardHeader>
  <CardContent>Content</CardContent>
</Card>
```

**Variants:** default, secondary, outline, ghost, destructive, link, destructive, ghost

**Sizes:** default, sm, lg, icon

---

## Markdown Style

- ATX headings (`#`, `##`, `###`)
- Horizontal rules (`---`) between major sections
- Dash lists (`- item`)
- Fenced code blocks with language specified
- No trailing whitespace

Example:
```markdown
# Title

## Section

```python
code here
```
```

---

## Knowledge Graph References

When referencing files or concepts:
- Cite graph statistics from `ARCHITECTURE.md`
- Mention god nodes by name (e.g., `src/api/main.py`)
- Link to `docs/API.md` for graph queries

Example:
"See `src/api/auth.py` (god node, 38 edges) for JWT handling."

---

## Documentation Rules

- One purpose per file
- No placeholders (`TODO`, `FIXME`)
- Horizontal rule between major sections
- Cross-reference related docs
- Keep AGENTS.md ≤ 120 lines

---

## Commit Messages

Conventional Commits format:

```
type(scope): description

feat(auth): add JWT token refresh
fix(parser): handle empty input
docs: update installation guide
```

Types: feat, fix, docs, style, refactor, test, chore

---

## Review Checklist

- [ ] 4-space indentation (Python) / 2-space (TypeScript configs)
- [ ] Line length ≤ 100
- [ ] Type hints present (Python) / TypeScript types (TS)
- [ ] Docstrings for public APIs
- [ ] Markdown uses --- separators
- [ ] Links valid
- [ ] Graph stats current (if applicable)
- [ ] No client components by default in Next.js
- [ ] shadcn/ui components used appropriately

---

## Graph Naming (for graphify)

Files should have:
- Descriptive names (avoid `temp.py`, `utils.js`)
- Consistent casing (snake_case for Python, kebab-case for CSS)
- Clear purpose (e.g., `authMiddleware.ts` not `mw.ts`)

This improves graph readability.

---

## See Also

- `WORKFLOWS.md` - Common patterns
- `docs/API.md` - Graph API
- `docs/UI.md` - Frontend UI guidelines
- `docs/FULLSTACK.md` - Full-stack patterns
EOF