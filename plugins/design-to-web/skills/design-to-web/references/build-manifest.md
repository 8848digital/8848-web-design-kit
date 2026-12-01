# Build manifest

The manifest is the single source for generating a site, in design **and** in code. It names everything with its final name (see [naming-convention.md](naming-convention.md)), so AI can build the design system, then the components, then the pages, straight from it, in that order: first on the Claude Design canvas, then in the monorepo.

Write it after the brief, show it to the user, and get a yes before building. Keep it next to the work: as the first sticky note on the canvas's `Foundations` page, and as `docs/design/<site>-manifest.yaml` in the monorepo when the code work starts.

## Format

```yaml
site: Acme Website                # canvas title
designSystem:
  source: 8848 Digital            # Design System artifact name, or "new"
  folder: 8848-digital            # project/ds/<folder>/
  newTokens:                      # additions to @app/core/tokens, by token path
    - typography.size.3xl         # 40, section headings
    - colors.surface.inverse      # dark bands

code:
  repo: 8848-web-fe-monorepo      # where the React side is built
  mode: web-only                  # web-only | web+native (from apps/web/CLAUDE.md)
  canvas: https://claude.ai/artifact/<id>   # for the // design: line on each component

itemTypes:                        # shared shapes → @app/core/types
  FeatureItem: { icon?: string, title: string, body: string, href?: string }
  StatItem: { value: string, label: string }
  CtaLink: { label: string, href: string }
  ImageRef: { src: string, alt: string }

atoms:        [Button, Eyebrow, Heading, Text, Icon, MarkerRule, Logo, Image, TextInput, Select, Textarea]
molecules:    [SectionHeading, CtaGroup, FeatureCard, StatItem, StepItem, TestimonialCard, FaqItem, FormField, NavItem, LogoItem]
ui:           [LeadForm, Accordion, NavMenu, TestimonialSlider]
sections:     [Header, Footer, HeroSplit, HeroCentered, LogoStrip, FeatureGrid, Stats, Testimonials, CtaBand, Faq, RichText]

new:                              # anything not in component-inventory.md — full spec required
  - name: UI-RoiCalculator
    purpose: Interactive ROI estimate from project size and margin
    props: { currency: text = "USD", tone: light|subtle }
    uses: [Molecule-FormField, Molecule-StatItem, Atom-Button]
  - name: Section-Calculator
    purpose: Band holding a calculator under a section heading
    props: { eyebrow: text, title: text, lead: text, tone: light|subtle }
    uses: [Molecule-SectionHeading, UI-RoiCalculator]

recipes:                          # page type → ordered sections (from component-inventory.md, adjusted)
  detail: [Header, HeroSplit, FeatureGrid, FeatureAlternating, Stats, Testimonials, CtaBand, Footer]
  legal:  [Header, RichText, Footer]

pages:                            # sitemap, grouped; each page names its recipe
  Home and shared:
    - { file: Main, recipe: home }
  Product:
    - { file: Page-Product, recipe: hub }
    - file: Page-Feature-Reporting
      recipe: detail
      route: /product/reporting
      dataset: feature-reporting
      header: { active: product }
      seo:                        # copy from the design; feeds metadata, sitemap and llms.txt
        title: Reporting | Acme
        description: <120–160 characters of real copy>
        ogImage: /og/product-reporting.png   # optional; site default otherwise
      breadcrumb: [Home, Product, Reporting]
  Company, contact and legal:
    - { file: Page-Legal-Terms, recipe: legal }
```

## Build order (always)

| # | Design (Claude Design) | Code (monorepo) |
| --- | --- | --- |
| 1 | `designSystem` → tokens → `Kit-Foundations` | `@app/core/tokens` (+ `newTokens`) |
| 2 | — | `itemTypes` → `@app/core/types` |
| 3 | `atoms` → `Kit-Atoms` | `@app/ui-web/components/<Name>` |
| 4 | `molecules` → `Kit-Molecules` | same |
| 5 | `ui` → `Kit-UI` | same |
| 6 | `sections` + `new` → `Kit-Sections` | same |
| 7 | `pages`, group by group | `@app/core/dataset/<dataset>` + `apps/web/app/<route>/page.tsx` |

The design is built and approved first; the code follows it layer by layer ([react-components.md](react-components.md)).

Never build a layer before the one below it is done: a page can't import a section that doesn't exist yet.

## Prompts this enables

Because everything is named and specified, each of these is one ask:
- "Generate the design system from the manifest"
- "Build all atoms in the manifest"
- "Add `Page-Industry-Mining` using the detail recipe, content: …"
- "Add a `Section-Timeline` to the system, then use it on About"
- "Change the `primary` Button intent to a rounded pill"
- "Build the React components for all sections in the manifest"
- "Build `Page-Feature-Reporting` in the monorepo from its artboard"
