#!/bin/sh
# build.sh: builds the skill as people upload it, in dist/:
#   wigo.md                 the skill in one file: SKILL.md (its front matter names it) with its references as
#                           annexes; Claude (claude.ai, Claude Desktop) takes a single .md
#   wigo.zip                the folder wigo/ (SKILL.md and references/) at the top of the archive, for ChatGPT
#   wigo-openai-plugin.zip  the plugin for OpenAI's directory (ChatGPT): openai/plugin.json as plugin.json at the
#                           root, skills/wigo/, assets/icon.png and LICENSE
# It first checks that the three manifests carry the same version and that plugins/wigo/, the folder submitted to
# Claude's plugin directory, holds only the files that directory accepts. Changes nothing else.
# usage: scripts/build.sh          build all three
#        scripts/build.sh help     this text; changes nothing
set -eu
case "${1:-}" in
  help|-h|--help) sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) echo "unknown argument: $1 (scripts/build.sh help)" >&2; exit 2 ;;
esac
command -v zip >/dev/null 2>&1 || { echo "zip is not installed" >&2; exit 1; }
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PLUGIN="$ROOT/plugins/wigo"
SKILL="$PLUGIN/skills/wigo"

# one version everywhere: Claude's manifest, OpenAI's manifest and the skill's front matter
v_claude=$(sed -n 's/^  "version": "\(.*\)",$/\1/p' "$PLUGIN/.claude-plugin/plugin.json")
v_openai=$(sed -n 's/^  "version": "\(.*\)",$/\1/p' "$ROOT/openai/plugin.json")
v_skill=$(sed -n 's/^  version: "\(.*\)"$/\1/p' "$SKILL/SKILL.md")
if [ -z "$v_claude" ] || [ "$v_claude" != "$v_openai" ] || [ "$v_claude" != "$v_skill" ]; then
  echo "the versions differ: plugins/wigo/.claude-plugin/plugin.json '$v_claude', openai/plugin.json '$v_openai'," \
       "plugins/wigo/skills/wigo/SKILL.md '$v_skill'" >&2
  exit 1
fi
echo "version: $v_claude"

# Claude's plugin directory refuses scripts, programs and other restricted files from an organization that isn't
# Verified, so the folder submitted to it holds only the manifest, the icon, the skill's .md files, a README and the
# LICENSE; build tools such as this script stay outside it.
other=$(cd "$PLUGIN" && find . -type f ! -path './.claude-plugin/plugin.json' ! -path './.claude-plugin/icon.png' \
  ! -path './README.md' ! -path './LICENSE' ! -path './skills/*.md' ! -name .DS_Store)
if [ -n "$other" ]; then
  echo "plugins/wigo/ holds files Claude's plugin directory may refuse; move them out of it:" $other >&2
  exit 1
fi
mkdir -p "$ROOT/dist"

# one file: the skill, its links to the references pointing at the annexes, then each reference under its own title
md="$ROOT/dist/wigo.md"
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
echo "built: dist/wigo.md ($(wc -c < "$md") bytes)"

rm -f "$ROOT/dist/wigo.zip"
(cd "$SKILL/.." && zip -q -r -X "$ROOT/dist/wigo.zip" wigo -x '*/.DS_Store')
echo "built: dist/wigo.zip"
unzip -l "$ROOT/dist/wigo.zip"

# the plugin for OpenAI's directory: its own manifest at the root, the skill, the icon its manifest names
oa="$ROOT/dist/openai-plugin"
rm -rf "$oa" "$ROOT/dist/wigo-openai-plugin.zip"
mkdir -p "$oa/skills" "$oa/assets"
cp "$ROOT/openai/plugin.json" "$oa/plugin.json"
cp -R "$SKILL" "$oa/skills/wigo"
cp "$PLUGIN/.claude-plugin/icon.png" "$oa/assets/icon.png"
cp "$ROOT/LICENSE" "$oa/LICENSE"
(cd "$oa" && zip -q -r -X "$ROOT/dist/wigo-openai-plugin.zip" . -x '*.DS_Store')
rm -rf "$oa"
echo "built: dist/wigo-openai-plugin.zip"
unzip -l "$ROOT/dist/wigo-openai-plugin.zip"
