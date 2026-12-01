# design/

Snapshots of approved **Claude Design** canvases, used to build the website when Claude Code can't read the canvas straight from its link. The `design-system-first` skill (plugin `design-system-first@8848-web-design-kit`) reads this folder.

## Layout

One folder per canvas / site, keeping the canvas's own paths:

```
design/
  <site>/                         e.g. design/marketing-website/
    project/
      canvas.json                 index: boards, canvas pages, sizes
      Kit-Foundations.dc.html     one file per board
      Atom-Button.dc.html
      Molecule-FormField.dc.html
      UI-LeadForm.dc.html
      Section-Header.dc.html
      Main.dc.html
      Page-<Name>.dc.html
      ds/<design-system>/
        tokens/*.css              the design system's token values
        aliases.css               canonical token names (--color-*, --spacing-*, …)
```

## Adding a snapshot

1. The designer approves the canvas ("The design is final").
2. Someone who can open the canvas asks Claude Code: *"Save the files of this canvas into `design/<site>/` with the same paths: <canvas link>"*. This keeps the `.dc.html` source (imports, props, script), which is what the code is built from. A file downloaded from a single board may only be a rendered page.
3. Commit the folder on the feature branch for that site.

## Building from it

In Claude Code inside the monorepo, send the "Build the code" prompt without a link. Claude finds `design/*/project/canvas.json` by itself (and asks which site if there are several), then builds the same layers with the same names.

## Rules

- **Input only:** never edit these files by hand. Design changes happen on the canvas, then the snapshot is saved again.
- **Re-save after every approved design change**, so the snapshot matches what the code was built from.
- If a canvas link and a snapshot both exist and differ, **the canvas link wins**.
- No secrets or credentials here: canvases hold design and copy only.
