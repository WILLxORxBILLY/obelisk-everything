# Obelisk visual atlas

Agent-written. Pictures of the Obelisk deep pass and its joint primitive-closure audit. Every mark opens the exact words it stands on.

**Open `index.html` in a browser.** It works from the folder, with no server and no network.

## The rule for every picture
Billy, 1 January 2027: "ALL COLORS AND REPRESENTATIONS MUST HAVE MATHEMATICAL OR LOGICAL MEANING AND CLEANLY MAP"

`tools/encodings.json` is the contract. It lists every colour and every mark of every view, the fact each one stands for, and how it maps. The styles, the key on the pages and the checks all read this one file. Three tests run by script:
- **Nothing invented.** A change that means nothing, such as the order of rows in a file, leaves the picture the same.
- **Nothing hidden.** Two different facts never look the same.
- **Same shape.** An operation on the facts matches an operation on the picture. Opposite facts have opposite colours. Minus one swaps white and black.

## The views
| Page | What it shows |
|---|---|
| `index.html` | The verdict, the four obligations, the views, the key, and what it was all built from |
| `claims.html` | The claim graph, in 3D and as a plate. What rests on what. Withdraw a premise and see which claims lose it |
| `twins.html` | Twin worlds. For each of the four obligations, two worlds with the same face and a different inside, and what it takes to tell them apart |
| `shares.html` | What the order of acts does to the shares. The same acts in five supplied orders, as lines in a tetrahedron. Ask for shares of your own |
| `lanes.html` | Who read whom before writing. Every lane is a thread, and a table holds the same facts. Choose a commit and see its past. Choose two and see what they share |
| `algebra.html` | Five objects you can work by hand: the cover, the sixteen ways two contacts can meet, the quarter turns, the half twist, the odd ring |
| `models/` | The same five objects as GLB, STEP and STL |
| `plates/` | Print sheets as SVG and PDF, with a key and a title block |

More views are planned in `ROADMAP.md`. Changes are in `CHANGELOG.md`.

## How to read it
**Claims**
- **Colour** is one linear map. Two questions are asked of a claim: does it come out of a proof, or is it put in? Is it shown not to be forced, or not settled? Each answer moves the colour one equal step. So *derived* and *supplied* are opposite colours, *countermodel* and *open* are opposite colours, *price* is *derived* plus *countermodel*, and *control* is grey. Nothing else has a colour.
- **Place** is computed from the facts. Column: the obligation. Height: the storey, then the support level. In a box: role, then round, then name.
- **The ring** says how much was rechecked here: a whole ring, half a ring, or none. None means reported: read and quoted.
- **Supplied premises are hollow and dashed.** Nothing forces them, and nobody adopted them.
- **Lines** show how tight a tie is by how much of the line is drawn. A mark at one end means that the relation has a direction.
- **A triangle with a number** marks a claim that later editions changed. Its panel shows the old text beside the new, and the audit findings that name it.
- **Reading rounds are collection metadata.** There is no clock in Obelisk, and no view draws time as part of the theory.

**Twins**
- **The face of a box is what can be read.** It is computed from the world behind it. Both faces come out the same, down to the pixel.
- **The inside is the fact that the face does not show.** Turn the boxes to see it.
- **A dashed amber frame is an addition.** It is supplied. A reading makes the faces differ. A rule leaves only one of the worlds.

**Shares**
- **A point in a tetrahedron is four shares.** Each corner means that all things give one answer. The map is linear, so a mix of shares is the same mix of places.
- **A line is one order of the acts.** It is followed by the number of things. There is no clock.
- **Dashed amber corners are a target.** It is supplied, and the order that reaches it is built for it.
- **Pale means later than the chosen number of things.** Move the slider to follow a run.

**Reading**
- **A commit's hash cannot be known before the commit exists.** So a lane that writes down another lane's hash came after it. That gives an order with no clock.
- **Height is the number of hand-overs** from lane to lane in the longest chain that leads to a commit.
- **The dark part of a thread** lies in the past of the chosen commit, and so does everything under the edge line.
- **In the table**, the height of a fill is the share of a lane that the reader had. The darkness says how direct the record is.
- **Two commits are independent** only if neither is in the past of the other and the two pasts share nothing. No two lanes pass this test.

**Algebra**
- **White is +1, black is −1, grey has no sign.** A sign always names its reference.
- **A black rod** joins two things that are other. **A bar with two beads** is one signed act with its two literal acts. **A coin** is the sign of going round a loop once.
- **Each object stands on a dashed amber frame**, because its premises are supplied.
- What is *free* in a drawing, because it carries no fact, is listed in the panel of each object.

## How it is built
```
python3 tools/build.py   # data, algebra, layout, print plates, stills
python3 tools/check.py   # counts, quotes, roles, history, places, colours, algebra, CAD files, pages, privacy, and a self-test that plants faults; writes CHECKS.log
```
- `tools/build_data.py` reads `../joint-audit-20270101/dag.json`, the reader records, the pins and the audit text. It keeps them word for word.
- `tools/layout_claims.py` computes the place of every claim and routes the wires. The same data gives the same plate, in any order.
- `tools/claims_notes.json` holds my short labels, and how far each claim was rechecked here. A new claim without an entry fails the check.
- `tools/twins.py` computes the twin worlds from the models in the sources. `tools/twins_notes.json` holds their texts, terms and additions.
- `tools/shares.py` computes the five orders with exact integers, and the table of how far a rule must look back. `tools/shares_notes.json` holds their texts and terms.
- `tools/scan_lanes.py GIT_DIR` reads the lanes' own git history and writes two tables, `data/lanes-commits.tsv` and `data/lanes-reading.tsv`. It needs a clone that holds the lanes' branches, and it runs only when the pin list changes. `tools/build_lanes.py` computes the rest from the two tables.
- `tools/lanes_notes.json` says which session writes for which lane, and holds my reading of each place where a lane names a file but no commit.
- `tools/algebra.py` computes the five objects exactly, with integers, and writes one geometry file. `tools/algebra_notes.json` holds their texts, conditions and sources.
- `tools/palette.py --write` computes the colours from the contract and writes them into the style sheet.
- `tools/kit/` is the source of the 3D kit. `tools/kit/build.sh NODE_DIR` bundles it with three.js into `assets/kit.js`.
- `tools/fonts.py` and `tools/vendor_katex.py` make the font and formula files. Their licences are in `assets/licences/`.

Two steps need extra Python packages (`tools/requirements.txt`) and run only when the geometry changes:
```
python tools/models.py                                             # CAD files, 4 seconds
python tools/render_cycles.py stills algebra light 56 1680         # path-traced picture, about a minute; the same with dark
```
The checks fail if a CAD file or a picture is older than the geometry.

To look up every place of reading again in git, set `ATLAS_LANES_GIT` to the clone before you run the checks.

Building the pictures needs Node and Chromium with Playwright. Opening the pages needs neither.

## Limits
- The atlas shows the record. It adds no mathematics and raises no evidence role. What `tools/algebra.py` computes again checks the pictures, not the claims.
- The short labels are mine. The full label of `dag.json`, with its conditions, is always in the tooltip, the panel, the table and the print plate.
- The record of reading shows what a lane names. It does not show how closely something was read, or what was read and never named. Files over 1 MB were not searched.
- The links to source lines go to GitHub, so they need a connection and access to this repository.
