# Printouts: one-page A4 reference sheets

Single-sided A4 sheets to print and pin up next to the storage they describe. Each must fit on exactly one A4 page.

| Sheet | PDF | Source | What it covers |
|---|---|---|---|
| Pegboard: European vs US | [`pegboard-standards.pdf`](pegboard-standards.pdf) | [`src/pegboard-standards.html`](src/pegboard-standards.html) | Hole shape, size and pitch of the European 38 mm square-hole panel and the US 1 in round-hole pegboard; actual-size gauges; how standard hooks and holders mount on each |
| Pegboard dimensions | [`pegboard-dimensions.pdf`](pegboard-dimensions.pdf) | [`src/pegboard-dimensions.html`](src/pegboard-dimensions.html) | Simplified version of the pegboard sheet: grid and hook dimensions only, larger type, same actual-size gauges (2026-12-18) |
| Eurobox sizes | [`eurobox-sizes.pdf`](eurobox-sizes.pdf) | [`src/eurobox-sizes.html`](src/eurobox-sizes.html) | The 600 × 400 footprint family, outer/inner dimensions, pallet counts, heights, Israeli L-W-H shop codes |
| Huliot WORK bins | [`huliot-work-bins.pdf`](huliot-work-bins.pdf) | none (HTML source not kept) | Sizes XL and #1–#4 of the Huliot/Logistiplast WORK picking bins, with part numbers and W × D × H in cm |

## Rendering

The sheets are plain HTML + `src/common.css`, printed to PDF with headless Chrome (a page render, not a build):

```bash
cd printouts
google-chrome --headless=new --no-pdf-header-footer \
  --print-to-pdf=eurobox-sizes.pdf "file://$PWD/src/eurobox-sizes.html"
pdfinfo eurobox-sizes.pdf | grep Pages   # must say 1
```

The gauges on the pegboard sheet are drawn in real millimetres. Print at 100 % ("actual size"), not "fit to page", or they won't match a board.

## Provenance

- Facts come from the chapters [`docs/backing-systems.md`](../docs/backing-systems.md) and [`docs/euroboxes.md`](../docs/euroboxes.md), and from the companion repo [Bin-Storage-Systems-Research](https://github.com/danielrosehill/Bin-Storage-Systems-Research) (`mounting-patterns.md`, `pegboard-sourcing.md`, `totes-pallets-and-bin-sizes.md`).
- Pegboard accessory mounting was checked on 2026-12-18. **Confirmed:** Dringenberg base plates 20 × 60 mm (single) and 60 × 60 mm (double), Ø 6 mm hooks 50/75/100/150 mm, Ø 4 mm pins, retaining clips supplied ([Dringenberg PDF](https://dringenberg.com/fileadmin/user_upload/images/produkte/Lochplattensystem/07082023_Lochplattensystem.pdf)); US hook wire gauges by board thickness ([designingidea.com](https://designingidea.com/types-of-pegboard-hooks)); Triton DuraHook lock screw ([Lowe's listing](https://www.lowes.com/pd/-/5013497923)); Wall Control slotted engagement ([wallcontrol.com](https://www.wallcontrol.com/pegboard-hooks)). **Inferred (marked ~ on the sheet):** exact tab geometry on both systems, US plastic peg locks, Kappes form-fit locking.
- The Huliot sheet was made on 2026-12-15 from the maker's listed dimensions and copied here unchanged.
