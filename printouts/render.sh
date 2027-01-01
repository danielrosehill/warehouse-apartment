#!/usr/bin/env bash
# Render A4 reference sheets from src/*.html to PDF and fail if one is not exactly one page.
#   printouts/render.sh                 # every sheet that has an HTML source
#   printouts/render.sh us-tote-sizes   # just the named sheet(s)
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-google-chrome}"
if [ $# -eq 0 ]; then set -- $(cd src && ls ./*.html | sed 's|^\./||;s|\.html$||'); fi
bad=0
for s in "$@"; do
  "$CHROME" --headless=new --no-pdf-header-footer --print-to-pdf="$s.pdf" "file://$PWD/src/$s.html" 2>/dev/null
  n=$(pdfinfo "$s.pdf" | awk '/^Pages/{print $2}')
  echo "$s: $n page(s)"
  [ "$n" = 1 ] || bad=1
done
exit $bad
