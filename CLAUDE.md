# CLAUDE.md

Public field manual: a home storage and moving system built on industrial logistics standards. Chapters in `docs/`, PDF edition built from the list in `pdf/build.sh` (add new chapters there; don't build locally).

## Scope rule (from the owner, 2026-12-18)

- Cover only products built to a standard: a formal one (EN/ISO/EIA), a convention shared across an industry's makers (Eurobox 600 × 400 footprint, the 38 mm square-hole tool-panel grid, US 1 in pegboard), or a professional manufacturer's documented system.
- Out of scope: IKEA and other consumer or hobbyist products with one-off dimensions (DIY-store own brands, garage-organiser ranges, 3D-printed systems). Don't recommend or document them as options.
- Consumer storage may appear only as the contrast case the system replaces (e.g. the cost-of-ownership comparison), not as a component.
- Say where an ecosystem falls short (e.g. hooks not crossing brands), but frame it against consumer storage's lack of any compatibility promise.

## Updating the playbook

"Update the playbook" or "rebuild the PDF" means the skill `.claude/skills/update-playbook/SKILL.md`. PDFs are built by the `playbook.yml` workflow, not on the laptop; only single A4 sheets are rendered locally (`printouts/render.sh`).

## Research conventions

- Mark facts confirmed (maker or retailer page seen) vs uncertain/inferred; cite source URLs in the chapter's Sources section.
- Use absolute dates for research status lines.
