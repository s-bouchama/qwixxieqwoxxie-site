#!/usr/bin/env bash
# Fill __EMAIL__ and __STAND__ in all pages; refuses to finish while placeholders remain.
set -euo pipefail
cd "$(dirname "$0")/.."

EMAIL="${1:?Usage: $0 <kontakt-email>}"
[[ "$EMAIL" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ ]] || { echo "Not an e-mail: $EMAIL" >&2; exit 1; }

MONTHS=(Januar Februar März April Mai Juni Juli August September Oktober November Dezember)
STAND="$(date +%-d). ${MONTHS[$(( $(date +%-m) - 1 ))]} $(date +%Y)"

find . -name '*.html' -not -path './.git/*' -print0 | while IFS= read -r -d '' f; do
  sed -i '' -e "s|__EMAIL__|$EMAIL|g" -e "s|__STAND__|$STAND|g" "$f"
done

if grep -rn --include='*.html' -e '__EMAIL__' -e '__STAND__' .; then
  echo "Placeholders left" >&2
  exit 1
fi
echo "Filled: $EMAIL, Stand $STAND"
