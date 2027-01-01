# Changelog

Agent-written. Newest first.

## 4. Deep pass v110 and v111
- Took in the afternoon and evening rounds of 1 January: 74 claims, 70 relations, 2,922 records, 139 pinned commits. Eleven new claims. None changes the verdict.
- Shown as corrected, with the old text beside the new: seven reworded claims (audits N18 and N19), and one claim that moved from O1 to O2. My short labels of four claims now carry their condition, such as "on one supplied tape".
- Two rounds are both called "evening": the wave of 31 December and the round of 1 January. The atlas now tells them apart by their own lines in the pin list. My first build mixed them up, and the checks caught it.
- New in a claim's panel: the nearest published work, from section 8 of the joint audit, with links to each paper. It is that audit's reading, and the panel says so.
- The ring exhibit now says that the ring has no chords.
- Pictures on the home page are stored without loss. Lossy storage had bent the hue of thin lines, and a hue is a fact here.

## 3. Every mark carries one fact; the algebra as solid objects
Billy's rule, 1 January 2027: "ALL COLORS AND REPRESENTATIONS MUST HAVE MATHEMATICAL OR LOGICAL MEANING AND CLEANLY MAP". I checked the atlas against it. It failed in several places, and this is what changed.

**What was wrong, and what it is now**
- *Colours.* The role colours were chosen to look different, no more. Now they are one linear map: opposite roles have opposite colours, *price* is *derived* plus *countermodel*, *control* is grey. They are also further apart than before for colour-blind readers.
- *Blue links and sliders, bluish greys.* They said nothing. Everything that is not a role is now a pure grey.
- *Places in the claim graph.* A search had put claims where the wires were shortest. Now every place is computed from the facts: obligation, storey, support level, then role, round and name.
- *Claims about all four obligations* stood in some column. Now they are bars across all four.
- *Lines.* The dash patterns were arbitrary. Now the share of a line that is drawn says how tight the tie is, in quarters.
- *Glyphs.* A hexagon for a price and a diamond for a control said nothing. Now a price is a stack of coins and a control is the empty-set sign. A countermodel is two halves with the same outline, one filled and one not.
- *The first draft of the algebra models* used brass for five different things, and white and black for four. It was never published. The models were designed again in one grammar: white +1, black −1, grey no sign.

**New**
- `algebra.html`: five objects to work by hand, with conditions, sources, corrections, and a list of what is free in each drawing.
  - The cover. With contacts 12, 23 and 34, the corners, edges and faces of one solid are the 24 signed acts, the contacts and the relations. Every face turns the sign, so the two literal acts cannot be kept on two separate shells. Seven crossings are the least. All six contacts give eight such shells: 384 literal acts over 192 over 24.
  - Sixteen meetings, each as its own comparison graph, on a cube of four questions.
  - Eight one-bit rules on a cube of three questions: six with one quarter turn, two with three.
  - The strip of twin acts, with and without the half twist.
  - The odd ring, with legal hits by hand and two orders with opposite signs.
- `models/`: the same five objects as GLB, STEP and STL, from one geometry file. A path-traced picture, and a print plate.
- The contract `tools/encodings.json`, the key that is made from it, and the tests of it.
- The cover is checked a second time with other means: 2,304 contact steps against 8 by 8 integer matrices.

## 2. Deep pass v109, and the edit history
- Took in the midday round: 63 claims, 59 relations, 2,557 records, 104 pins. Six new claims, one claim moved from O3 to O1, four reworded.
- Every claim that a later edition changed now has a revision triangle. Its panel shows old text beside new, with the audit findings that name it. Relations that were redrawn or removed are listed too. All of it is read from the six committed editions of `dag.json` (v104 to v109): 44 changes to 23 claims, 17 relations redrawn, 9 removed.
- The layout is three times faster, and is kept when the graph has not changed.

## 1. First version (from deep pass v108)
- Data layer: the claim graph, 2,417 reader records, 127 cited records, 92 pins, kept word for word.
- Design system: six roles, three evidence levels and five relations, each with a shape as well as a colour. Light and dark.
- Claims view: 3D and plate, linked. Front view of the 3D scene equals the plate. Search, keyboard, table twin, formulas one click away.
- Premise withdrawal: take out a supplied premise and see which claims lose it, and whether the verdict still stands.
- Print plate of the claim graph, SVG and PDF.
- 77 checks and a self-test with 14 planted faults.

Note: version 108 held 2,417 reader records. The task text says about 2,550; that count includes the midday round, which came with version 109.
