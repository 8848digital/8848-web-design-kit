# The 8848 Digital design system

Read this when a site is built on the 8848 Digital design system. It covers what the system already provides, how its variable names map to this skill's canonical tokens and to `@app/core`, and the issues found while piloting it. Anything specific to one website belongs in that website's own brief, not here.

## The 8848 Digital design system's components (use, don't redraw)

`Ds8848DigitalDesignSystem_a76f8d.` +

| Layer | Components in the bundle |
| --- | --- |
| Atoms | `Button`, `ArrowButton`, `Eyebrow`, `Icon`, `IconCircle`, `MarkerRule`, `FieldLabel`, `TextField`, `SelectField`, `TextAreaField`, `PrivacyNote` |
| Molecules | `SectionHeading`, `FeatureCard`, `MediaCard`, `StatItem`, `NumberedStep`, `ProcessStep`, `TestimonialCard` |
| UI Components | `TabSwitch` (→ `UI-Tabs`). The system's website kit also has `HeroForm` and `Testimonials` (`ui_kits/website/`), the models for `UI-LeadForm` and `UI-TestimonialSlider` |
| Sections | `SiteHeader`, `SiteFooter`, `CTABand`, `ClientLogoStrip` |

Our `Atom-*` / `Molecule-*` / `Section-*` files wrap these where one exists (e.g. `Atom-Button` mounts `…Button`), so the system stays the single source of the look.

## Token map: 8848 Digital → canonical → `@app/core/tokens`

The 8848 Digital system names its variables its own way (`--surface-dark`, `--space-6`, `--type-h2-size`). Components use only the **canonical** names (see [naming-convention.md](naming-convention.md#tokens)). An alias sheet on the canvas (`ds/8848-digital/aliases.css`, linked after the token files) defines each canonical name from the 8848 one, and the same values go into the monorepo's `tokens/index.ts`.

Status: **Confirmed** = same meaning and value; **Proposed** = new key or a rounding, to be confirmed through `design-system-setup` before code.

| 8848 Digital variable | Value | Canonical (design) | `@app/core/tokens` | Status |
| --- | --- | --- | --- | --- |
| `--text-heading` | #1A1A1A | `--color-text-primary` | `colors.text.primary` | Confirmed |
| `--text-body` | #4A4A4A | `--color-text-secondary` | `colors.text.secondary` | Confirmed |
| `--text-muted` | #7A7A7A | `--color-text-muted` | `colors.text.muted` | Confirmed |
| `--text-on-dark` | #FFFFFF | `--color-text-inverse` | `colors.text.inverse` | Confirmed |
| `--text-link` | #0F5C52 | `--color-text-link` | `colors.text.link` | Proposed (new key) |
| `--surface-page` | #FFFFFF | `--color-surface-page` | `colors.surface.page` | Confirmed |
| `--surface-alt` (beige) | #F9F5EC | `--color-surface-subtle` | `colors.surface.subtle` | Confirmed |
| `--surface-card` | #F9F7F2 | `--color-surface-muted` | `colors.surface.muted` | Confirmed |
| `--surface-dark` (deep green) | #062824 | `--color-surface-inverse` | `colors.surface.inverse` | Proposed (new key) |
| `--surface-accent` (neon) | #20D296 | `--color-brand-accent` | `colors.brand.accent` | Proposed (new key) |
| `--color-green-deep` | #0F5C52 | `--color-brand-primary` | `colors.brand.primary` | Proposed (which green is "primary") |
| `--border-hairline` | #E7E3DA | `--color-border-default` | `colors.border.default` | Confirmed |
| `--border-field` | #D9D9D9 | `--color-input-border-default` (and `--color-border-strong`) | `colors.input.borderDefault` | Confirmed |
| `--color-ink-200` | #B4B4B4 | `--color-input-border-hover` | `colors.input.borderHover` | Confirmed |
| `--color-green-neon` | #20D296 | `--color-input-border-focused` | `colors.input.borderFocused` | Confirmed |
| `--color-surface-grey` | #F7F7F7 | `--color-input-background-disabled` | `colors.input.backgroundDisabled` | Proposed (new key) |
| — (hardcoded #E5484D in `FieldLabel`) | #E5484D | `--color-error` | `colors.semantic.error` | Proposed: 8848 has no error token; set the core value to #E5484D |
| `--radius-xs` / `--radius-sm` | 4 / 6 | `--radius-sm` = 4 | `radius.sm` (4) | Clash: 8848's `sm` is 6, core's is 4. The alias sheet sets `--radius-sm` to 4 (the 8848 bundle never uses it); check any existing pages that use it |
| `--font-sans` | Figtree | `--font-family-sans` | `typography.family.sans` | Confirmed |
| `--space-1` … `--space-16` | 4 … 64 | `--spacing-1` … `--spacing-16` | `spacing[1]` … `spacing[16]` | Confirmed (same scale) |
| `--space-20`, `--space-24`, `--space-30` | 80, 96, 120 | `--spacing-20` … | `spacing[20]`, `[24]`, `[30]` | Proposed (new keys) |
| `--type-body-size` | 14 | `--font-size-sm` | `typography.size.sm` | Confirmed |
| `--type-card-title-size` | 18 | `--font-size-lg` | `typography.size.lg` | Confirmed |
| `--type-h3-size` | 32 | `--font-size-2xl` | `typography.size['2xl']` | Confirmed |
| `--type-h2-size` | 40 | `--font-size-3xl` | `typography.size['3xl']` | Proposed (new key) |
| `--type-hero-size` | 72 | `--font-size-5xl` | `typography.size['5xl']` | Proposed (new key) |
| `--type-label-size`, `--type-lead-size`, `--type-stat-size`, `--type-step-number-size` | 13, 17, 34, 44 | — | — | Proposed: round to the scale (13→sm, 17→md or lg, 34→2xl, 44→4xl) or add keys; decide once |
| `--layout-container`, `--layout-gutter`, `--layout-section-y` | 1272, 24, 96 | `--layout-container` … | `layout.container`, `.gutter`, `.sectionY` | Proposed (new group) |

`tone` maps to: `light` → `--color-surface-page`, `subtle` → `--color-surface-subtle` (beige), `inverse` → `--color-surface-inverse` (deep green).

The monorepo's tokens are neutral placeholders today (indigo primary, system font). Rebranding them to 8848 Digital is the first code step for any 8848 site.

## Known issues (decide before building a full site)

- **Eyebrow contrast**: the 8848 `Eyebrow` is neon #20D296 at 13px on white, about 1.9:1. That fails the 4.5:1 text minimum. Use the deep or teal green for eyebrows on light grounds, or keep neon only on the dark ground.
- **Fixed heading sizes**: section headings stay 40px (and the hero 72px) on a phone. Decide responsive steps (for example 3xl on desktop, 2xl on phone) in the design, then mirror them in code with `md:` variants.
- **Mobile menu panel**: in the pilot `Section-Header`, the opened menu sits inside the nav column (to the right of the logo) instead of spanning the header's full width. Decide the panel layout in the design before building more pages.
- **Icons**: the system's `Icon` loads SVG files that aren't part of the canvas copy. Copy the system's icon assets before using `Icon`/`IconCircle`, or use `lucide-react` equivalents in code.
