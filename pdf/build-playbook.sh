#!/usr/bin/env bash
# Build the manual, the combined A4 sheets, and the playbook (manual + sheets).
# Runs on GitHub Actions (.github/workflows/playbook.yml). Needs pandoc >= 3, typst, poppler-utils.
set -euo pipefail
cd "$(dirname "$0")/.."

# Print order. A sheet missing from this list fails the build.
SHEETS=(
  us-vs-euro-sizes eurobox-sizes us-tote-sizes euro-pallet-fit
  shelving-standard-sizes shelving-sizes shelf-load-ratings
  parts-bin-sizes huliot-work-bins tilt-bins wall-parts-drawers bins-in-use zip-bag-sizes
  trolleys-and-dollies castors-and-wheels manual-handling-limits straps-and-handling-marks
  pegboard-dimensions pegboard-standards
)

for f in printouts/*.pdf; do
  s=$(basename "$f" .pdf)
  [ "$s" = reference-printables ] && continue
  [[ " ${SHEETS[*]} " == *" $s "* ]] || { echo "error: $s is not in SHEETS" >&2; exit 1; }
done

pdf/build.sh en
FILES=(); for s in "${SHEETS[@]}"; do FILES+=("printouts/$s.pdf"); done
pdfunite "${FILES[@]}" printouts/reference-printables.pdf
pdfunite pdf/warehouse-apartment.en.pdf printouts/reference-printables.pdf pdf/warehouse-playbook.pdf

pages() { pdfinfo "$1" | awk '/^Pages/{print $2}'; }
m=$(pages pdf/warehouse-apartment.en.pdf); r=$(pages printouts/reference-printables.pdf); p=$(pages pdf/warehouse-playbook.pdf)
echo "manual $m + sheets $r = playbook $p pages"
[ "$r" -eq "${#SHEETS[@]}" ] && [ "$p" -eq $((m + r)) ] || { echo "error: page counts don't add up" >&2; exit 1; }
