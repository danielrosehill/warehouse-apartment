# photos/

Photos of the system — sourcing, the storage wall, picking bins, moving equipment,
and moving day — organized by theme. **Redacted and metadata-stripped:** inventory
QR codes (which resolve to a private host) are covered or blurred beyond reading, and EXIF/GPS is removed.

| Folder | What's in it |
|--------|--------------|
| [`sourcing/`](sourcing/) | The box supplier's yard, the shelving supplier's warehouse, pallet deliveries |
| [`storage-system/`](storage-system/) | The storage wall, labelled Euroboxes, attached-lid containers, shelving, bin contents |
| [`picking-bins/`](picking-bins/) | Open-front picking bins and wall hardware bins |
| [`parts-drawers/`](parts-drawers/) | Wall cabinets of 64 small drawers, and single drawers open |
| [`consumables/`](consumables/) | Kitchen paper, cleaning, laundry and snacks in bins |
| [`moving-equipment/`](moving-equipment/) | Hand trucks, dollies, carts, labelling tools |
| [`moving-day/`](moving-day/) | Palletized/strapped loads, car loads, the lift |
| [`extras/`](extras/) | Odds and ends |
| [`inbox-eubox-highlights/`](inbox-eubox-highlights/) | Unfiled highlights drop — hand-redacted JPEGs awaiting sorting into the folders above |

These are the full-resolution WebP set. Downscaled JPEG copies of the ones embedded
inline in the manual live in [`../docs/figures/`](../docs/figures/), along with the
generated `composite-*.jpg` strips used on the README — see
[`../tools/make_composites.sh`](../tools/make_composites.sh).

## Adding new photos

1. Put originals in `photos/raw/` (git-ignored — never commit unredacted photos).
2. Run the [QR Redaction Pipeline](https://github.com/danielrosehill/QR-Redaction-Pipeline). It blurs every code, re-scans the saved files and drops metadata:
   ```bash
   modal run ../QR-Redaction-Pipeline/scripts/redact_modal.py --indir photos/raw --outdir photos/redacted   # path to your clone
   ```
3. **Check `photos/redacted/` by eye.** A code no detector noticed is not caught.
4. Strip metadata as a backstop: `exiftool -all= -overwrite_original -r photos/redacted`.
5. File the result into the theme folder above with a descriptive name; commit only
   redacted images. An older solid-fill script is in
   [`../tools/`](../tools/).

## Filing out of the inbox

The filed set is WebP; the inbox is camera JPEG. To move one across:

```bash
magick photos/inbox-eubox-highlights/IMG<...>.jpg -quality 88 -strip \
  photos/<theme>/<descriptive-name>.webp
rm photos/inbox-eubox-highlights/IMG<...>.jpg
```

Then, if the manual will show it, generate the JPEG display copy into
[`../docs/figures/`](../docs/figures/) as above.
