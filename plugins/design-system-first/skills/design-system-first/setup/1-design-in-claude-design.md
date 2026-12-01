# 1. Designing a website in Claude Design (claude.ai)

For designers and design leads. The result is an approved Claude Design canvas built system-first: Foundations → Atoms → Molecules → UI Components → Sections → Pages.

## One-time setup (admin or design lead)

1. **Design system README:** put [`../claude-design/README.md`](../claude-design/README.md) into the 8848 Digital Design System's README. The org admin then marks that design system as the **org default**, so every new canvas uses its tokens, components and rules.
   *The 8848 Digital Design System is owned by another organization: its owner has to make this change.*
2. **Shared Project:** create a claude.ai Project (e.g. "8848 Website Design"), paste the same README into its **instructions**, and share it with the designers. Project instructions apply to every chat in the Project. *(Shared Projects need a Team or Enterprise plan.)*
3. **Org-wide skill (optional):** if your plan and admin allow it, add the `design-system-first` skill for the whole org.
4. **Starter prompts:** share [`../claude-design/starter-prompts.md`](../claude-design/starter-prompts.md) with the team.
5. **Test once:** in a fresh chat inside the Project, send only *"Design a website for <test product>"* and check that the canvas comes out with all six layers and their Kit boards. Tighten the README wording if it drifts.

## For each website (designer)

1. Open the shared Project and start a new chat.
2. Send the **"New website"** starter prompt with the product and page list filled in.
3. Claude asks once for anything missing (sitemap, page types), then shows the **plan**: every token group, atom, molecule, UI component, section and page by name.
4. Check the plan and reply **yes**, or ask for changes.
5. Claude builds the canvas bottom-up, each layer with its `Kit-` board:
   Foundations → Atoms → Molecules → UI Components → Sections → Pages.
6. **Review on the canvas:**
   - switch layers from the pages menu (top left);
   - press **Play** on interactive boards (forms, menus);
   - confirm the pages menu shows all six layers.
7. **Ask for changes** in the canvas **Chat** or with **comments**, using the change prompts (everywhere vs one page only, add a component, add a token). Change components; never draw loose shapes or text on a page board.
8. If anything looks off, send the **"Check a canvas"** prompt; Claude lists the problems and fixes them.
9. When happy, say **"The design is final."**
10. Share the canvas link with the developer (Share menu; canvases are private by default).

## Done when

- [ ] The pages menu reads Foundations · Atoms · Molecules · UI Components · Sections · Pages (one page per sitemap group).
- [ ] Every layer has its `Kit-` board, and `Kit-Foundations` shows all token groups.
- [ ] Every page board contains only sections.
- [ ] The designer has said "The design is final" and shared the link.

Next: [2. Turning the design into the React website](2-design-to-react-website.md).
