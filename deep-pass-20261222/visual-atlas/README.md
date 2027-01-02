# Obelisk visual atlas

**Agent-written research notes. No human expert has reviewed them. They make no claim about physics.**

Pictures, statements and proofs for the Obelisk deep pass and its joint primitive-closure audit. Every claim of the graph opens the exact words that it stands on.

**Open `index.html` in a browser.** It works from the folder, with no server and no network.

**For specialists: [RESULTS.md](RESULTS.md)**, also as `results.html` and `plates/results.pdf`. It holds the statements in standard mathematics, complete proofs, what was known before, and what would refute each one. [lean/](lean/README.md) holds formal proofs of most of them. [REVIEW.md](REVIEW.md) lists what 18 AI readers found and what was done. Three of their raw reports are in `reviews/`.

**A second paper: [GAUSSIAN.md](GAUSSIAN.md)**, also as `gaussian.html` and `plates/gaussian.pdf`. It proves sharp bounds, from both sides and with the best constants, for the Rényi-2 genuine multi-entropy of fermionic Gaussian states with any number of modes, and says when each is reached. The deep pass had proved the lower bound for the case that one party is maximally mixed, from a formula that the note proves too. Since version 35 it also proves how much of it a Chern number forces where three parts of an insulator meet, and finds in numbers that a conjectured bound does not hold.

## The rule for every picture
Billy, 1 January 2027: "ALL COLORS AND REPRESENTATIONS MUST HAVE MATHEMATICAL OR LOGICAL MEANING AND CLEANLY MAP"

`tools/encodings.json` is the contract. It lists every colour and every mark of every view, the fact each one stands for, and how it maps. The styles, the key on the pages and the checks all read this one file. Three tests run by script:
- **Nothing invented.** A change that means nothing, such as the order of rows in a file, leaves the picture the same.
- **Nothing hidden.** Two different facts never look the same.
- **Same shape.** An operation on the facts matches an operation on the picture. Opposite facts have opposite colours. Minus one swaps white and black.

## The views
| Page | What it shows |
|---|---|
| `index.html?tour=1` | The reading path for a newcomer: twelve steps, one view and a few sentences each |
| `index.html` | The two primitives, the four questions, what each one adds first, the views, the key, and what it was all built from |
| `results.html` | The results in standard mathematics: definitions, statements, proofs, references, and what Lean, the tests and the referees cover |
| `gaussian.html` | Sharp bounds for the Rényi-2 genuine multi-entropy of fermionic Gaussian states: four definitions and 14 statements with complete proofs, and six figures. Both main bounds are proved in Lean too |
| `papers.html` | The three papers of 19 December, each claim with two verdicts and its source. All states of three single modes as one solid, an insulator on a square cut in three, the 24 states as the middles of 24 edges in four dimensions, and the Bell tables |
| `worlds.html` | Every world with up to six things, all 202. Choose one, let its things act by hand or in rounds, and see where it ends. Each meaning has its place in a cube of 4 by 4 by 4 |
| `claims.html` | The claim graph, in 3D, as a plate, and one claim from close by. What rests on what, and where the record names no support. Withdraw a premise and see which claims lose it |
| `ledger.html` | What each result costs, and who supplied it. Each result of the deep pass stands on a tower of hollow cages, one for each premise that was supplied. Grant or refuse a premise and see what stands |
| `twins.html` | Twin worlds. For each of the four obligations, two models that keep the same rules, with the same face and a different inside, and what it takes to tell them apart |
| `shares.html` | What the order of acts does to the shares. Acts in five supplied orders, as lines in a tetrahedron, and 1,000 simulated runs. Ask for shares of your own |
| `join.html` | The join. Does one contract supply all four obligations? That is open. Every trial on record is one strand between the obligations it joins: whole if the supplies fit, broken if they do not. The middle is empty |
| `lanes.html` | Whose work lay in whose past. A lane is a line of work by AI sessions. A table, and every lane as a thread in 3D. Choose a commit and see its past. Choose two and see what they share |
| `islands.html` | Which quotes are alike. All quotes of all readers as a landscape of columns. Raise the level, and groups stay that say nearly the same. Open one and see who had read whom |
| `corrections.html` | What was corrected. Every document of the deep pass through all its editions, as a block. Open a passage to see its old and its new words, and the finding of the audit that asked for the change |
| `algebra.html` | Eight objects you can work by hand: the cover, the sixteen ways two contacts can meet, the quarter turns, the half twist, the odd ring, all 15,625 sign charts on four marks, the real lap 7, 39, 103, 71, and the cube of contacts that share no mark |
| `models/` | The same eight objects as USDZ, GLB, STEP and STL, the five families of meanings in the cube of places, the verdict as one object, the insulator cut in three, and the four pairs of twin boxes with raised letters |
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
- **Batches are collection metadata.** A batch is what the deep pass collected and read together. There is no clock in Obelisk, and no view draws time as part of the theory.

**Twins**
- **The face of a box is what can be read.** It is computed from the world behind it. Both faces come out the same, down to the pixel.
- **The inside is the fact that the face does not show.** In the turned view the face comes off the box.
- **A dashed amber frame is an addition.** It is supplied. An observation makes the faces differ. A rule rules worlds out.

**Shares**
- **A point in a tetrahedron is four shares.** Each corner means that all things give one answer. The map is linear, so a mix of shares is the same mix of places.
- **A line is one order of the acts.** It is followed by the number of things. There is no clock.
- **Dashed amber corners are a target.** It is supplied, and the order that reaches it is built for it.
- **Pale means later than the chosen number of things.** Move the slider to follow a run.
- **Grey balls and lines are simulated.** A simulation proves nothing, so it has no colour.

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
python3 tools/build.py   # data, algebra, tests of the results, layout, print plates, stills: about a minute
python3 tools/check.py   # counts, quotes, roles, history, places, colours, algebra, CAD files, results, pages, privacy, and a self-test that plants faults: about four minutes; writes CHECKS.log
```
It was built and checked with Python 3.13, Node 22 with Playwright and its Chromium, git 2.43, and `pdftotext` (poppler). The Python steps use the standard library only. The build reads the folders `../joint-audit-20270101`, `../backfill-20261231`, `../audit-20261228`, `../BACKFILL-20261231.md` and the foundations file in `../../1-obl-language`. If the git history is not there, it uses `data/editions.json`. If a step fails, the old data come back. The last line of the log says how many checks could not run, and why.

- `tools/build_data.py` reads `../joint-audit-20270101/dag.json`, the reader records, the pins and the audit text. It keeps them word for word.
- `tools/layout_claims.py` computes the place of every claim and routes the wires. The same data gives the same plate, in any order.
- `tools/claims_notes.json` holds the short labels, and how far each claim was rechecked by the deep pass. `tools/claims_read.tsv` locks each label to the full claim and the role that it was read beside.
- `tools/twins.py` computes the twin worlds from the models in the sources. `tools/twins_notes.json` holds their texts, terms and additions.
- `tools/join.py` takes the trials of the join from `tools/join_notes.json`, looks up each sentence in the deep pass, and stops if one is not there.
- `tools/shares.py` computes the five orders with exact integers, the table of how far a rule must look back, and (with `--lots`) the 1,000 simulated runs in `data/lots.tsv`. `tools/shares_notes.json` holds their texts and terms.
- `tools/results.py` reads RESULTS.md, runs an exact test for each statement, and writes the data of the results page and `references.bib`. `tools/lean_check.py` compiles the Lean files and writes `lean/LEAN.log`.
- `tools/gaussian.py` does the same for GAUSSIAN.md, with exact rational and Gaussian rational numbers, by two routes. `tools/papers.py` computes the exhibits of `papers.html` and finds the words behind each verdict in `candidates-20270101/`; `tools/papers_notes.json` holds the claims in plain words. `tools/insulator.py` computes the insulator cut in three, in double precision.
- `tools/manifest.py` writes [DATA.md](DATA.md), the dictionary of every data file and field, and `MANIFEST.tsv`, the size and sha256 of every file of the atlas. It runs last.
- `tools/islands.py` counts how alike all quotes are, finds the groups at every level, and builds the landscape. It needs the tables of the lanes.
- `tools/corrections.py` follows every passage of every document through the git history, and collects the findings of all audits. Without that history it leaves its data file as it is.
- `tools/scan_lanes.py GIT_DIR` reads the lanes' own git history and writes two tables, `data/lanes-commits.tsv` and `data/lanes-reading.tsv`. It needs a clone that holds the lanes' branches, and it runs only when the pin list changes. `tools/build_lanes.py` computes the rest from the two tables.
- `tools/lanes_notes.json` says which session writes for which lane, and holds an agent's reading of each place where a lane names a file but no commit.
- `tools/verdict.py` builds the first picture of the home page from the claim graph: what carries the verdict, and what the graph leaves without support.
- `tools/algebra.py` computes the eight objects exactly, with integers, and writes one geometry file. `tools/algebra_notes.json` holds their texts, conditions and sources.
- `tools/palette.py --write` computes the colours from the contract and writes them into the style sheet.
- `tools/kit/` is the source of the 3D kit. `tools/kit/build.sh NODE_DIR` bundles it with three.js into `assets/kit.js`.
- `tools/fonts.py`, `tools/fonts_print.py` and `tools/vendor_katex.py` make the font and formula files. The PDFs use fixed weights of the page font, so that they hold no Type 3 font. Their licences are in `assets/licences/`.

Four steps need extra Python packages (`tools/requirements.txt`) and run only when what they make changes:
```
python tools/insulator.py                                          # the insulator cut in three, six minutes
python tools/models.py                                             # CAD files, 6 seconds
python tools/usdz.py                                               # all objects as USDZ, for a Mac or an iPhone; after models.py
python tools/render_cycles.py stills algebra light 56 1680         # path-traced picture, about a minute; the same with dark, and with verdict, families and insulator
```
The checks fail if a CAD file, a plate or a picture is older than what it was made from.

To look up every place of reading again in git, set `ATLAS_LANES_GIT` to the clone before you run the checks.

Building the pictures needs Node and Chromium with Playwright. Opening the pages needs neither.

## Limits
- The pictures show the record. They raise no evidence role. What the tools compute again for a picture checks the picture, not the claim.
- RESULTS.md does add mathematics: new proofs, the converse in Theorem 5, and Proposition 13. It says so at each place.
- The short labels are agent-written. The full label of `dag.json`, with its conditions, is always in the tooltip, the panel, the table and the print plate.
- The record of reading shows what a lane names. It does not show how closely something was read, or what was read and never named. Files over 1 MB were not searched.
- The links to source lines go to GitHub, so they need a connection and access to this repository.
