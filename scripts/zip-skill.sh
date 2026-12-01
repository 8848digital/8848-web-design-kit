#!/usr/bin/env bash
# Packages a skill folder as a zip for uploading to claude.ai (Settings → Skills,
# or org-wide by an admin). Usage: scripts/zip-skill.sh [skill-name]
set -euo pipefail

skill="${1:-design-system-first}"
root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/plugins/$skill/skills/$skill"
out="$root/dist/$skill.zip"

if [ ! -f "$src/SKILL.md" ]; then
  echo "No SKILL.md found at $src" >&2
  exit 1
fi

mkdir -p "$root/dist"
rm -f "$out"
(cd "$(dirname "$src")" && zip -rq "$out" "$skill" -x '*.DS_Store')
echo "Wrote $out"
