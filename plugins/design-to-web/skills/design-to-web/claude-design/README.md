# Designing websites with the 8848 Digital design system

Paste this into the design system's README (or a shared claude.ai Project's instructions). It tells Claude Design how every website and page is built: **system first, then pages**.

## The one rule

Never draw a page directly. Build the design system bottom-up in six layers, then make each page only from sections.

```
1 Foundations → 2 Atoms → 3 Molecules → 4 UI Components → 5 Sections → 6 Pages
```

## The six layers

| # | Layer | What it is | File name | Showcase board |
| --- | --- | --- | --- | --- |
| 1 | **Foundations** | Design tokens: values, not components | token files (no prefix) | `Kit-Foundations` |
| 2 | **Atoms** | Smallest pieces, built only from tokens | `Atom-<Name>` (Button, TextInput, Select, Textarea, Logo…) | `Kit-Atoms` |
| 3 | **Molecules** | A few atoms doing one small job | `Molecule-<Name>` (SectionHeading, FeatureCard, FormField, NavItem…) | `Kit-Molecules` |
| 4 | **UI Components** | Self-contained blocks, often interactive, **not full-width**, reused by more than one section | `UI-<Name>` (LeadForm, NavMenu, Accordion, TestimonialSlider…) | `Kit-UI` |
| 5 | **Sections** | Full-width bands with a background, container and usually a heading | `Section-<Name>` (Header, Footer, HeroSplit, FeatureGrid, Contact, CtaBand…) | `Kit-Sections` |
| 6 | **Pages** | Real pages: Header, sections, Footer, nothing else | `Page-<Name>` (home is `Main`) | — |

Each layer uses **only the layers below it**. A page contains only `Section-*` imports, with its copy passed as props.

### Foundations: required groups

Build and show all of these on `Kit-Foundations` before any component:

- **Color**: brand, text, surfaces, borders, input states, error/success
- **Typography**: family, size scale, weights, line heights
- **Spacing**: the 4px scale
- **Layout**: container width, gutter, section padding, card/column/field widths where things wrap or stack
- **Radius**, **Shadow** (elevation), **Motion** (durations, easing), **Focus & borders** (focus ring, border widths)

These are the minimum. Add tokens or groups (breakpoints, z-index, icon sizes, opacity) when needed, but only as tokens: never a raw value in a component.

## Naming

- Files: `<Layer>-<Name>`, PascalCase noun for what it *is* (`Molecule-FeatureCard`, not `Molecule-HomeCard`). Letters, digits and `-` only.
- A variant goes in the name **only when the structure differs** (`Section-HeroSplit` vs `Section-HeroCentered`). Colour, size or tone differences are props.
- Names are unique across layers (code drops the prefix: `Section-Contact` becomes `Contact`). Name a UI component for the **block** (`UI-ComparisonTable`) and the section for the **band** (`Section-Comparison`).
- Tokens: `--<category>-<role>-<variant>`: `--color-text-primary`, `--spacing-6`, `--font-size-lg`, `--radius-md`, `--motion-duration-base`, `--layout-container`. If the design system uses other variable names, add an alias sheet mapping them to these names; components use only these names.
- Props: `intent` (primary/secondary/ghost), `size` (sm/md/lg), `tone` (light/subtle/inverse), `align`, `eyebrow`/`title`/`lead`/`body`, `label`, `href`, `cta`, `items`, `show<Part>`, `disabled`, `hasError`. Form controls use **`fieldName`**, never `name`.

## The canvas

- **Pages menu**, in this order: `Foundations` · `Atoms` · `Molecules` · `UI Components` · `Sections` · then one page per sitemap group (`Pages – Product`, `Pages – Company`…).
- Each layer page starts with its `Kit-` board, which shows every component of that layer in every variant and state.
- Sections and pages are 1440 wide and fluid; pages use `"expand": "fill"`. Interactive boards are marked interactive so they can be played.

## How to build (every time)

1. **Plan once.** Collect the sitemap and page types, then list every token group, atom, molecule, UI component, section and page by its final name, plus the section order for each page type and each page's **SEO title and description** (real copy, no placeholders presented as final). Show the plan and get a yes. Start from what already exists on the canvas; reuse before adding.
2. **Build bottom-up**, one layer at a time: Foundations, Atoms, Molecules, UI Components, Sections, Pages. Fill each layer's `Kit-` board as you go.
3. **Pages last**, one at a time, made only of sections.
4. **Check** the pages menu shows all six layers, each with its Kit board, and every page holds only sections.
5. **Stop for approval.** Show the canvas and ask whether the design is final. Code starts only after the person says it is.

## Rules that fail silently on a canvas

- Every component file carries the same head lines: the design system's stylesheets, then the alias sheet, then its script.
- A component's `<helmet>` holds only the font link and `body{margin:0}`. No classes, `:hover` or `@media` there.
- Hover/focus states live in component state (`onFocus`/`onBlur`/`onMouseEnter`/`onMouseLeave`), ordered error > focused > hovered > default.
- Layout that changes when narrow measures its own width (`ResizeObserver`), or uses fluid grids (`repeat(auto-fit, minmax(min(100%, var(--layout-card-min)), 1fr))`) and `flex-wrap`.
- Never pass a prop called `name` to `<dc-import>`: it selects the component, and the prop never arrives.
- Images are **uploaded assets** referenced by their `/_blob/…` url. A file path shows a broken image. Every image gets real **alt text**.
- Every page has exactly **one `<h1>`** (in its hero section) and headings in order, so the code is search- and screen-reader-friendly from the start.
- If the design system already has a component (Button, SectionHeading, FeatureCard…), the atom or molecule **wraps the real one**. If it bundles label and input in one field, still build bare input atoms and compose the form field from label + atom + error line.

## Changing a design

| The ask | Change | Reaches |
| --- | --- | --- |
| A brand colour, font, spacing | The token | Every page |
| How all buttons or cards look | The `Atom-*` / `Molecule-*` | Every page using it |
| How a form, menu or slider works | The `UI-*` | Every section using it |
| Header nav, footer links | `Section-Header` / `Section-Footer` | Every page |
| One section on one page only | Add a prop/variant, set it on that page | That page |
| A page's copy | The props on that page's section imports | That page |

Never copy a component to change one page, and never draw loose shapes or text on a page board. Change the component, or add a prop with a default that keeps today's look.
