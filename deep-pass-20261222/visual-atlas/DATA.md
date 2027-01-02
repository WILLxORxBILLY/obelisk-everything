# Data dictionary

Written by `tools/manifest.py`; the words are in `tools/data_notes.json`. Every page reads its data from these files and from nothing else. Each file is written by a script from files of this repository. No file is edited by hand. Times never enter them as part of the theory. A module ends in `.js`, so that a page can load it with a plain script tag when it is opened from a folder: it is one line of JSON behind `window.ATLAS.<name>=`.

## `data/meta.js`

What the atlas was built from.

- **Made by:** `tools/build_data.py`
- **From:** the deep pass: the two primitives, the list of rounds, the reader files, and git
- **On a page:** `window.ATLAS.meta`

| Field | Shape | Meaning |
|---|---|---|
| `equal` | map, 2 entries | Who proved that the shares become equal after complete rounds, for which starts, and on which premises: the same words for the pages Premises, Claims and Results |
| `eye` | map, 18 entries | Where the picture of the verdict on the home page shows each claim: from 0 to 1, across and down, from `stills/renders.json` |
| `obelisk` | map, 2 entries | What Obelisk is, in the words of its register, with the place |
| `primitives` | list, 4 entries | The words of F1 and F2, each with its place |
| `sheets` | list, 18 entries | The print sheets in `plates/`: the view, the name of the file, and whether there is an SVG beside the PDF, from `tools/views.json` |
| `tour` | list, 12 entries | The reading path: the page, the state and the words of each step, from `tools/tour.json` |
| `deep_pass_commit` | text | The newest commit that touches the files the atlas reads |
| `deep_pass_version` | whole number | The newest numbered version of the deep pass at that commit |
| `deep_pass_subject` | text | The first line of that commit message |
| `rounds` | list, 11 entries | The batches: name, what was read, the readers, the number of pinned commits, and the place. When something was collected stands there as a fact about the collection, not about the theory |
| `readers` | list, 74 entries | Each reader file with its number of records |
| `record_count` | whole number | All reader records |
| `sources` | list, 12 entries | Each source file with its sha256 |

## `data/worlds.js`

Every world with up to six things, and where each of them ends.

- **Made by:** `tools/worlds.py`
- **From:** nothing but counting: all tables of otherness on two to six things, with exact integers. Words from `tools/worlds_notes.json`
- **On a page:** `window.ATLAS.worlds`

| Field | Shape | Meaning |
|---|---|---|
| `ends` | list, 8 entries | The eight sets of meanings in which the worlds end: the places in the cube, their parts, how many worlds end there and what their shares do, and for each part the numbers of the strongly regular graph and how much a round shrinks the gap to equal shares |
| `fates` | map, 6 entries | What the shares do in the long run, in words |
| `worlds` | list, 202 entries | Each world: the number of things, the pairs that are other as bits, the set in which it ends, the place of the meaning of each thing, what its shares do, how many pairs every symmetry leaves in place, how many renamings change nothing, and what its shares do if all pairs act in every round |
| `asks` | list, 5 entries | Five questions, with the number of worlds of which each is true |
| `refs` | list, 6 entries | The works that the page names, each with its DOI |
| `laws` | list, 4 entries | The four laws of acts that the reader can supply, what each says, and where the deep pass states it |
| `solid` | map, 4 entries | The five families as solid parts in millimetres, for `tools/models.py` |

## `data/claims.js`

The claim graph of the joint audit, with its records, its history and the audits.

- **Made by:** `tools/build_data.py`
- **From:** `joint-audit-20270101/` (dag.json, AUDIT.md, releases.tsv), the reader records, `audit-20261228/` and the history of dag.json in git
- **On a page:** `window.ATLAS.claims`

| Field | Shape | Meaning |
|---|---|---|
| `title` | text | The title of dag.json |
| `obligations` | map, 4 entries | O1 to O4, as named in dag.json |
| `status` | list, 4 entries | For each obligation: what was known before, what was added, what stays open, in the words of AUDIT.md |
| `checks` | list, 13 entries | The checks that AUDIT.md lists: tool, what it does, result, place |
| `verdict` | text | The verdict line of AUDIT.md, word for word |
| `verdict_at` | text | Its place |
| `verdict_short` | text | The same in one clause, without an upgrade |
| `evidence` | map, 4 entries | For each obligation, whether the countermodels were rechecked by the deep pass in full, in part or not, in the words of the verdict |
| `open` | text | What AUDIT.md says is open |
| `novelty` | list, 10 entries | The novelty section of AUDIT.md |
| `nodes` | list, 93 entries | The claims: id, obligation, role, label, sources, evidence, round, recheck, conditions, changes by later rounds, corrections, and the solid objects that show it, stand on it or are limited by it |
| `edges` | list, 89 entries | The relations: source, target, kind (rests, restricts, refines, agrees, analogy), and the line in dag.json |
| `releases` | list, 15 entries | The releases of other lanes that the audit took in |
| `replies` | list, 115 entries | The replies of other lanes, each with its quote |
| `history` | map, 4 entries | Every committed edition of dag.json, and what changed from one to the next |
| `records` | map, 377 entries | The reader records that claims and other views cite, in full, each with the places where the atlas shows it |
| `findings` | map, 13 entries | The audit findings that touch a claim |
| `unresolved` | list, 0 entries | Sources of dag.json that no record answers to. It must be empty |

## `data/claims-layout.js`

Where each claim stands on the plate.

- **Made by:** `tools/layout_claims.py`
- **From:** `data/claims.js`
- **On a page:** `window.ATLAS.claimsLayout`

| Field | Shape | Meaning |
|---|---|---|
| `key` | text | A fingerprint of the claims that the layout was made for |
| `band` | map, 91 entries | For each claim, its horizontal band: open, verdict, carrier, supported, supplied |
| `level` | map, 93 entries | For each claim, the longest chain of support below it |
| `screen` | map, 9 entries | Boxes, lines and sizes for the page |
| `print` | map, 9 entries | The same for the print plate |

## `data/editions.json`

A copy of the history of dag.json, for a clone without full git history.

- **Made by:** `tools/build_data.py`
- **From:** git: every commit that changed dag.json

## `data/records.js`

All reader records.

- **Made by:** `tools/build_data.py`
- **From:** `backfill-20261231/readers/*.jsonl`
- **On a page:** `window.ATLAS.records`
- **Shape:** list, 4,494 entries

| Field | Shape | Meaning |
|---|---|---|
| `id` | text | The id that the reader gave |
| `reader` | text | The reader |
| `round` | text | The round in which it read |
| `study` | text | The study that it read |
| `kind` | text | What the reader calls the record |
| `obligations` | empty | The obligations that it bears on, if the reader named any |
| `role` | empty | The evidence role, as the reader gave it |
| `claim` | text | The exact quote |
| `source` | text | The place, as the reader wrote it |
| `src` | map, 7 entries | The same place, taken apart: commit or Drive file, branch, path, line |
| `lane` | text | The lane that wrote the source |
| `status` | text | What the reader says about checks |
| `rests_on` | text | What the record says it rests on |
| `link` | text | What it connects to |
| `assessment` | text | The judgement of the reader |
| `at` | text | The line of the reader file |

## `data/ledger.js`

What each result of the deep pass costs: the premises that were supplied for it, and who supplied them.

- **Made by:** `tools/ledger.py`
- **From:** the tables of `PREMISE-LEDGER.md`, the chain in `STATE.md`, the logs in `deep-pass-20261222/tools/`; names and the choice of sentences from `tools/ledger_notes.json`
- **On a page:** `window.ATLAS.ledger`

| Field | Shape | Meaning |
|---|---|---|
| `stones` | list, 10 entries | What the register gives, leaves open or only proposes: one entry for each row of the first table of the ledger, with its line |
| `premises` | list, 29 entries | Every premise of the ledger with its words, its status, where the ledger says it is used, and its line. Then the premises that the texts name without a number, each with the sentence that names it. `state` says whether a result here needs it |
| `results` | list, 18 entries | The results, fewest premises first: role, what it says, the premises it needs, the sentences that name them with their places, the last line of each log of its checks, how far it is shown (for all cases, or for a list), a small world in which one can see it, and what this atlas counted again |
| `left` | list, 4 entries | Results that the ledger names and that are not drawn, with the reason |
| `sayings` | map, 3 entries | Sentences that the page quotes, with their places |
| `limits` | list, 4 entries | What the picture does not say |

## `data/lanes.js`

Who read whom, before writing.

- **Made by:** `tools/build_lanes.py`
- **From:** the three tables below, `PINNED-COMMITS.tsv` and `tools/lanes_notes.json`
- **On a page:** `window.ATLAS.lanes`

| Field | Shape | Meaning |
|---|---|---|
| `lanes` | list, 51 entries | Each lane: branch, writer, number of commits, its pinned commits, its place in the order of reading |
| `of` | list, 3,648 entries | For each commit, its lane |
| `ranks` | list, 3,648 entries | For each commit, the most hand-overs from lane to lane before it |
| `pairs` | list, 1,100 entries | For each two pinned lanes, what the later had of the earlier, and by which place |
| `via` | list, 770 entries | For each pair, the chain of hand-overs that shows it |
| `agree` | list, 33 entries | For each relation of the kind "agrees": which side had the other before it wrote |
| `commits` | whole number | Number of commits |
| `readings` | whole number | Number of places where one lane starts from, merges or names work of another |
| `top` | whole number | The highest rank |

## `data/lanes-commits.tsv`

Every commit of every pinned lane, parents first.

- **Made by:** `tools/scan_lanes.py`
- **From:** a bare clone of the repository

| Column | Meaning |
|---|---|
| commit | First twelve characters of the hash |
| lane | The branch |
| parents | The parents, in the same form |

## `data/lanes-reading.tsv`

One row for each place where a commit of one lane starts from, merges or names a commit of another lane.

- **Made by:** `tools/scan_lanes.py`
- **From:** a bare clone of the repository

| Column | Meaning |
|---|---|
| reader | The commit that reads |
| read | The commit that it names |
| how | starts, merges, names, lists or file |
| file of the reader | The file that holds the name |
| line | Its line |
| the line | The words, for the first and the latest name of each pair of lanes |

## `data/lanes-files.tsv`

The commit that first added a file which a claim stands on.

- **Made by:** `tools/scan_lanes.py`
- **From:** a bare clone of the repository

| Column | Meaning |
|---|---|
| commit | The commit |
| lane | The branch |
| file | The path |

## `data/islands.js`

How alike the quotes of all reader records are, the groups that follow at each level, and the landscape that shows them.

- **Made by:** `tools/islands.py`
- **From:** `records.js` and the two tables of the lanes
- **On a page:** `window.ATLAS.islands`

| Field | Shape | Meaning |
|---|---|---|
| `claims` | map, 184 entries | For each quote that backs claims of the graph: the claims, with their short words and their own roles |
| `sum` | text | The sha256 of all record ids and quotes, in order |
| `lanes` | list, 46 entries | The names of the lanes |
| `lane` | list, 4,494 entries | For each record, its lane: a place in the list `lanes` |
| `ids` | list, 4,494 entries | For each record, its id |
| `typical` | list, 22 entries | The largest groups at the level 0.35, at most 24: the records in the group, the one of up to 200 letters that is most like the others, and its words |
| `roles` | list, 6 entries | The names of the evidence roles |
| `role` | list, 4,494 entries | For each record: the place of its role in `roles`, -1 if the reader gave none, -2 if more than one |
| `words` | list, 4,743 entries | The words that are used as names of groups: no bare numbers and no swear words. The quotes stay as they are |
| `top` | list, 4,494 entries | For each record, up to five pairs: a place in `words`, and 100 times the weight of that word |
| `edges` | list, 4,491 entries | The maximum spanning tree of likeness: 10,000 times the likeness, and the two records. At each level it joins the same groups as all pairs do |
| `cells` | list, 58,560 entries | The landscape, four numbers for each cell: two coordinates on the grid of hexagons, 10,000 times the height, and the record or -1 for ground without a quote |
| `commits` | list, 200 entries | The source commits of the records |
| `commit` | list, 4,494 entries | For each record, its source commit: a place in `commits`, or -1 if none is known |
| `file` | list, 4,494 entries | For each record without a source commit, a number for the file that holds it. Two records with one number stand in one file. Otherwise -1 |
| `before` | list, 200 entries | For each source commit, the number of commits in its past. So a commit has a larger number than each one that it had |
| `past` | list, 200 entries | For each source commit one row with one digit for each other one. 2: it had that commit in its past, through git or because it read it. 1: both have earlier text in common. 0: nothing in common |
| `curve` | list, 89 entries | For each level in hundredths: the number of groups, the number of quotes in them, the number of groups with quotes from two or more lanes (Drive notes and collected files count as no lane), and the size of the largest |

## `data/corrections.js`

Every document of the deep pass through all its editions, passage by passage, and every finding of every audit.

- **Made by:** `tools/corrections.py`
- **From:** the git history of the deep pass, and the `*.jsonl` files of its audits
- **On a page:** `window.ATLAS.corrections`

| Field | Shape | Meaning |
|---|---|---|
| `head` | text | The commit of the deep pass up to which the history was read |
| `commits` | list, 77 entries | The commits that changed a document: the first twelve digits, and the title |
| `docs` | list, 37 entries | The documents with at least one change. `editions`: the commits that changed the document, as places in `commits`. `lines`: one line for each passage in the order of the text: its first and last edition, and its versions as pairs of an edition and a place in `words` |
| `words` | list, 6,177 entries | Every different passage, word for word as it stood in git |
| `audits` | list, 53 entries | The names of the audits, in the order in which their files were committed |
| `findings` | list, 1,380 entries | Every finding: id, audit, grade, file, what the text said, what was wrong, what to do, the line of the file that holds it, and the passages that named it in some edition, as pairs of a document and a line |

## `data/algebra.js`

The eight objects of the algebra, as geometry.

- **Made by:** `tools/algebra.py`
- **From:** exact integer arithmetic; texts from `tools/algebra_notes.json`
- **On a page:** `window.ATLAS.algebra`

| Field | Shape | Meaning |
|---|---|---|
| `exhibits` | map, 8 entries | Each object: its parts with their places and sizes, and the algebra behind them |
| `materials` | map, 5 entries | Colour, roughness and edge of each material |
| `notes` | map, 8 entries | The words for each object: what it shows, what it stands on, which claims it belongs to |

## `data/verdict.js`

The verdict as one solid object: a slab in four parts, and the claims that carry it.

- **Made by:** `tools/verdict.py`
- **From:** `data/claims.js`: the relations of the kind rests that lead to the verdict
- **On a page:** `window.ATLAS.verdict`

| Field | Shape | Meaning |
|---|---|---|
| `solid` | map, 5 entries | The parts, group by group: kind, material, name, radius, and for each part its numbers in millimetres and the claim it belongs to |
| `at` | map, 18 entries | For each claim, for each part of the slab and for the open question: the point that the picture on the home page names |

## `data/models.js`

The CAD files of the eight objects, of the five families of meanings, of the insulator cut in three, of the four pairs of twin boxes, and of the verdict.

- **Made by:** `tools/models.py`, and `tools/usdz.py` for the USDZ files
- **From:** `data/algebra.js`, `data/worlds.js`, `data/papers.js`, `data/twins.js` and `data/verdict.js`
- **On a page:** `window.ATLAS.models`

| Field | Shape | Meaning |
|---|---|---|
| `cover` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `cross` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `turns` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `band` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `ring` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `charts` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `lap` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `apart` | map, 6 entries | For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `families` | map, 6 entries | The five families of meanings. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `insulator` | map, 6 entries | The insulator cut in three. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `verdict` | map, 6 entries | The verdict as one object. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `twin-o1` | map, 6 entries | The two boxes of progress. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts without the letters, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `twin-o2` | map, 6 entries | The two boxes of source identity. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts without the letters, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `twin-o3` | map, 6 entries | The two boxes of signed reference. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts without the letters, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |
| `twin-o4` | map, 6 entries | The two boxes of measure. For GLB: nodes. For STL: triangles, volume, size, and whether the surface is closed. For STEP: parts without the letters, solids, and whether the kernel calls them valid. For USDZ: meshes, triangles, size in centimetres, and the checksum of the GLB it was made from. For each: bytes |

## `data/twins.js`

For each obligation two worlds with the same observations and different facts.

- **Made by:** `tools/twins.py`
- **From:** small exact models; texts from `tools/twins_notes.json`
- **On a page:** `window.ATLAS.twins`

| Field | Shape | Meaning |
|---|---|---|
| `pairs` | map, 4 entries | The two worlds, what is observed in both, the fact in which they differ, and the least known addition that tells them apart |
| `notes` | map, 4 entries | The words, the premises and the claims behind each pair |
| `box` | list, 3 entries | The size of the stage |
| `materials` | map, 6 entries | As in `algebra.js` |

## `data/shares.js`

What the order of acts does to the shares of the four answers.

- **Made by:** `tools/shares.py`
- **From:** exact integer recursions; `data/lots.tsv`; texts from `tools/shares_notes.json`
- **On a page:** `window.ATLAS.shares`

| Field | Shape | Meaning |
|---|---|---|
| `place` | list, 4 entries | The four corners of the tetrahedron, one for each answer |
| `size` | list, 4 entries | How many meanings belong to each answer |
| `meanings` | whole number | Number of meanings |
| `start` | list, 5 entries | The five things at the start, as meanings |
| `sizes` | list, 13 entries | The number of things after each round, exact |
| `rounds` | list, 64 entries | Shares round by round, for 64 starts |
| `swing` | map, 2 entries | Three meanings: the shares do not settle |
| `single` | list, 15 entries | Single acts with supplied weights |
| `ask` | map, 5 entries | The numbers behind "ask for shares of your own" |
| `levels` | map, 4 entries | Orders that finish a level before the next |
| `rule` | list, 2 entries | An order read off the shape of each past |
| `otherwise` | map, 3 entries | The same shapes, ranked in another way |
| `lot` | list, 3 entries | Three simulated runs |
| `lots` | map, 3 entries | Summary of the 1,000 simulated runs |
| `look` | map, 2 entries | How large a group of acts a rule cannot tell apart, if it looks back a given number of rounds |
| `notes` | map, 6 entries | The words, the premises and the claims behind each order |

## `data/join.js`

The trials in which supplies for two or more obligations were put into one model.

- **Made by:** `tools/join.py`
- **From:** the deep pass's own list in `joint-audit-20270101/AUDIT.md` and `BACKFILL-20261231.md`; `data/records.js`; texts from `tools/join_notes.json`
- **On a page:** `window.ATLAS.join`

| Field | Shape | Meaning |
|---|---|---|
| `title` | text | The title of the view |
| `outs` | map, 4 entries | The four ways in which a trial can come out |
| `like` | text | What "by analogy only" means |
| `fact` | text | What "in general" means |
| `limits` | list, 4 entries | What the picture does not say |
| `scope` | text | What the records say that name all four obligations, or three with the measure |
| `claims` | list, 14 entries | The claims of the joint audit about the join |
| `cases` | list, 40 entries | The trials: the obligations they join, how each came out, both supplies, the sentence of the deep pass with its place, the records, the role and the lane |
| `likes` | list, 17 entries | What bears on the join by analogy only |
| `facts` | list, 4 entries | What is known about joint contracts in general |
| `left` | map, 8 entries | Records that the deep pass names beside the join and that are no trials, with the reason |
| `sets` | list, 15 entries | The fifteen ways to take some of the four obligations, the trials of each, and how many records name just these |
| `lanes` | list, 12 entries | The lanes that made the trials |

## `data/lots.tsv`

1,000 simulated runs in which a lot chooses the next act.

- **Made by:** `tools/shares.py --lots`
- **From:** a pseudo-random generator with the seeds 1 to 1000

| Column | Meaning |
|---|---|
| seed | The seed |
| counts | For each of 16 numbers of acts: how many things give each of the four answers |

## `data/papers.js`

Three manuscripts of December, each claim with two verdicts, and the exact numbers behind the exhibits.

- **Made by:** `tools/papers.py`
- **From:** `candidates-20270101/`; plain words from `tools/papers_notes.json`; exact fractions
- **On a page:** `window.ATLAS.papers`

| Field | Shape | Meaning |
|---|---|---|
| `holds` | map, 7 entries | The words and the evidence role for each answer to "does it hold?" |
| `known` | map, 4 entries | The same for "was it known?" |
| `papers` | map, 3 entries | The three papers |
| `claims` | list, 24 entries | The claims, each with its verdicts and the quotes that carry them, with file and line |
| `ladder` | list, 4 entries | Four largest visibilities, each with its quote |
| `lower` | list, 3 entries | The quote that eight hidden states are needed |
| `critical` | list, 3 entries | The quote that the list of critical points is complete |
| `cell` | map, 6 entries | The 24 states, the eight hidden states and the 24 edges, as integers |
| `gauss` | map, 3 entries | The top value and the special points of the tetrahedron |
| `price` | map, 2 entries | States of three single modes: the four probabilities in steps of 1/48, in falling order, then the least singular value of the twist and GM2 |
| `ring` | list, 7 entries | The critical Majorana ring in three equal parts: modes in one part, the sum of the three squares, and GM2 |
| `bell` | map, 3 entries | The two Bell tables, as fractions, and the rules that hold |
| `solid` | map, 4 entries | The insulator cut in three as a list of exact solids for the CAD files, in millimetres |
| `folder` | text | Where the sources are |

## `data/insulator.js`

An insulator of free fermions on a square, cut into three parties: where its multi-entropy and its Chern number sit, the orbital at the meeting point, and how the value depends on the insulator.

- **Made by:** `tools/insulator.py`, run by hand because it needs numpy
- **From:** the formulas of `GAUSSIAN.md`; no other source. Double precision
- **On a page:** `window.ATLAS.insulator`

| Field | Shape | Meaning |
|---|---|---|
| `unit` | number | One eighth of log 2, the value of an ideal edge |
| `bound` | number | One half of log(125/108), the lower bound of Theorem 13 for the Chern number 1 |
| `side` | whole number | Places on a side of the open square |
| `cut` | map, 2 entries | The party of each place, 0, 1 or 2, for the two ways to cut. Places go up each column of the square first, from left to right |
| `maps` | map, 8 entries | For each cut and each number m: the three least singular values of the twist; for each place, in millionths, its contour, its part of the trace of the three products times 16, its share in the orbital and in the partner; and the sums, also near the centre (a quarter of the side) |
| `curve` | map, 5 entries | GM2 divided by the four meeting points of a square with periodic edges, for 59 numbers m and two sizes; the whole value at m = 1.65 for four sizes; and for a small square, which the check script computes again |
| `markov` | map, 3 entries | The Markov gap of each pair of parties on the same square, in units of one third of log 2 |
| `least` | map, 7 entries | The least value that a search found at one meeting point: the size of the chain, how many orbitals were changed, the value, the value before, the square of the length of the image of the kernel vector under the other twist, the start and the end of twelve random searches, and the lower half of the matrix a |

## `data/gaussian.js`

GAUSSIAN.md as data.

- **Made by:** `tools/gaussian.py`
- **From:** GAUSSIAN.md, `tools/references-gaussian.json`, `lean/LEAN.log` and exact tests
- **On a page:** `window.ATLAS.gaussian`

| Field | Shape | Meaning |
|---|---|---|
| `doc` | list, 14 entries | The text, by section and statement |
| `tested` | map, 14 entries | For each statement, what its exact test covered |
| `claim` | map, 0 entries | Empty: no statement is tied to the claim graph |
| `lean` | map, 8 entries | For each statement, the Lean theorems behind it and what they do not cover |
| `refs` | map, 39 entries | The works cited |
| `chart` | list, 81 entries | The expansion behind the upper bound of Theorem 4: exponents and coefficient |
| `picture` | list, 3 entries | The three states of Figure 1 in exact fractions: the four probabilities, the square of the quotient of the two volumes, and the three purities |

## `data/results.js`

RESULTS.md as data.

- **Made by:** `tools/results.py`
- **From:** RESULTS.md, `tools/references.json`, `lean/LEAN.log` and exact tests
- **On a page:** `window.ATLAS.results`

| Field | Shape | Meaning |
|---|---|---|
| `doc` | list, 11 entries | The text, by section and statement |
| `tested` | map, 17 entries | For each statement, what its exact test covered |
| `claim` | map, 10 entries | For each statement, the claim of the graph that it states |
| `lean` | map, 12 entries | For each statement, the Lean theorems behind it and what they do not cover |
| `refs` | map, 28 entries | The works cited |

## `data/problems.js`

The open problems on the home page.

- **Made by:** `tools/problems.py`
- **From:** `RESULTS.md`, `GAUSSIAN.md` and the joint audit; texts from `tools/problems_notes.json`; the numbers of the trials from `data/join.js`
- **On a page:** `window.ATLAS.problems`
- **Shape:** list, 9 entries

| Field | Shape | Meaning |
|---|---|---|
| `id` | text | The name of the problem in the code |
| `title` | text | Its title |
| `ask` | text | The question |
| `known` | text | What is known |
| `settle` | text | What would settle it |
| `link` | list, 2 entries | Where to read on: the address and its words |
| `more` | list, 2 entries | (not in every entry) A second place to read on |
| `quotes` | list, 2 entries | The sentences that say it is open, with their places |
| `range` |  | (not in every entry) A number that is known only between two bounds: the bounds, the ends of the scale, whether it is logarithmic, a value that was met, and the numbers in words |

## `data/encodings.js`

The encoding contract: what every colour and every mark stands for.

- **Made by:** `tools/palette.py --write`
- **From:** `tools/encodings.json`
- **On a page:** `window.ATLAS.encodings`

| Field | Shape | Meaning |
|---|---|---|
| `rule` | text | The rule, in the words of the owner |
| `rule_source` | text | Where it comes from |
| `method` | text | The method behind the contract |
| `tests` | map, 3 entries | The three tests |
| `colour` | map, 9 entries | For each evidence role: hue, name, meaning |
| `neutral` | map, 2 entries | What the greys stand for |
| `ties` | map, 3 entries | What ink, dash and weight stand for |
| `views` | map, 13 entries | For each view: each mark, its fact and its map |
| `hex` | map, 2 entries | The colours, light and dark |
| `words` | list, 47 entries | The special words in the claims: the word, the pattern that finds it, its meaning, and the record or statement that the meaning comes from |

## `data/checks.js`

The result of the last full check.

- **Made by:** `tools/check.py`
- **From:** the check itself
- **On a page:** `window.ATLAS.checks`

| Field | Shape | Meaning |
|---|---|---|
| `passed` |  | Checks that passed |
| `failed` |  | Checks that failed |
| `summary` |  | The last line of CHECKS.log |
