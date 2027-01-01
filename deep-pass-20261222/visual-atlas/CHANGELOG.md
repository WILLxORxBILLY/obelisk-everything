# Changelog

Agent-written. Newest first.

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
