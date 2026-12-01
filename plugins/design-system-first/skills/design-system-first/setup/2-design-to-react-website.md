# 2. Turning the approved design into the React website (Claude Code, monorepo)

For developers. Starts only after the designer has said **"The design is final."** The result is the same layers, with the same names, in 8848-web-fe-monorepo: `@app/core` (tokens, types, form logic, page content), `@app/ui-web` (components) and `apps/web` (pages).

## One-time setup (developer or tech lead)

1. **Skills repo:** this skill ships in the `8848digital/8848-web-design-kit` plugin marketplace.
2. **Enable it in the monorepo:** add to the monorepo's `.claude/settings.json`, so everyone who opens it gets the skill:
   ```json
   {
     "extraKnownMarketplaces": { "8848-web-design-kit": { "source": { "source": "github", "repo": "8848digital/8848-web-design-kit" } } },
     "enabledPlugins": { "design-system-first@8848-web-design-kit": true }
   }
   ```
3. **Project mode:** create `apps/web/CLAUDE.md` declaring the mode at the top (`web-only` for the marketing site, `web+native` if a native twin is planned).
4. **Monorepo setup:** commit these once, on their own (details in [`../references/react-components.md`](../references/react-components.md#one-time-monorepo-setup-found-in-the-pilot)):
   - `"@app/core": "workspace:*"` in `packages/ui-web/package.json`;
   - one `@types/react` version, forced in `pnpm-workspace.yaml` overrides;
   - the brand font through `next/font` in `apps/web/app/layout.tsx`;
   - Tailwind utilities from the layout tokens (container, gutter, section, card/split/field grids, text measures) and the `aria-invalid:` variant;
   - a `./dataset` export in `packages/core/package.json`;
   - form packages, installed by you:
     ```bash
     pnpm --filter @app/core add zod
     ```
     ```bash
     pnpm --filter @app/ui-web add react-hook-form @hookform/resolvers zod
     ```
5. **Design snapshots folder:** the plugin creates `design/README.md` at the monorepo root the first time a Claude Code session opens there (only in projects with `apps/web` and `packages/ui-web`). Commit it once; exported canvases go in `design/<site>/project/`.
6. **Environment:** Claude creates or extends `apps/web/.env.example` (site URL, environment, analytics, captcha, plus the existing API base URL), each with a comment. Copy it to `apps/web/.env` and fill in the real values yourself; set the same variables on the hosting provider. Staging and preview deployments use `NEXT_PUBLIC_SITE_ENV=staging` so search engines skip them.
7. **Tokens:** fill `packages/core/src/tokens/index.ts` with the brand values (through the dev kit's `design-system-setup` skill), keeping the template's shape.
8. **Test once:** in a fresh Claude Code session, ask it to build one page from a canvas link using only the skill, and check names, layers and checks come out right.

## For each approved design (developer)

1. Create a branch, e.g. `feat/<site-or-page>`.
2. In Claude Code inside the monorepo, send the **"Build the code"** starter prompt with the canvas link. Claude reads the boards straight from the link: your Claude Code must be signed in to claude.ai and the designer must have shared the canvas with you. If it can't read it, use a snapshot in the monorepo instead:
   - put the canvas files in `design/<site>/project/…` (same paths as on the canvas; best is to have someone with access ask Claude Code to save them from the link);
   - commit the folder as the design the code is built from;
   - then send the prompt without a link: Claude finds `design/*/project/canvas.json` by itself, or asks which site if there are several.
3. Claude lists any **packages to install**: run those commands yourself.
4. Claude builds in the canvas's order, with the same names:
   1. **Tokens** → `@app/core/tokens` (any new ones from the design)
   2. **Shared item types** → `@app/core/types`
   3. **Atoms → Molecules → UI Components → Sections** → `@app/ui-web/components/<Name>/` (via the dev kit's `web-component` skill), each stamped `// design: <artboard link>`
   4. **Form logic** (Zod schema + submit hook) → an `@app/core` feature slice
   5. **Page copy** → `@app/core/dataset/<page>.ts`, **pages** → `apps/web/app/<route>/page.tsx` (sections only)
5. Claude runs the checks: `tsc --noEmit` for core, ui-web and web; ESLint per package; Prettier.
6. **Check in the browser** at desktop, tablet and phone against the artboards (`design-qa` reads only Figma, so this is by eye), and try the interactive parts: submit forms empty and filled, open and close menus.
7. **Design changes later:** change the design first and get it approved, then ask Claude to update the matching components. Never fix the look in code only.
8. **Launch checks** (before the page goes live), following [`../references/launch.md`](../references/launch.md): the page's `meta` in the registry (title, description, OG image, breadcrumb), metadata and JSON-LD, sitemap / robots / `llms.txt`, redirects for any old URL, UTM and honeypot on its forms, analytics after consent, and a Lighthouse + accessibility pass.
9. Commit, open a PR (the dev kit's `ship` command runs the full checks), review and merge.

## Done when

- [ ] Every component on the canvas exists in `@app/ui-web` under the same name (minus the prefix) and props.
- [ ] Pages render only sections, with copy from their dataset.
- [ ] Type-check, ESLint and Prettier are clean.
- [ ] Desktop, tablet and phone match the artboards; forms and menus work.
- [ ] The launch checklist passes: metadata, JSON-LD, sitemap, robots, `llms.txt`, redirects, UTM, consent, Lighthouse 90+.

Previous: [1. Designing the website in Claude Design](1-design-in-claude-design.md).
