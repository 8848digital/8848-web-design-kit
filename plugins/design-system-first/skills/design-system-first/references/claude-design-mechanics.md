# Claude Design mechanics for a component system

How the layers become real, reusable parts on a Claude Design canvas. The canvas's own type instructions (served with the canvas as `SKILL.md` and `artifact-type/reference/format.md`) are the authority on syntax; this file covers how *this system* uses them.

## One component = one `.dc.html` file

Every atom, molecule, UI component and section is its own artboard file under `project/`, and is imported by name:

```html
<dc-import name="Section-FeatureGrid" tone="subtle" columns="{{ 3 }}"
  eyebrow="Why us" title="Built for teams that run on data"
  items="{{ features }}" hint-size="100%,640px"></dc-import>
```

- **Every other attribute becomes a prop**: kebab-case → camelCase (`show-cta` → `this.props.showCta`).
- **Strings** are written literally; **numbers, booleans, arrays and objects** go through a hole: `columns="{{ 3 }}"`, `show-cta="{{ false }}"`, `cta="{{ heroCta }}"`, `items="{{ features }}"`, with those values returned from the importing file's `renderVals()`.
- **Prop names are the code's prop names** ([naming-convention.md](naming-convention.md#props)): `intent` not `variant`, `label` for text, `onPress` for actions. The React component later gets exactly these props.
- **`hint-size`** must match the child's real size (it's the placeholder box while it loads).
- Never a prop called `name` (it picks the component). Never self-close `<dc-import>`.
- A component's `data-props` declares each prop. Content props (`title`, `lead`, `label`) get `"editor": "text"`; levers (`intent`, `tone`, `size`) get — these become the component's `cva` variants in code — `"editor": "enum"` with options; arrays and objects get `"editor": null`.
- **Defaults live in `renderVals()`**, not just `data-props`: `tone: this.props.tone ?? 'light'`. `data-props` defaults don't reach importers.
- Components that wrap the **design system's real components** mount them with `<x-import component-from-global-scope="<Ns>.<Export>" …>`. An atom never redraws something the system's bundle already provides.

## Component file skeleton

```html
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Section · Feature grid</title>
<script src="./support.js"></script>
<!-- design system: stylesheets then bundle, in the order its README gives -->
<link rel="stylesheet" href="ds/<folder>/styles.css">
<link rel="stylesheet" href="ds/<folder>/tokens/colors.css">
<!-- …the system's other token files, in its README's order… -->
<link rel="stylesheet" href="ds/<folder>/aliases.css"> <!-- canonical --color-* / --spacing-* names: ALWAYS last of the stylesheets -->
<script src="ds/<folder>/_ds_bundle.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700;800&amp;display=swap">
<style>body{margin:0}</style>
</helmet>
<section style="background: {{ bg }}; padding: var(--layout-section-y) 0; font-family: var(--font-family-sans);">
  <div style="max-width: var(--layout-container); margin: 0 auto; padding: 0 var(--layout-gutter); display: flex; flex-direction: column; gap: var(--spacing-12);">
    <dc-import name="Molecule-SectionHeading" eyebrow="{{ eyebrow }}" title="{{ title }}" lead="{{ lead }}" tone="{{ tone }}" hint-size="100%,140px"></dc-import>
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: var(--spacing-8);">
      <sc-for list="{{ items }}" as="item" hint-placeholder-count="3">
        <dc-import name="Molecule-FeatureCard" icon="{{ item.icon }}" title="{{ item.title }}" body="{{ item.body }}" href="{{ item.href }}" tone="{{ tone }}" hint-size="100%,220px"></dc-import>
      </sc-for>
    </div>
  </div>
</section>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"tone":{"editor":"enum","options":["light","subtle","inverse"],"default":"light"},"eyebrow":{"editor":"text","default":"Eyebrow"},"title":{"editor":"text","default":"Section title"},"lead":{"editor":"text","default":""},"items":{"editor":null},"$preview":{"width":1440,"height":640}}'>
class Component extends DCLogic {
  renderVals() {
    const tone = this.props.tone ?? 'light';
    const bg = { light: 'var(--color-surface-page)', subtle: 'var(--color-surface-subtle)', inverse: 'var(--color-surface-inverse)' }[tone];
    return {
      tone, bg,
      eyebrow: this.props.eyebrow ?? 'Eyebrow',
      title: this.props.title ?? 'Section title',
      lead: this.props.lead ?? '',
      items: this.props.items ?? [
        { icon: 'ChartBar', title: 'Feature one', body: 'One line on what it does.', href: '#' },
        { icon: 'Clock', title: 'Feature two', body: 'One line on what it does.', href: '#' },
        { icon: 'Shield', title: 'Feature three', body: 'One line on what it does.', href: '#' }
      ]
    };
  }
}
</script>
</body>
</html>
```

Every component renders sensible sample content when it has no props, so it looks right on its own board and on the kit board.

## Page file skeleton

A page holds only section imports. Its copy is written on the attributes, and objects and lists (`demoCta`, `features`) come from its `renderVals()`. This copy becomes the page's `@app/core/dataset/<page>.ts` in code:

```html
<x-dc>
<helmet><style>body{margin:0}</style></helmet>
<div style="width: 100%;">
  <dc-import name="Section-Header" active="product" hint-size="100%,81px"></dc-import>
  <dc-import name="Section-HeroSplit" eyebrow="Reporting" title="Every number your team needs, in one place" lead="…" cta="{{ demoCta }}" hint-size="100%,640px"></dc-import>
  <dc-import name="Section-FeatureGrid" tone="subtle" title="What you get" items="{{ features }}" hint-size="100%,640px"></dc-import>
  <dc-import name="Section-CtaBand" title="See it with your own data" cta="{{ demoCta }}" hint-size="100%,320px"></dc-import>
  <dc-import name="Section-Footer" hint-size="100%,460px"></dc-import>
</div>
</x-dc>
```

Pages are PAGE artboards: `"expand": "fill"` in `canvas.json`, fluid root, width 1440.

## Rules the pilot proved (they fail silently)

- **Same head lines everywhere.** Every component and page file carries the same `<head>` block: `support.js`, the system's stylesheets, then `aliases.css`, then the system's bundle script. A component must render alone on its own board *and* inside importers.
- **A component's `<helmet>` holds only** the font `<link>` and `body{margin:0}`. The helmet is re-run in every importer, so no classes, `:hover` or `@media` rules there. Hover and focus come from the design system's components. Responsiveness comes from fluid layout: `repeat(auto-fit, minmax(min(100%, var(--layout-card-min)), 1fr))` grids, `flex-wrap`, and `max-width` containers.
- **Hyphenated names work**: `<dc-import name="Section-FeatureGrid">` and nested imports (page → section → molecule → atom → system component) render on the canvas.
- **Props that depend on two levers** (e.g. `intent="secondary"` looks different on `tone="inverse"`) are computed in `renderVals()` with a small map. In code they become `cva` `compoundVariants`.
- **Declare array/object props with `tsType`**, naming the shared item type: `"items":{"editor":null,"tsType":"FeatureItem[]"}`. It documents the contract the React props reuse.
- **Pass computed strings, not lookups on optional objects**: inside `<sc-if>`, bind `ctaLabel`/`ctaHref` computed in `renderVals()` rather than `{{ cta.label }}` on a possibly missing `cta`.
- **Never a prop called `name`.** On `<dc-import>`, `name` picks the component, and HTML keeps only the first of two same-named attributes, so a `name` prop silently never arrives (every field ended up with the same id in the pilot). Form controls take `fieldName` instead.
- **Interactive states without CSS.** A component's helmet can't hold `:hover`/`:focus` rules, so controls keep `focused`/`hovered` in `state` (`onFocus`, `onBlur`, `onMouseEnter`, `onMouseLeave`) and compute the border, ring and background in `renderVals()`, in the order error > focused > hovered > default; disabled greys everything. In code these become Tailwind `hover:`, `focus-visible:`, `aria-invalid:` and `disabled:` classes.
- **Bundled fields still get atoms.** If the design system ships label and control as one component (8848's `TextField`, `SelectField`, `TextAreaField`), still build the bare control atoms (`Atom-TextInput`, `Atom-Select`, `Atom-Textarea`) from the input tokens. Then compose `Molecule-FormField` from a `<label>`, the atom and an error line. This keeps the input tokens visible in Foundations, puts the input states on `Kit-Atoms`, and gives code the same split.
- **Images are uploaded assets.** A file path (`ds/…/logo.png`) shows as a broken image on the canvas. Upload the file (`publish` with `asset: true`) and use the returned `/_blob/<id>` url. In code the same image goes in `apps/web/public/…` and reaches the component as an `ImageRef` from the dataset.
- **Collapse by measured width.** Without media queries, a component that changes layout when narrow (a nav menu) measures its own width with a `ResizeObserver` in `componentDidMount` and keeps `compact` in state. In code this becomes a Tailwind breakpoint (`lg:`).
- **Size fixed boards generously.** Kit boards have a fixed root; content past `h` is clipped. Set the root height, `$preview` and the `canvas.json` frame to the same, generous value.

## Installing the design system when you can't reach it

When the design system's own artifact isn't listed for this account (e.g. it lives in another organization), copy its files from a canvas that already has it installed: `files` entries of the form `{"project/ds/<folder>/<file>": {"artifact": "<that canvas url>", "path": "project/ds/<folder>/<file>"}}`. The server copies them, and the components and tokens work. The catch: without the system's own address there is no `designSystems` record, so the editor's Theme menu won't list its colours. Say so to the user.

## UI component file

A UI component is built like any other component file, with three differences:
- Its root is `width: 100%` with **no** section background, vertical padding or `max-width` container: the section that imports it owns those.
- Interactive behaviour lives here: open/closed, active tab, current slide, form values. Keep it in `state` with handlers from `renderVals()` (`onClick="{{ item.toggle }}"`), and mark the board `"is_interactive": true` in `canvas.json`.
- A section imports it like a molecule: `<dc-import name="UI-Accordion" items="{{ items }}" tone="{{ tone }}" hint-size="100%,420px"></dc-import>`.

## Changing one page without forking

To change a section on one page only, add a prop to the section with a default that keeps today's look (`showStats`, `intent`), then set it on that page's `<dc-import>`. The rest of the site keeps the default.

## Kit boards

`Kit-Foundations`, `Kit-Atoms`, `Kit-Molecules`, `Kit-UI` and `Kit-Sections` are the living style guide. Each one imports every component of its layer, in every variant, with a small label above each. They're how people review the system, and the first place to check before building something new.

## Canvas layout

| Canvas page | Boards (in order) |
| --- | --- |
| Foundations | Kit-Foundations (+ manifest sticky note) |
| Atoms | Kit-Atoms, then `Atom-*` A→Z |
| Molecules | Kit-Molecules, then `Molecule-*` A→Z |
| UI Components | Kit-UI, then `UI-*` A→Z (interactive ones get `"is_interactive": true`) |
| Sections | Kit-Sections, Section-Header, Section-Footer, then `Section-*` A→Z |
| Pages – <Group> | One page per sitemap group (Home, Product, Solutions…), pages in sitemap order |

Sizes: atoms and molecules are sized fragments (their `$preview`); UI components are previewed at the width they get inside a section (e.g. 560 for a hero form, 1272 for a full-container table); sections are 1440 wide; pages are 1440 wide with `"expand": "fill"`. Leave 80px between boards in a row and 120px between rows. Each group of boards gets a `title1` note above it.

## Build and send order

Send files bottom-up, so nothing imports a file that isn't there yet: tokens → atoms → molecules → UI components → sections → pages. Within a layer, send one file at a time.
