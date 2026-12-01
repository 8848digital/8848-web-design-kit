# Monorepo structure

**Read this before writing any code** (Steps 8 and 9). It shows where every layer and file belongs in the 8848 web monorepo, and which folders this skill must leave alone. Check the real tree first (`ls` the folders below): if the project differs, follow the project and mention the difference.

```
<monorepo>/
├── design/                         exported Claude Design canvases (one folder per site)
│
├── apps/
│   ├── web/                        Next.js app (the shell)
│   │   ├── app/                    pages, layout, providers, sitemap, robots, llms.txt
│   │   ├── src/
│   │   │   ├── config/             env reader (only place that reads .env)
│   │   │   ├── seo/                metadata, JSON-LD, redirects
│   │   │   ├── offline/            web SQLite driver (offline engine wiring)
│   │   │   └── stores/             web stores (auth)
│   │   └── public/                 logos, icons, share images
│   │
│   └── native/                     React Native app
│       └── src/
│           ├── screens/            native screens (twin of web pages)
│           ├── navigation/         native navigation
│           ├── offline/            native SQLite driver
│           ├── stores/             native stores (auth)
│           └── types/
│
└── packages/
    ├── core/src/                   shared logic for web + native (no UI)
    │   ├── tokens/                 Foundations (colors, type, spacing…) + native tokens
    │   ├── types/                  shared data shapes
    │   ├── api/                    endpoint registry (Frappe)
    │   ├── features/<slice>/       one folder per feature:
    │   │                           hooks → repo → data/local (SQL) + data/remote (HTTP)
    │   ├── hooks/                  public hook barrel (re-exports each feature's hooks)
    │   ├── state/                  Zustand global state slices
    │   ├── utils/                  pure helpers
    │   ├── dataset/                page copy + page registry
    │   └── invalidationKeys.ts     which cached reads a write refreshes
    │
    ├── ui-web/src/                 web components (React + Tailwind)
    │   ├── components/             atoms, molecules, UI components, sections
    │   └── lib/                    shared helpers
    │
    └── ui-native/src/              native components (React Native + StyleSheet)
        └── components/             native twins of the ui-web components
```

## Where each layer goes

| Layer | Folder |
| --- | --- |
| Foundations | `packages/core/src/tokens/` (plus Tailwind keys in `apps/web/tailwind.config.ts`) |
| Shared item types | `packages/core/src/types/` |
| Atoms → Molecules → UI Components → Sections | `packages/ui-web/src/components/<Name>/` (`<Name>.tsx`, `<Name>.types.ts`, `index.ts`), exported from `packages/ui-web/src/index.ts` grouped by layer |
| Form logic (schema, submit hook) | `packages/core/src/features/<slice>/`, its endpoint in `packages/core/src/api/`, its hook re-exported from `packages/core/src/hooks/` |
| Page copy and page registry | `packages/core/src/dataset/` |
| Pages | `apps/web/app/<route>/page.tsx` |
| Launch files | `apps/web/app/` (sitemap, robots, llms.txt, icons, not-found), `apps/web/src/seo/`, `apps/web/src/config/`, `apps/web/.env.example` |
| Exported designs | `design/<site>/project/` |

## What this skill may touch

| Folder | Rule |
| --- | --- |
| `design/`, `core/tokens`, `core/types`, `core/dataset`, `ui-web/components`, `ui-web/lib`, `apps/web/app`, `apps/web/src/config`, `apps/web/src/seo`, `apps/web/public` | Create and edit |
| `core/features`, `core/api`, `core/hooks` | Only for forms and other data the design needs (follow the feature-slice pattern) |
| `core/state`, `core/utils`, `core/invalidationKeys.ts` | Only when a feature needs them |
| `apps/web/src/offline`, `apps/web/src/stores` | Don't touch (app wiring) |
| `apps/native/`, `packages/ui-native/` | Don't touch. Native twins come later through the dev kit's `web-to-native` skill |

Rules that follow from this layout:
- `packages/core` is platform-agnostic: no JSX, no `react-dom`, no Tailwind, no `process.env`.
- `packages/ui-web` never fetches data server-side; data arrives through props or `@app/core` hooks.
- Pages import components from `@app/ui-web` and content from `@app/core/dataset`, never relative paths across packages.
- The design system reaches native automatically through `core/tokens`; never copy token values into an app.
