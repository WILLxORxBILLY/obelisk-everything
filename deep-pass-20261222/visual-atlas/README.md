# Obelisk visual atlas

Agent-written. Pictures of the Obelisk deep pass and its joint primitive-closure audit. Every mark opens the exact words it stands on.

**Open `index.html` in a browser.** It works from the folder, with no server and no network.

## The views
| Page | What it shows |
|---|---|
| `index.html` | The verdict, the four obligations, the views, the key, and what it was all built from |
| `claims.html` | The claim graph, in 3D and as a plate. What rests on what. Withdraw a premise and see which claims lose it |
| `plates/` | Print sheets as SVG and PDF, A0 width, with a key and a title block |

More views are planned in `ROADMAP.md`. Changes are in `CHANGELOG.md`.

## How to read it
- **Shape and colour** say what kind of claim it is: derived under its premises, supplied, countermodel, price, open, control.
- **The ring** says who checked it. A full ring: rechecked here. A half ring: rechecked here in part. No ring: reported, which means read and quoted.
- **Supplied premises are hollow and dashed.** Nothing forces them, and nobody adopted them.
- **A triangle with a number** marks a claim that later editions changed. Its panel shows the old text beside the new, and the audit findings that name it.
- **Reading rounds are collection metadata.** There is no clock in Obelisk, and no view draws time as part of the theory.

## How it is built
```
python3 tools/build.py   # data, layout, print plates, stills
python3 tools/check.py   # counts, quotes, roles, history, colours, pages, privacy, and a self-test that plants faults; writes CHECKS.log
```
- `tools/build_data.py` reads `../joint-audit-20270101/dag.json`, the reader records, the pins and the audit text. It keeps them word for word.
- `tools/layout_claims.py` places the claims and routes the wires. Fixed seeds, so the same data gives the same plate.
- `tools/claims_notes.json` holds my short labels, and how far each claim was rechecked here. A new claim without an entry fails the check.
- `tools/kit/` is the source of the 3D kit. `tools/kit/build.sh NODE_DIR` bundles it with three.js into `assets/kit.js`.
- `tools/fonts.py` and `tools/vendor_katex.py` make the font and formula files. Their licences are in `assets/licences/`.

Building the pictures needs Node and Chromium with Playwright. Opening the pages needs neither.

## Limits
- The atlas shows the record. It adds no mathematics and raises no evidence role.
- The short labels are mine. The full label of `dag.json`, with its conditions, is always in the tooltip, the panel, the table and the print plate.
- The links to source lines go to GitHub, so they need a connection and access to this repository.
