# 8848 Web Design Kit

Claude skills for designing websites in **Claude Design** and turning the approved design into a **React / Next.js** website, built **system-first**.

Every site is built in the same six layers, first on the Claude Design canvas and then in code, with the same names on both sides:

```
Foundations → Atoms → Molecules → UI Components → Sections → Pages
 (tokens)     Button    FormField    LeadForm       Header      Home
                        FeatureCard  NavMenu        Contact     Pricing
```

Pages are only ever made of sections, sections of UI components and molecules, and so on down to the design tokens. Change a token or a component once and every page that uses it follows, in the design and in the code.

## What's inside

| Plugin | What it does |
| --- | --- |
| [`design-to-web`](plugins/design-to-web/skills/design-to-web/SKILL.md) | Designs any website in Claude Design system-first (each layer with its own `Kit-` showcase board), waits for the design to be approved, then builds it as React components in the 8848 web monorepo and prepares it for launch (SEO, sitemap, `llms.txt`, environment variables). |

Inside the skill:

| Path | For |
| --- | --- |
| `SKILL.md` | The workflow Claude follows: rules, the six layers, Steps 1–9 (brief → plan → build → approval → code → launch) |
| `references/` | Detail Claude reads only when a step needs it: naming, component inventory, build plan, canvas rules, monorepo structure, React build, launch & SEO, the 8848 Digital design system |
| `claude-design/README.md` | A design-only version to paste into a Claude Design design system's README or a shared claude.ai Project |
| `claude-design/starter-prompts.md` | Copy-paste requests for designers and developers |
| `setup/1-design-in-claude-design.md` | Step-by-step guide: designing a website in Claude Design |
| `setup/2-design-to-react-website.md` | Step-by-step guide: turning the approved design into the React website |

## Setup

### Developers: Claude Code

The repo is private: you need read access to `8848digital/8848-web-design-kit` on GitHub.

**Install for yourself** (one time). The `/plugin` screens only open in terminal Claude Code, not in the desktop app's message box, but once installed the plugin works in both.

1. **Install terminal Claude Code** (skip if `claude --version` already works):
   ```bash
   curl -fsSL https://claude.ai/install.sh | bash
   ```
   Then open a new terminal so the `claude` command is found.
2. **Check GitHub access:**
   ```bash
   gh auth status
   ```
   If you're not signed in, run `gh auth login`.
3. **Start Claude Code in your project** and sign in with your claude.ai account if asked:
   ```bash
   cd ~/8848-web-fe-monorepo && claude
   ```
   If it asks about other things on first start (for example a project MCP server), answer those as you normally would; they're unrelated.
4. **Add the marketplace and install the plugin**, inside Claude Code:
   ```text
   /plugin marketplace add 8848digital/8848-web-design-kit
   /plugin install design-to-web@8848-web-design-kit
   ```
   Pick a scope when asked:
   | Scope | Who | Where |
   | --- | --- | --- |
   | **User** | only you | every project |
   | **Local** | only you | this project only (nothing committed) |
   | **Project** | everyone on the repo | this project (writes `.claude/settings.json`, which you commit) |
5. **Reload and check:**
   ```text
   /reload-plugins
   ```
   Then open `/plugin` → **Installed**, or start a new session (terminal or desktop app) and ask *"which skills do you have?"*. You should see `design-to-web`.

**For a whole project instead** (recommended for the monorepo, like agentic-dev-kit): copy [`templates/settings.json`](templates/settings.json) into the project's `.claude/settings.json` and commit it. Everyone who opens the project gets the plugin after trusting it once.

**First session in the monorepo:** the plugin creates `design/README.md` at the project root if it's missing, the folder where exported Claude Design canvases are saved (`design/<site>/project/…`). It only does this in projects that have `apps/web` and `packages/ui-web`, and never overwrites an existing file. Commit it once.

For the 8848 web monorepo, also copy [`templates/apps-web-CLAUDE.md`](templates/apps-web-CLAUDE.md) to `apps/web/CLAUDE.md` and set the project mode at the top. Then follow [setup guide 2](plugins/design-to-web/skills/design-to-web/setup/2-design-to-react-website.md).

**Updating:** after a new version is merged, run `/plugin marketplace update 8848-web-design-kit` in Claude Code, then `/reload-plugins`.

### Designers: Claude Design on claude.ai

Pick what your claude.ai plan allows. Details are in [setup guide 1](plugins/design-to-web/skills/design-to-web/setup/1-design-in-claude-design.md).

1. **Shared Project (Team / Enterprise):** create a claude.ai Project, paste [`claude-design/README.md`](plugins/design-to-web/skills/design-to-web/claude-design/README.md) into its instructions, and share it with the designers. Every chat in the Project follows it.
2. **Design system README:** paste the same file into the design system's README and have an admin set that design system as the organization default.
3. **Upload the skill:** run `scripts/zip-skill.sh` to create `dist/design-to-web.zip`, then upload it in claude.ai (for yourself, or org-wide by an admin).

Give designers the [starter prompts](plugins/design-to-web/skills/design-to-web/claude-design/starter-prompts.md).

## How it's used

1. **Design** (designer, claude.ai): send the "New website" starter prompt, approve the plan, review the canvas layer by layer, and say **"The design is final."**
2. **Build** (developer, Claude Code in the monorepo): send the "Build the code" prompt with the canvas link (or a `design/<site>/` snapshot). Claude lists any packages and environment variables for you to set up yourself, builds the same layers with the same names, and runs type-check, lint and Prettier.
3. **Launch**: send the "Prepare launch" prompt for metadata, structured data, sitemap, robots, `llms.txt`, icons, redirects, analytics and a Lighthouse pass.

## Using it in Claude Design (designers)

Once the setup above is done:

1. **Start a chat** in the shared claude.ai Project (or any chat, if the skill is uploaded for you).
2. **Send the "New website" [starter prompt](plugins/design-to-web/skills/design-to-web/claude-design/starter-prompts.md)** with your product and page list filled in. For a single page, use the "One new page" prompt.
3. **Answer Claude's questions** (sitemap, page types), then **check the plan** it shows: every token group, atom, molecule, UI component, section and page by name, plus each page's SEO title and description. Reply **yes**, or ask for changes.
4. **Watch the canvas being built** bottom-up, each layer with its own `Kit-` board:
   Foundations → Atoms → Molecules → UI Components → Sections → Pages.
5. **Review it on the canvas:**
   - switch layers from the **pages menu** (top left);
   - look at each **Kit board** to see every component and variant at once;
   - press **Play** on interactive boards (forms, menus) to try them.
6. **Ask for changes** in the canvas **Chat** (top right) or with **comments** on a board. Change components, not pages:
   - *"Make the primary button a rounded pill"*: changes it everywhere;
   - *"On Pricing only, hide the button in the FAQ section"*: changes one page;
   - *"Add a Testimonials section to the system, then use it on Home"*.
   Don't draw loose shapes or text on a page board: the code can't follow those.
7. **Check it** with the "Check a canvas" prompt: Claude confirms all six layers and their Kit boards are there, pages hold only sections and no raw colours or sizes slipped in, then fixes anything off.
8. **Approve:** say **"The design is final."**
9. **Hand over:** share the canvas link with the developer (Share menu; canvases are private by default). Claude Code builds the React site from that link.

The full walkthrough, with a done checklist, is in [setup guide 1](plugins/design-to-web/skills/design-to-web/setup/1-design-in-claude-design.md).

## Updating

There are two sides: **maintainers** change the skill, and **users** pull in the new version.

### Maintainers: changing the skill

1. **Branch from `master`**, for example `docs/<what>` or `feat/<what>`.
2. **Edit the files** in `plugins/design-to-web/skills/design-to-web/`:
   - `SKILL.md` for the workflow and rules;
   - `references/` for the detail Claude reads at each step;
   - `claude-design/` for the designer README and starter prompts;
   - `setup/` for the step-by-step guides.

   The hook and its template live in `plugins/design-to-web/hooks/`, `scripts/` and `templates/`.
3. **Bump the version** in both `plugins/design-to-web/.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` (the plugin entry and the marketplace version). Claude Code only offers an update when the version changes.
   - **Patch** (0.2.**1** → 0.2.**2**): wording fixes, clarifications.
   - **Minor** (0.**2** → 0.**3**): new rules, new references, new steps.
   - **Major** (**0** → **1**): renames or changes that need users to reinstall.

   Changes to the root `README.md` alone don't need a bump.
4. **Check before the PR:** the JSON files parse, the relative links between Markdown files resolve, and if you touched the hook, run `scripts/ensure-design-folder.sh` against a test folder.
5. **Open a PR** into `master` describing the change in plain words, and merge after review.

### Users: getting the new version

**Developers (Claude Code):** in terminal Claude Code, run:

```text
/plugin marketplace update 8848-web-design-kit
/reload-plugins
```

Then start a new session (terminal or desktop app). `/plugin` → **Installed** shows the new version.

- If the plugin was **renamed**, update can't find the old name: uninstall the old one and install the new one.
- If "1 error during load" appears, open `/plugin` → **Errors** to see which plugin or server it is.

**Designers (claude.ai):**

- If `claude-design/README.md` changed, paste the new version into the shared Project's instructions, and into the design system's README if you use that.
- If you uploaded the skill as a zip, run `scripts/zip-skill.sh` and upload the new `dist/design-to-web.zip` in claude.ai.
- If `claude-design/starter-prompts.md` changed, share the new prompts with the team.

**Projects that enable it for the team** (through `templates/settings.json`) get the new version automatically. Each person still runs the update and reload above, or restarts Claude Code.

## Repository layout

```
.claude-plugin/marketplace.json          marketplace: lists the plugins in this repo
plugins/design-to-web/
  .claude-plugin/plugin.json              plugin name, version, description
  skills/design-to-web/             the skill (SKILL.md, references, guides, prompts)
  hooks/hooks.json                        session-start hook: creates design/README.md when missing
  scripts/ensure-design-folder.sh         what that hook runs
  templates/design-README.md              the README it creates
templates/
  settings.json                           enables the plugin in a project
  apps-web-CLAUDE.md                      project-mode template for the monorepo's web app
scripts/zip-skill.sh                      packages a skill for claude.ai upload
```

New skills go in as new plugins under `plugins/<name>/`, plus an entry in `marketplace.json`.
