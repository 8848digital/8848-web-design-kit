# Starter prompts

Copy, fill in the `<…>` parts, and send. Each prompt names the process, so Claude builds every layer even where the design-system README or Project instructions aren't loaded.

## New website

```text
Design a website for <product / company> using the 8848 Digital design system.
Pages: <Home, Product, Pricing, About, Contact…>.
Build it system-first, in this order, each with its Kit board:
1 Foundations (all token groups: color, typography, spacing, layout, radius, shadow, motion, focus & borders),
2 Atoms, 3 Molecules, 4 UI Components, 5 Sections, 6 Pages.
Name files Atom-/Molecule-/UI-/Section-/Page-. Pages contain only sections.
Show me the plan (every component and page by name) before building.
```

## One new page (new canvas)

```text
Design a <landing / pricing / contact> page for <product> using the 8848 Digital design system.
Build only what this page needs, but system-first: Foundations, Atoms, Molecules,
UI Components, Sections, then the page, each with its Kit board.
The page may only contain sections. Show me the plan first.
```

## Add a page to an existing canvas

```text
On this canvas, add <Page-Name> (<what the page is for>).
Reuse existing sections first. If something is missing, add it to the system
(UI component / section, plus any atoms or molecules it needs, on their Kit boards), then use it.
The page may only contain sections. Content: <copy, or "use real copy from <source>">.
```

## Add a component

```text
Add <UI-Name / Section-Name / Molecule-Name> to the system: <what it does>.
Build it from existing lower layers, put it on its Kit board, and tell me which pages could use it.
```

## Change something everywhere

```text
Change <the primary button / all cards / the header nav / the brand green> to <…>.
Make the change in the component or token, not on individual pages.
```

## Change something on one page only

```text
On <Page-Name> only, <hide / change> <part> in <Section-Name>.
Add a prop with a default that keeps the other pages as they are.
```

## Add or change a token

```text
Add a token for <purpose> (e.g. a warning colour / a 48px heading size).
Check whether an existing token already fits first. Name it --<category>-<role>-<variant>,
add it to the alias sheet and Kit-Foundations, and use it instead of any raw value.
```

## Check a canvas

```text
Check this canvas against the system rules: all six layers with Kit boards,
pages made only of sections, no raw colours or sizes, names follow Atom-/Molecule-/UI-/Section-/Page-.
List what's off, then fix it.
```

## Approve and hand over (designer)

```text
The design is final.
```

## Build the code (developer, in Claude Code inside the monorepo)

```text
Build the code for this approved design: <canvas link>.
Follow the design-system-first skill: tokens, item types, atoms, molecules,
UI components, sections, then page datasets and pages, with the same names.
Tell me which packages I need to install before you start; I'll install them myself.
```

## Prepare launch (developer, in Claude Code inside the monorepo)

```text
Prepare <page / the whole site> for launch, following the launch reference of the
design-system-first skill: page meta in the registry, metadata, JSON-LD, sitemap, robots,
llms.txt, social images, 404 and redirects for <old URLs or "the current site">,
UTM and honeypot on forms, analytics after consent, then a Lighthouse and accessibility pass.
```
