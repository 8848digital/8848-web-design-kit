# Naming convention

One grammar for every name, in the design (Claude Design) **and** in the code (8848-web-fe-monorepo), so you can tell from a name what a thing is and where it lives, and AI can generate both sides from one manifest without guessing.

## Files

### Design side: Claude Design artboards

```
<Layer>-<Name>[<Variant>].dc.html
```

| Layer prefix | What | Example |
| --- | --- | --- |
| `Kit-` | Showcase board for a layer (style guide) | `Kit-Foundations`, `Kit-Atoms`, `Kit-Molecules`, `Kit-UI`, `Kit-Sections` |
| `Atom-` | Smallest UI piece, no other components inside | `Atom-Button`, `Atom-Eyebrow`, `Atom-TextInput` |
| `Molecule-` | A few atoms working together | `Molecule-FeatureCard`, `Molecule-FormField`, `Molecule-StatItem` |
| `UI-` | A self-contained block inside a section, often interactive, not full-width | `UI-LeadForm`, `UI-Accordion`, `UI-TestimonialSlider` |
| `Section-` | A full-width band of a page | `Section-Header`, `Section-HeroSplit`, `Section-FeatureGrid` |
| `Page-` | A real page | `Page-Pricing`, `Page-Feature-Reporting`, `Page-Industry-Retail` |
| `Main` | The home page (the canvas's entry board; it keeps this name) | `Main.dc.html` |

### Code side: `@app/ui-web` component folders

```
packages/ui-web/src/components/<Name>/
  <Name>.tsx         component (named export, cva variants)
  <Name>.types.ts    props interface
  index.ts           re-exports
```

**`<Name>` = the design name without its layer prefix.** `Atom-Button` → `Button`, `Molecule-FeatureCard` → `FeatureCard`, `UI-LeadForm` → `LeadForm`, `Section-HeroSplit` → `HeroSplit`. The layer is tracked in the manifest and in the barrel's comment groups (see [react-components.md](react-components.md)), not in the folder name. This keeps the folders compatible with the dev kit's `web-component` skill and `design-qa` agent, which expect `components/<Name>/`.

### Rules for `<Name>`
- **PascalCase**, a noun for what it *is*, not where it's used: `FeatureCard`, not `HomeCard`.
- A variant goes in the name **only when the structure differs**: `HeroSplit` (text left, media right) vs `HeroCentered`. Looks that differ only by color, size or tone are props.
- **Unique across all layers**, because the layer prefix is dropped in code. If two would collide, rename the newer one. A UI component is named for the **block** (`UI-ComparisonTable`, `UI-PricingPlans`, `UI-LeadForm`) and the section for the **band** that holds it (`Section-Comparison`, `Section-Pricing`, `Section-Contact`).
- Use the dev kit's native-friendly names for controls: `TextInput` (not `Input`), `Select`, `Checkbox`.
- Page names follow the sitemap path, joined by `-`: `/solutions/industries/retail` → `Page-Industry-Retail` → route `apps/web/app/solutions/industries/retail/page.tsx`. A family of pages shares a prefix (`Page-Feature-*`).
- Design file names use letters, digits and `-` only. The import name is the file name without `.dc.html`: `<dc-import name="Section-HeroSplit">`.

### Standard names (use these words)
- **UI components:** `LeadForm` · `Accordion` · `Tabs` · `TestimonialSlider` · `NavMenu` · `ComparisonTable` · `PricingPlans` · `ResourceFilter`
- **Sections:** `Header` · `Footer` · `HeroSplit` · `HeroCentered` · `HeroImage` · `LogoStrip` · `FeatureGrid` · `FeatureAlternating` · `Stats` · `Steps` · `Testimonials` · `CtaBand` · `Faq` · `Pricing` · `Comparison` · `Contact` · `ResourceGrid` · `RichText` · `MediaSplit` · `Breadcrumb`

Use these exact words when one fits. Make a new name only when none fits, and add it to the inventory.

## Props

Props are named **once** and used identically in the design (`data-props`, `this.props.x`, kebab-case attributes on `<dc-import>`) and in code (`<Name>.types.ts`). They follow the dev kit's **migration-ready** naming, so the same interface can later serve a `ui-native` twin.

| Prop | Values | Meaning |
| --- | --- | --- |
| `intent` | `primary` · `secondary` · `ghost` · `link` (actions); component-specific otherwise | Visual style (a cva variant) |
| `size` | `sm` · `md` · `lg` | Scale (a cva variant) |
| `tone` | `light` · `subtle` · `inverse` · `accent` | Background the section/card sits on (a cva variant) |
| `align` | `start` · `center` | Text alignment (a cva variant) |
| `columns` | `2` · `3` · `4` | Grid columns at desktop |
| `eyebrow`, `title`, `lead`, `body` | string | Heading stack, always these four names |
| `label` | string | Text of a button/link/field (never `children` for plain text) |
| `fieldName` | string | A form control's `name`/`id` (never a prop called `name`, which selects the component on the canvas) |
| `hasError`, `error` | boolean, string | Control shows the error state; field shows the message |
| `href` | string | Link target |
| `onPress` | `() => void` | Action handler (never `onClick`) |
| `onChangeText` | `(text: string) => void` | Input change (never `onChange`) |
| `cta`, `secondaryCta` | `{ label, href }` | Section actions |
| `image` | `{ src, alt }` | Media |
| `icon` | lucide icon name (`'ChartBar'`) | Icon, from `lucide-react` in code |
| `items` | array of a shared item type | Repeated content (cards, stats, steps, FAQs) |
| `active` | key | Current nav item / tab |
| `disabled`, `loading` | boolean | States every interactive component handles |
| `show<Part>` | boolean | Toggle an optional part (`showCta`, `showImage`) |
| `className` | string, optional | Web-only escape hatch (code only, never in design) |

- In design, booleans and objects are passed through a hole: `show-cta="{{ false }}"`, `cta="{{ heroCta }}"`.
- Every array uses a **shared item type** from `@app/core/types`, named after the molecule that renders it: `FeatureGrid.items: FeatureItem[]`, rendered by `FeatureCard`, whose props are `FeatureItem` plus its variants.

## Tokens

The single source of truth is **`packages/core/src/tokens/index.ts`** in the monorepo. Tailwind consumes it (`apps/web/tailwind.config.ts`) and native derives from it (`rn-styles.ts`). The design side uses **the same names as CSS variables**, so every value maps 1:1.

**Rule: CSS variable = `--` + the token path in kebab-case**, with `colors` → `color` and `typography.` dropped:

| `@app/core/tokens` path | Design CSS variable | Tailwind class (code) |
| --- | --- | --- |
| `colors.text.primary` | `--color-text-primary` | `text-text-primary` |
| `colors.text.secondary` / `.muted` / `.inverse` | `--color-text-secondary` … | `text-text-secondary` … |
| `colors.surface.page` / `.canvas` / `.subtle` / `.muted` | `--color-surface-page` … | `bg-surface-page` … |
| `colors.border.default` / `.strong` / `.focus` | `--color-border-default` … | `border-border-default` … |
| `colors.brand.primary` | `--color-brand-primary` | `bg-primary` / `text-primary` |
| `colors.brand.accent` / `.accentPress` | `--color-brand-accent` … | `bg-accent` / `hover:bg-accent-press` |
| `colors.text.onAccent` | `--color-text-on-accent` | `text-text-on-accent` |
| `colors.palette.primary[500]` | `--color-primary-500` | `bg-primary-500` |
| `colors.palette.neutral[200]` | `--color-neutral-200` | `bg-neutral-200` |
| `colors.semantic.error` | `--color-error` | `text-error` |
| `typography.size.lg` | `--font-size-lg` | `text-lg` |
| `typography.weight.bold` | `--font-weight-bold` | `font-bold` |
| `typography.lineHeight.tight` | `--line-height-tight` | `leading-tight` |
| `typography.family.sans` | `--font-family-sans` | `font-sans` |
| `spacing[6]` | `--spacing-6` | `p-6`, `gap-6`, `mt-6` … |
| `radius.md` | `--radius-md` | `rounded-md` |
| `shadow.md` | `--shadow-md` | `shadow-md` |
| `layout.container` | `--layout-container` | `max-w-container` |
| `layout.gutter` / `.sectionY` / `.cardGap` | `--layout-gutter` … | `px-gutter` / `py-section` / `gap-card-gap` |
| `layout.cardMin` | `--layout-card-min` | `grid-cols-cards` (auto-fit card grid) |
| `layout.measureHeading` / `.measureLead` (ch) | — | `max-w-heading` / `max-w-lead` |

- Components use **semantic** tokens (`colors.text.*`, `colors.surface.*`, `colors.border.*`) and the primary ramp only for interaction states (`hover:bg-primary-600`).
- A value with no token is **never hardcoded** on either side. Stop, propose a token addition, and add it through the dev kit's `design-system-setup` skill (which keeps `index.ts` and `rn-styles.ts` in step). A website usually needs these additions to the template's shape:

| Proposed addition | Why |
| --- | --- |
| `typography.size['3xl']`, `['5xl']` | Section headings and hero (the template stops at `2xl` = 32) |
| `spacing[20]`, `[24]`, `[30]` | Section padding (80 / 96 / 120) |
| `colors.surface.inverse`, `colors.brand.accent`, `.accentPress`, `colors.text.link`, `.onAccent` | Dark bands, accent fills and their pressed state, links, text on accent |
| `layout.container`, `.gutter`, `.sectionY`, `.cardGap`, `.cardMin`, `.measureHeading`, `.measureLead` | Page width, section rhythm, card grid, reading measures (avoid arbitrary `max-w-[18ch]`) |

Each addition also needs its Tailwind key in `apps/web/tailwind.config.ts` (colors, `spacing`, `maxWidth`, `gridTemplateColumns`), read from the token, never typed in.

## CSS classes

- **Design:** classes only inside a component's `<helmet><style>`, only for what inline styles can't do (hover, media queries). Pattern `<prefix>-<element>[--<modifier>]`, prefix from the name (`Section-Header` → `sh-`).
- **Code:** no custom classes and no inline `style={{}}`. Tailwind token classes via `cva` + `cn()`, no arbitrary `[...]` values.

## Design ↔ code mapping

| Design (Claude Design) | Code (8848-web-fe-monorepo) |
| --- | --- |
| `ds/<folder>/tokens/*.css` | `packages/core/src/tokens/index.ts` (+ derived `rn-styles.ts`, consumed by `tailwind.config.ts`) |
| `Atom-Button` | `packages/ui-web/src/components/Button/` |
| `Molecule-FeatureCard` | `packages/ui-web/src/components/FeatureCard/` |
| `UI-LeadForm` | `packages/ui-web/src/components/LeadForm/` (`"use client"` when interactive) |
| `Section-FeatureGrid` | `packages/ui-web/src/components/FeatureGrid/` |
| `items` shapes (`FeatureItem`, `StatItem`) | `packages/core/src/types/index.ts` |
| A page's props (its copy) | `packages/core/src/dataset/<page>.ts` |
| `Page-Feature-Reporting` | `apps/web/app/<route>/page.tsx` (renders sections with the dataset) |
| `data-props` enum options | the component's `cva` `variants` |
| Artboard link | `// design: <canvas url>#artboard-<path>` first line of `<Name>.tsx` |
