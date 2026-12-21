#!/bin/bash
# check.sh: the design system is consistent. Run from the repo root (CI and locally).
#   1. tokens.json and the icon set are valid JSON
#   2. every component folder has a preview.html, and a README.md (the cover page has none)
#   3. every component is listed in README.md
#   4. previews load nothing from the internet except the two web fonts
set -uo pipefail
fail=0
bad() { echo "check: $*" >&2; fail=1; }

jq -e . tokens.json assets/Icons/icons.json >/dev/null || bad "tokens.json or assets/Icons/icons.json is not valid JSON"

for d in components/*/; do
  n=$(basename "$d")
  [[ -f $d/preview.html ]] || bad "$n: preview.html is missing"
  [[ $n == Cover || -f $d/README.md ]] || bad "$n: README.md is missing"
  [[ $n == Cover ]] || grep -q -F "components/$n" README.md || bad "$n: not listed in README.md"
done

ext=$(grep -rnoE "(src|href)=\"https?://[^\"]+|url\(['\"]?https?://[^)]+|@import[^;]*https?://[^;]*" components \
  | grep -v -E 'https://fonts\.(googleapis|gstatic)\.com/' || true)
[[ -z $ext ]] || { bad "a preview loads something from the internet:"; echo "$ext" | cut -c1-140 >&2; }

(( fail )) && exit 1
echo "check: ok"
