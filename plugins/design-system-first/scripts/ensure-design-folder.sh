#!/usr/bin/env bash
# SessionStart hook for the design-system-first plugin.
# In a web monorepo (apps/web + packages/ui-web), make sure the root has a design/ folder
# with its README, where exported Claude Design canvases are saved as snapshots.
# Never touches other projects, never overwrites, never fails the session.

project="${CLAUDE_PROJECT_DIR:-$PWD}"
template="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}/templates/design-README.md"

# Only monorepos shaped like the 8848 web monorepo.
[ -f "$project/apps/web/package.json" ] && [ -d "$project/packages/ui-web" ] || exit 0

# Already set up: nothing to do.
[ -e "$project/design/README.md" ] && exit 0

[ -f "$template" ] || exit 0

mkdir -p "$project/design" 2>/dev/null || exit 0
cp "$template" "$project/design/README.md" 2>/dev/null || exit 0

echo "design-system-first: created design/README.md (the folder for exported Claude Design snapshots). It is untracked; tell the user so they can commit it."
exit 0
