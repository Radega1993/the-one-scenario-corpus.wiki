#!/bin/bash
# Publish wiki content to GitHub Wiki
# Usage: ./publish-wiki.sh <wiki-repo-path>
#   wiki-repo-path: path to the cloned .wiki repo (e.g. ../the-one-scenario-corpus.wiki)
#   If omitted, copies to ./wiki-out/ for inspection

set -e
WIKI_ROOT="${1:-./wiki-out}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR"

echo "Publishing wiki from $SOURCE to $WIKI_ROOT"

mkdir -p "$WIKI_ROOT"
cd "$WIKI_ROOT"

# Top-level pages (flatten)
for d in 01-home 02-guide 03-reference 04-results 05-corpus; do
  for f in "$SOURCE/$d"/*.md; do
    [ -f "$f" ] && cp "$f" . && echo "  $d/$(basename "$f") -> $(basename "$f")"
  done
done

# Scenario pages (preserve structure for child-page links)
if [ -d "$SOURCE/05-corpus/scenarios-en" ]; then
  rm -rf scenarios-en
  cp -r "$SOURCE/05-corpus/scenarios-en" .
  echo "  scenarios-en/ -> scenarios-en/"
fi
if [ -d "$SOURCE/05-corpus/scenarios-es" ]; then
  rm -rf scenarios-es
  cp -r "$SOURCE/05-corpus/scenarios-es" .
  echo "  scenarios-es/ -> scenarios-es/"
fi

echo "Done. Scenario links (e.g. scenarios-en/urban/U1_CBD_Commuting_HelsinkiMedium) will work if the wiki repo has this structure."
