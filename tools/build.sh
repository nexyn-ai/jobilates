#!/bin/bash
# Builds the two downloads from skills/jobilates/:
#   dist/jobilates_vX.Y.Z.md         one file for any AI app (ChatGPT, Claude, Gemini, others)
#   dist/jobilates-skill-claude_vX.Y.Z.zip  the skill folder inside a ZIP, for "Upload a skill" in Claude
#   dist/jobilates-skill-gemini_vX.Y.Z.zip  the same files with SKILL.md at the top, for Upload in the Gemini app
# Runs on macOS (bash 3.2) and on Linux. Usage: bash tools/build.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$ROOT/skills/jobilates"
VERSION="$(tr -d '[:space:]' < "$ROOT/VERSION")"
grep -q "^Version: $VERSION\." "$SKILL/SKILL.md" || { echo "VERSION ($VERSION) and SKILL.md do not match" >&2; exit 1; }
mkdir -p "$ROOT/dist"
OUT="$ROOT/dist/jobilates_v${VERSION}.md"
FILES=("SKILL.md" "CONSENT.md")
for f in "$SKILL"/modules/*.md "$SKILL"/templates/*.md "$SKILL"/fields/*.md "$SKILL"/countries/*.md; do
  FILES+=("${f#$SKILL/}")
done
{
  printf '# Jobilates v%s (single file)\n\n' "$VERSION"
  printf 'This file holds the whole kit. Each part starts with a line "=== FILE: path ===". Read SKILL.md first and follow it.\n'
  printf 'Jobilates is free, by NexYn (https://nexyn-ai.com). Source and newest version: https://github.com/nexyn-ai/jobilates (license CC BY 4.0).\n\n'
  for rel in "${FILES[@]}"; do
    printf '\n\n=== FILE: %s ===\n\n' "$rel"
    cat "$SKILL/$rel"
  done
} > "$OUT"
# Claude wants the skill folder inside the ZIP; the Gemini app wants SKILL.md at the top of the ZIP.
ZIP_C="$ROOT/dist/jobilates-skill-claude_v${VERSION}.zip"
ZIP_G="$ROOT/dist/jobilates-skill-gemini_v${VERSION}.zip"
rm -f "$ZIP_C" "$ZIP_G"
( cd "$ROOT/skills" && zip -q -r -X "$ZIP_C" jobilates -x '*.DS_Store' -x '*/.*' )
( cd "$SKILL" && zip -q -r -X "$ZIP_G" . -x '*.DS_Store' -x '.*' -x '*/.*' )
echo "Built $(basename "$OUT") ($(wc -c < "$OUT" | tr -d ' ') bytes, ${#FILES[@]} files), $(basename "$ZIP_C") and $(basename "$ZIP_G")"
