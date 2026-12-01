---
name: design-to-web
description: Workflow for designing any website or web page in Claude Design, built system-first, then turning it into React components in the 8848-web-fe-monorepo (@app/core tokens, @app/ui-web components, apps/web pages). Before any page is drawn, set up the design system (tokens), then atoms, molecules, UI components and sections, and build every page only by composing those sections; the code is built in the same layers and order. Uses one naming convention shared by design and code, so AI can generate the system, the components and the pages from one manifest. Load this any time someone asks to design a website, a landing page, a new page, a component or a section in Claude Design, to add a page to an existing canvas, to refactor a canvas into reusable components, or to build React components from a Claude Design canvas.
---

# Skill: Design to Web (Claude Design → React / Next.js)

Every web page is built from parts that already exist. You never draw a page directly. You build the system bottom-up, and the page is just a list of sections with their content. The React code is built the same way, in the same order, with the same names.

```
Layer          Tokens → Atoms → Molecules → UI Components → Sections → Pages

Design         Kit-Foundations · Atom-Button · Molecule-FormField · UI-LeadForm · Section-HeroSplit · Page-Contact
(Claude Design)
Code           @app/core/tokens · @app/ui-web components/Button · FormField · LeadForm · HeroSplit · apps/web/app/<route>
(monorepo)     (+ shared item types in @app/core/types, page copy in @app/core/dataset)
```

Load these references when the step needs them (not all at once):

| Reference | When |
| --- | --- |
| [`references/naming-convention.md`](references/naming-convention.md) | Always, before naming anything: files, props, tokens, classes |
| [`references/component-inventory.md`](references/component-inventory.md) | Steps 2–5: the standard atoms, molecules, UI components and sections, with their props |
| [`references/build-manifest.md`](references/build-manifest.md) | Step 2: the manifest format that drives AI generation |
| [`references/claude-design-mechanics.md`](references/claude-design-mechanics.md) | Steps 3–7: how components, imports, props and kit boards work on a canvas |
| [`references/monorepo-structure.md`](references/monorepo-structure.md) | Steps 8–9, **read first**: where every layer and file goes in the monorepo, and which folders to leave alone |
| [`references/react-components.md`](references/react-components.md) | Step 8: building the React side in 8848-web-fe-monorepo |
| [`references/launch.md`](references/launch.md) | Step 9: SEO metadata, structured data, sitemap, robots, llms.txt, social images, 404/redirects, UTM, analytics, performance |
| [`references/8848-design-system.md`](references/8848-design-system.md) | Any site built on the 8848 Digital design system: its components, token map and known issues |

**Setup and step-by-step guides for people:** [`setup/1-design-in-claude-design.md`](setup/1-design-in-claude-design.md) and [`setup/2-design-to-react-website.md`](setup/2-design-to-react-website.md).

**For people designing on claude.ai without this skill installed:** [`claude-design/README.md`](claude-design/README.md) is the design-only version, made to paste into the design system's README or a shared Project's instructions, and [`claude-design/starter-prompts.md`](claude-design/starter-prompts.md) has copy-paste requests that name the process.

**Verified in a pilot:** every layer, the forms standard (React Hook Form + Zod), the header with a mobile menu, and the design → code mapping were built on the 8848 Digital system in Claude Design and in the 8848 web monorepo, and checked at desktop, tablet and phone. The rules below record what that pilot proved.

## The rules (above everything else)

1. **Layer rule.** Each layer may only use the layers below it:
   - Atoms use **tokens only**.
   - Molecules use atoms and tokens.
   - UI Components use molecules, atoms and tokens. They are **not full-width** and never set a page background.
   - Sections use UI components, molecules, atoms and tokens, plus layout markup (background, container, grid, stack).
   - Pages use **sections only**: a page is `Section-Header`, a list of sections, then `Section-Footer`. No loose markup on a page.
2. **Tokens only.** No raw hex, `px` font sizes or ad-hoc spacing outside the token files. Token names mirror `@app/core/tokens` paths: in design write `var(--color-text-primary)`, `var(--spacing-6)`, `var(--font-size-lg)`; in code the matching Tailwind class (`text-text-primary`, `p-6`, `text-lg`). A value with no token is a token addition, never a hardcode.
3. **Reuse before you build.** Before creating any component, check the inventory and the canvas's kit boards. If something is 80% there, add a prop or variant. Don't make a copy.
4. **Variants are props, not files.** `Atom-Button` with `intent="primary|secondary|ghost"` is one file. Make a new file only when the *structure* differs (e.g. `Section-HeroSplit` vs `Section-HeroCentered`).
5. **Content comes in through props.** Components hold no page-specific copy. Copy, links and images are passed by the page as attributes, so the same section serves every page.
6. **Names follow the convention exactly.** The name says the layer, the thing and the variant, so AI and humans can find, reuse and generate it. Design and code share names: `Section-FeatureGrid` is `components/FeatureGrid/` in `@app/ui-web`, with the same props.
7. **New part → add it to the system first.** If a page needs something no section covers, build it as a section (and any new UI components, molecules or atoms it needs), add it to the kit board and the inventory, then use it on the page.

## Workflow

### Step 1: Brief
Collect, in one ask (skip what the user already gave):
- Site/product name and the canvas (new, or an existing one).
- Sitemap: every page, grouped (e.g. Product, Solutions, Resources, Company).
- Brand source: an existing Claude Design **Design System** artifact, brand guide or website. For 8848 Digital work this is the 8848 Digital design system.
- Page types: landing, detail, listing, form, legal.
- Code target: the monorepo checkout and its project mode (`web-only` or `web+native`).

### Step 2: Write the build manifest
Write the manifest (format: [`build-manifest.md`](references/build-manifest.md)). It lists every token group, atom, molecule, UI component, section and page by its final name, with the props each needs and the section list (recipe) for each page.
- Start from [`component-inventory.md`](references/component-inventory.md). Pick only what the sitemap needs, then add the new ones.
- Group the pages by **page type** and give each type one recipe. Pages of the same type differ only in content (for example, every feature page shares one recipe).
- **Show the manifest to the user and get a yes before building.** This is the one review gate; after it, build without stopping.

### Step 3: Design system (tokens)
- An existing Design System artifact? Install it on the canvas (`project/ds/<folder>/`, plus the `designSystems` record in `canvas.json`).
- None? Create the tokens first, in the shape of `@app/core/tokens`: colors (brand, palette ramps, text, surface, border, input, semantic), typography (family, size, weight, lineHeight), spacing, radius, shadow, plus the website additions. Use the naming in [`naming-convention.md`](references/naming-convention.md#tokens).
- An installed system whose variable names differ (like 8848 Digital's `--surface-dark`)? Add an alias stylesheet that defines the canonical names from it, and map every one to a token path. Components use only the canonical names.
- Build `Kit-Foundations.dc.html`, a board showing every color swatch, the type scale, the spacing scale and radii, all drawn from tokens.

### Step 4: Atoms
Build each atom the manifest names as `Atom-<Name>.dc.html`. If the design system's bundle already has the component (e.g. `Ds8848DigitalDesignSystem_….Button`), the atom **wraps the real one** instead of redrawing it. Then build `Kit-Atoms.dc.html`, which imports every atom in every variant and state.

### Step 5: Molecules, UI Components, then Sections
- `Molecule-<Name>.dc.html` → `Kit-Molecules.dc.html`.
- `UI-<Name>.dc.html` → `Kit-UI.dc.html`. A UI component is a self-contained block, often interactive, that sits *inside* a section and is reused by more than one section: a form, accordion, tabs, carousel, nav menu, comparison table, calculator. Its root is fluid (`width: 100%`), with no background band or container of its own.
- `Section-<Name>.dc.html` → `Kit-Sections.dc.html`. Header and Footer are sections (`Section-Header`, `Section-Footer`).

**Where does it go?** Molecule: a few atoms doing one small job, not useful alone (FormField, FeatureCard, FaqItem). UI Component: would still make sense dropped into a different section (LeadForm, Accordion, Carousel). Section: a full-width band with a `tone`, a container and usually a heading (HeroSplit, Faq, Testimonials).
- Every section takes `tone` (light | subtle | inverse) and is full-width and fluid: `max-width: var(--layout-container)` inside, stacking at phone width.

### Step 6: Pages
Each page is `Page-<Name>.dc.html` (the home page is `Main.dc.html`, the canvas's entry). It contains only `<dc-import>`s of sections, in the order its recipe gives, with the page's content passed as props. Build pages one at a time, in sitemap order.

### Step 7: Canvas layout
One canvas page per layer, then one per sitemap group:
`Foundations` · `Atoms` · `Molecules` · `UI Components` · `Sections` · then `Pages – <Group>` for each group. Kit boards come first on their layer page. Details: [`claude-design-mechanics.md`](references/claude-design-mechanics.md#canvas-layout).

### Step 8: React components (8848-web-fe-monorepo)
**Only after the user says the design is final.** Show the canvas, wait for the approval, then start the code. First read [`monorepo-structure.md`](references/monorepo-structure.md) and check the real folders, so every file lands in the right place. Read the design from the canvas link (its `.dc.html` boards, `canvas.json` and token files), or from a snapshot in `design/<site>/project/` when the link can't be read (found by itself when no link is given; the root `design/` folder and its README are created by the plugin when missing): see [Reading the design](references/react-components.md#reading-the-design). Then build the code in the same layers and order, following [`react-components.md`](references/react-components.md):
1. Tokens → `packages/core/src/tokens/index.ts` (via the dev kit's `design-system-setup` skill).
2. Shared item types → `packages/core/src/types/`.
3. Atoms, molecules, UI components, sections → `packages/ui-web/src/components/<Name>/`, one at a time from their Kit boards (via the dev kit's `web-component` skill), stamped `// design: <artboard link>`.
4. Page copy → `packages/core/src/dataset/<page>.ts`; pages → `apps/web/app/<route>/page.tsx`, rendering sections only.

Each component is written once and reused by every page. Mapping table: [`naming-convention.md`](references/naming-convention.md#design--code-mapping).

### Step 9: Launch
Before a page goes live, follow [`launch.md`](references/launch.md). Everything reads from one page registry in `@app/core` (`pages.ts`, one `meta` per page: title, description, OG image, breadcrumb), so each new page appears in its metadata, the sitemap and `llms.txt` automatically:
- metadata and canonical per page; `Organization`/`WebSite` JSON-LD site-wide, breadcrumbs and FAQ where they apply;
- `sitemap.ts`, `robots.ts` and `/llms.txt` from the registry; social images and icons;
- `not-found` / `error` pages from existing sections, and permanent redirects for old URLs;
- UTM and a honeypot on every lead form; analytics only after consent;
- Lighthouse and an accessibility scan on each page type.

## Changing an existing design

| The ask | Design | Code | Reaches |
| --- | --- | --- | --- |
| A brand color, font, spacing | Token file in `ds/<folder>/tokens/` | `@app/core/tokens` | Every page |
| How all buttons/cards look | The `Atom-*` / `Molecule-*` file | `components/<Name>/` | Every page using it |
| How a form, accordion or slider works or looks | The `UI-*` file | `components/<Name>/` | Every section using it |
| Header nav, footer links | `Section-Header` / `Section-Footer` | `components/Header`, `Footer` | Every page |
| One section's look everywhere | The `Section-*` file | `components/<Name>/` | Every page using it |
| One section on one page only | New prop/variant, set on that page's `<dc-import>` | New `cva` variant, set on that page | That page |
| A page's copy | Attributes on that page's `<dc-import>`s | `@app/core/dataset/<page>.ts` | That page |

Never fork a component to change one page. Add a prop with a default that keeps today's look. Change the design first, then the code, so they never drift.

## Done when
- [ ] Every page file contains only `<dc-import>`s of `Section-*` (plus the head lines).
- [ ] No raw hex or `px` type/spacing outside the token files.
- [ ] Every component name follows the convention and is on its kit board.
- [ ] The inventory/manifest lists every component with its props.
- [ ] Every page works at phone width (sections stack, nav collapses).
- [ ] Code: every manifest component exists in `@app/ui-web` under the same name and props, and passes the checks in [`react-components.md`](references/react-components.md#done-when).
- [ ] Launch: every page passes the checklist in [`launch.md`](references/launch.md#done-when).
