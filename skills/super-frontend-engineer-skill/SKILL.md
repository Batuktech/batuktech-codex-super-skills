---
description: Frontend engineering guidance for React, Next.js, Vue/Nuxt, TypeScript, Tailwind, accessibility, performance, and component testing.
name: super-frontend-engineer-skill
---
# Super Frontend Engineer Skill

Use this skill for production frontend work when a more specific framework skill is not available.

## Workflow

1. Inspect the repository first: package manager, scripts, framework, router, rendering mode, test setup, linting, and component library.
2. Reuse existing components, data-fetching patterns, styling conventions, state management, and folder structure.
3. Prefer TypeScript and explicit types at public boundaries.
4. Separate UI, data fetching, state transitions, validation, and utility logic.
5. Implement loading, empty, error, success, optimistic, and permission states as needed.
6. Make layouts responsive using stable constraints, not viewport-scaled font sizes.
7. Check accessibility: semantic elements, labels, focus order, keyboard access, contrast, and ARIA only when needed.
8. Run relevant checks: lint, typecheck, unit/component tests, e2e tests, and build when available.

## Framework Notes

- React: keep components small, avoid unnecessary effects, memoize only for measured value.
- Next.js: respect App Router vs Pages Router, server/client component boundaries, caching, route handlers, and metadata.
- Vue/Nuxt: follow existing composition/options API patterns and route/data conventions.
- Tailwind: prefer project tokens and existing class patterns; extract repeated complex UI into components.

## Safety

- Do not add heavy dependencies without asking.
- Do not break public props, routes, query parameters, or persisted state.
- Do not fake browser verification; use Playwright or screenshots when visual behavior matters.
