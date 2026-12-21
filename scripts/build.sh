#!/bin/sh
# build.sh: builds the skill as people upload it, in dist/:
#   wigo-erp.md   the skill in one file: SKILL.md (its front matter names it) with its references as annexes;
#                 Claude (claude.ai, Claude Desktop) takes a single .md
#   wigo-erp.zip  the folder wigo-erp/ (SKILL.md and references/) at the top of the archive, for ChatGPT
# Changes nothing else.
# usage: scripts/build.sh          build both
#        scripts/build.sh help     this text; changes nothing
set -eu
case "${1:-}" in
  help|-h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) echo "unknown argument: $1 (scripts/build.sh help)" >&2; exit 2 ;;
esac
command -v zip >/dev/null 2>&1 || { echo "zip is not installed" >&2; exit 1; }
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$ROOT/skills/wigo-erp"
mkdir -p "$ROOT/dist"

# one file: the skill, its links to the references pointing at the annexes, then each reference under its own title
md="$ROOT/dist/wigo-erp.md"
sed -e 's#\[references/tools\.md\](references/tools\.md)#annex A (tools, below)#g' \
    -e 's#\[references/recipes\.md\](references/recipes\.md)#annex B (recipes, below)#g' \
    -e 's#\[references/connecting\.md\](references/connecting\.md)#annex C (connecting, below)#g' \
    "$SKILL/SKILL.md" > "$md"
for pair in A:tools B:recipes C:connecting; do
  letter=${pair%%:*}
  ref="$SKILL/references/${pair#*:}.md"
  title=$(sed -n '1s/^# //p' "$ref")
  [ -n "$title" ] || { echo "$ref does not start with a '# ' title" >&2; exit 1; }
  printf '\n---\n\n# Annex %s: %s\n' "$letter" "$title" >> "$md"
  sed '1d' "$ref" >> "$md"
done
if grep -q 'references/' "$md"; then echo "a link to references/ is left in $md" >&2; exit 1; fi
echo "built: dist/wigo-erp.md ($(wc -c < "$md") bytes)"

rm -f "$ROOT/dist/wigo-erp.zip"
cd "$SKILL/.."
zip -q -r -X "$ROOT/dist/wigo-erp.zip" wigo-erp -x '*/.DS_Store'
echo "built: dist/wigo-erp.zip"
unzip -l "$ROOT/dist/wigo-erp.zip"
