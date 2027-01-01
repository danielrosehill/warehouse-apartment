# Printouts: one-page A4 reference sheets

Single-sided A4 sheets to print and pin up next to the storage they describe. Each must fit on exactly one A4 page.

| Sheet | PDF | Source | What it covers |
|---|---|---|---|
| Pegboard: European vs US | [`pegboard-standards.pdf`](pegboard-standards.pdf) | [`src/pegboard-standards.html`](src/pegboard-standards.html) | Hole shape, size and pitch of the European 38 mm square-hole panel and the US 1 in round-hole pegboard; actual-size gauges; how standard hooks and holders mount on each |
| Pegboard dimensions | [`pegboard-dimensions.pdf`](pegboard-dimensions.pdf) | [`src/pegboard-dimensions.html`](src/pegboard-dimensions.html) | Simplified version of the pegboard sheet: grid and hook dimensions only, larger type, same actual-size gauges (2026-12-18) |
| Eurobox sizes | [`eurobox-sizes.pdf`](eurobox-sizes.pdf) | [`src/eurobox-sizes.html`](src/eurobox-sizes.html) | The 600 × 400 footprint family, outer/inner dimensions, pallet counts, heights, Israeli L-W-H shop codes |
| Huliot WORK bins | [`huliot-work-bins.pdf`](huliot-work-bins.pdf) | none (HTML source not kept) | Sizes XL and #1–#4 of the Huliot/Logistiplast WORK picking bins, with part numbers and W × D × H in cm |
| Euro pallets and boxes | [`euro-pallet-fit.pdf`](euro-pallet-fit.pdf) | [`src/euro-pallet-fit.html`](src/euro-pallet-fit.html) | Euro pallet facts, how Euroboxes tile it, boxes per pallet by height, loading rules |
| Shelving | [`shelving-sizes.pdf`](shelving-sizes.pdf) | [`src/shelving-sizes.html`](src/shelving-sizes.html) | Industrial and boltless shelving: depth, bay width, shelf spacing and types, matched to Euroboxes |
| Tilt-forward bins | [`tilt-bins.pdf`](tilt-bins.pdf) | [`src/tilt-bins.html`](src/tilt-bins.html) | 60 cm wide units (רב תא), 2 to 9 across: dimensions, uses, mounting |
| Wall parts drawers | [`wall-parts-drawers.pdf`](wall-parts-drawers.pdf) | [`src/wall-parts-drawers.html`](src/wall-parts-drawers.html) | Drawer sizes, common layouts from 16 to 64 drawers, uses, mounting |
| Bins in use | [`bins-in-use.pdf`](bins-in-use.pdf) | [`src/bins-in-use.html`](src/bins-in-use.html) | Annotated photos: clinic, hospital ward, home |
| Zip-lock bags | [`zip-bag-sizes.pdf`](zip-bag-sizes.pdf) | [`src/zip-bag-sizes.html`](src/zip-bag-sizes.html) | What each bag size holds and the thickness to buy |
| US industrial totes | [`us-tote-sizes.pdf`](us-tote-sizes.pdf) | [`src/us-tote-sizes.html`](src/us-tote-sizes.html) | Attached-lid, straight-wall and nest-and-stack footprints, ratings, pallet fit |
| US vs Euro sizes | [`us-vs-euro-sizes.pdf`](us-vs-euro-sizes.pdf) | [`src/us-vs-euro-sizes.html`](src/us-vs-euro-sizes.html) | One chart: pallets, boxes, shelving, and what crosses over |
| Parts bins | [`parts-bin-sizes.pdf`](parts-bin-sizes.pdf) | [`src/parts-bin-sizes.html`](src/parts-bin-sizes.html) | AkroBins, SSI Schäfer LF, sizes 1 to 5, nearest matches |
| Standard shelving sizes | [`shelving-standard-sizes.pdf`](shelving-standard-sizes.pdf) | [`src/shelving-standard-sizes.html`](src/shelving-standard-sizes.html) | US and European depths, widths, heights, pallet racking, standards |
| Shelf load ratings | [`shelf-load-ratings.pdf`](shelf-load-ratings.pdf) | [`src/shelf-load-ratings.html`](src/shelf-load-ratings.html) | Typical ratings, span effect, reading the plate, anchoring ratios |
| Trolleys and dollies | [`trolleys-and-dollies.pdf`](trolleys-and-dollies.pdf) | [`src/trolleys-and-dollies.html`](src/trolleys-and-dollies.html) | 22 types with size, rating and use |
| Castors and wheels | [`castors-and-wheels.pdf`](castors-and-wheels.pdf) | [`src/castors-and-wheels.html`](src/castors-and-wheels.html) | Sizing rule, load by diameter, floors, layout |
| Lifting, pushing, pulling | [`manual-handling-limits.pdf`](manual-handling-limits.pdf) | [`src/manual-handling-limits.html`](src/manual-handling-limits.html) | HSE, NIOSH and ISO guide figures |
| Straps and handling marks | [`straps-and-handling-marks.pdf`](straps-and-handling-marks.pdf) | [`src/straps-and-handling-marks.html`](src/straps-and-handling-marks.html) | LC, STF, WLL; ISO 780 marks; equipment standards |

**All sheets in one file:** [`reference-printables.pdf`](reference-printables.pdf). It and the full playbook are built on GitHub Actions; the order is set in [`../pdf/build-playbook.sh`](../pdf/build-playbook.sh). See the repo skill [`update-playbook`](../.claude/skills/update-playbook/SKILL.md).

## Rendering

The sheets are plain HTML + `src/common.css`, printed to PDF with headless Chrome (a page render, not a build):

```bash
printouts/render.sh eurobox-sizes      # named sheets; no name = all. Fails if a sheet is not one page
```

The gauges on the pegboard sheet are drawn in real millimetres. Print at 100 % ("actual size"), not "fit to page", or they won't match a board.

## Provenance

- Facts come from the chapters [`docs/backing-systems.md`](../docs/backing-systems.md) and [`docs/euroboxes.md`](../docs/euroboxes.md), and from the companion repo [Bin-Storage-Systems-Research](https://github.com/danielrosehill/Bin-Storage-Systems-Research) (`mounting-patterns.md`, `pegboard-sourcing.md`, `totes-pallets-and-bin-sizes.md`).
- Pegboard accessory mounting was checked on 2026-12-18. **Confirmed:** Dringenberg base plates 20 × 60 mm (single) and 60 × 60 mm (double), Ø 6 mm hooks 50/75/100/150 mm, Ø 4 mm pins, retaining clips supplied ([Dringenberg PDF](https://dringenberg.com/fileadmin/user_upload/images/produkte/Lochplattensystem/07082023_Lochplattensystem.pdf)); US hook wire gauges by board thickness ([designingidea.com](https://designingidea.com/types-of-pegboard-hooks)); Triton DuraHook lock screw ([Lowe's listing](https://www.lowes.com/pd/-/5013497923)); Wall Control slotted engagement ([wallcontrol.com](https://www.wallcontrol.com/pegboard-hooks)). **Inferred (marked ~ on the sheet):** exact tab geometry on both systems, US plastic peg locks, Kappes form-fit locking.
- The Huliot sheet was made on 2026-12-15 from the maker's listed dimensions and copied here unchanged.
- Sheets added 2026-12-19. **Confirmed on seller or maker pages:** Huliot רב תא dimensions ([metav](https://www.metav.co.il/), [aspaka](https://www.aspaka.co.il/), [lev-hamisrad](https://www.lev-hamisrad.co.il/); lev-hamisrad swaps the "unit" and "bin" rows), Akro-Mils cabinets and drawers ([data sheet](https://akro-mils.com/wp-content/uploads/dlm_uploads/2024/12/Plastic-Cabinets-SS-industrial.pdf)), EPAL 1 pallet ([EPAL](https://www.epal-pallets.org/eu-en/load-carriers/epal-euro-pallet)). **Estimate, not measured:** tilt-bin keyholes 3 cm in from each end (54 cm apart); no maker page gives it. **Arithmetic:** boxes per pallet and stack heights. **Judgement:** all suggested uses and bag thicknesses (the 0.2 mm default is from the owner's experience).
- The photos in "Bins in use" are cropped so no place, person or code shows, and carry no metadata.
- Nine sheets added 2027-01-01 (US totes to straps). Sources, and what is unconfirmed, are in [`docs/reference-sheets.md`](../docs/reference-sheets.md).
