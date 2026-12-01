# apps/web — CLAUDE.md

**Project mode: `web-only`**
<!-- Change to `web+native` if this web app will get a React Native twin. -->

- `web-only`: Server Components by default; add `"use client"` only to interactive components (forms, menus, tabs, sliders).
- `web+native`: every `@app/ui-web` component is `"use client"`, gets data only through props or `@app/core` hooks, and uses no server-only APIs.

## Design source

Pages here are built from approved Claude Design canvases with the `design-system-first` skill (plugin `design-system-first@8848-web-design-kit`). Start code only after the designer has said the design is final. Read the design from the canvas link, or from a snapshot in `design/<site>/project/` at the monorepo root.

## Environment

Copy `.env.example` to `.env` and fill in the values. Only `src/config/env.ts` reads `process.env`.
