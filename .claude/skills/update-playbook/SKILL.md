---
name: update-playbook
description: Update the logistics reference (Warehouse Apartment) and rebuild the full playbook PDF, the manual plus every A4 reference sheet in one file. Use on "update the playbook", "rebuild the logistics PDF", "add a reference sheet", "export the whole logistics reference as a PDF".
---

# Update the playbook

Output: `pdf/warehouse-playbook.pdf` = `pdf/warehouse-apartment.en.pdf` (all chapters) + `printouts/reference-printables.pdf` (all A4 sheets).
Never build the manual on the laptop; GitHub Actions does it.

1. **Sync.** `git pull`. Read `CLAUDE.md` for the scope rule (standards-based products only).
2. **Change content, if asked.**
   - Chapter: edit `docs/*.md`. A new chapter goes in `DOCS` in `pdf/build.sh`, in `README.md` and in `docs/README.md`. Keep `reference-sheets.md` last.
   - Sheet: edit or add `printouts/src/<name>.html` (copy an existing one; styles in `common.css`), then `printouts/render.sh <name>`. It fails unless the sheet is one page. Look at the result: `pdftoppm -r 80 -png -singlefile <name>.pdf /tmp/<name>`. A new sheet goes in `SHEETS` in `pdf/build-playbook.sh`, in `printouts/README.md` and in the list in `docs/reference-sheets.md`.
   - Figures: give each a source in `docs/reference-sheets.md`. Mark retailer-only figures with * on the sheet. Update the date in the footer.
   - Photos: redact first (`photos/README.md`), then zoom in on every label. The detector misses small, dark or angled codes.
3. **Push,** then build:
   ```bash
   gh workflow run playbook.yml && sleep 5
   gh run watch "$(gh run list --workflow playbook.yml -L1 --json databaseId -q '.[0].databaseId')" --exit-status
   git pull
   ```
4. **Check the PDF itself:** `pdfinfo pdf/warehouse-playbook.pdf`, and look at the contents page, any changed chapter and any changed sheet. A green run is not enough.
5. **Report** the page count and the link: https://github.com/danielrosehill/warehouse-apartment/blob/master/pdf/warehouse-playbook.pdf
