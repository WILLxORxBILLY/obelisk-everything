# Report: pack I-older-rest-005

## What this pack is

Run records from the old `obelisk-theory` repo, 2026-10-22 to 10-27. All of it is before Nov 26, so take it with a huge grain of salt. It is almost all AI writing: proofs, reviews, a frozen test protocol, results and test logs. Billy appears only as short quotes inside these files. Claim numbers below are the last three digits of the ids.

## What it says the algorithm is

Not the full Obelisk loop. It holds one piece: a geometry and, late on, one motion rule.

- The unit is a labelled cell. Its height and direction can change. Nothing is inside the cone (001, 009, 010).
- A region is "drawn" for the cells outside the cone. Three ways of drawing it are compared: tent (also called shadow), sector, and sweep (Minkowski). None was selected. Tent was only a default for testing (015, 035, 052).
- The motion rule: each cell moves in the way that shrinks its drawn region fastest (025, 036). It is a gradient step. Cells stop at the cone surface and slide on the floor (037).
- A reading takes a start and an end. L1 can be declared off. L2 is supplied, not computed from cells (039, 049).

Billy said there was no dynamics algorithm yet (014, 10-23). The next day he agreed "okay agreed" to the motion rule, for made-up test worlds only (033, 034). That is the origin of "force as shrinking a region" seen here. It is not a claim about real systems.

## What it adds, changes or corrects

Changes to the model:
- Cells replace "content" and "expression". Fixed height is dropped. Motion along a ray from A counts as change, so the "fan" drawing was rejected (001, 002).
- An off-axis cell level with A would be another A (003, 016).
- Free height and direction break the older "two routes" law for interior change, unless direction is held fixed (004, 005).

Results claimed (not rechecked by me):
- A rule that grows with distance cannot also follow the carved interior volume (006).
- Under all three drawings the outside never contradicts the inside (017). The drawings differ most within root 2 of the apex (015, 018).
- Under the motion rule a lone cell goes to the surface, not the apex (026). Overlapping cells attract weakly (027). A covered cell is frozen (028). In axis terms, approaching A costs height (029).

Corrections, later over earlier:
- A predicted non-monotone gap turned out monotone (011).
- "Two neighbours land apart" held only for the 60-degree start. Close pairs meet first (031). Attraction is later claimed proved for any two cells (030). Those later records are not in this pack.
- "H1 is incompatible" was narrowed. H1 (the surface as a limit) stays untouched (032).
- "The one parameter-free law" became one candidate with several choices (019). Activation in motion is unspecified (020). It had slipped in by default and was removed (051).
- "No clusters form" was narrowed to one tested start (021).

Does anything run? Yes, as records say: a Python package and flow module (050). The frozen test (v3) answered "no": two criteria failed and some strata timed out (043, 044). The causes were put down to numerics and bookkeeping (042, 046, 047). The file says a rerun answered "yes", 77/77 (045). That rerun folder is not here. This is simulation only, not evidence about real systems (038).

## What was dropped or left open

Dropped: the fan rule, fixed height, the hull as a candidate, the cylinder and other envelope rules in the outside-agent note. Open: the drawing rule, the speed law, whether activation moves cells, L2 from cells, presence at zero activation (035, 049). Fins were not evaluated in the later packets.

## Contradictions

- "Lone cells land in finite time" against the standing hypothesis that the surface is only approached. Resolved by scoping, not by deciding (032).
- Review before merge said activation must be off by default; the first build had it on (051).
- The v3 results file says "no" and is marked superseded by "yes" (043, 045).
- The v5 protocol re-pin was prepared, not in force (048).

## Ideas that survive into later talk

Here: the cone with apex A, cells outside it, direction poles, carved interior, L2 as a degree, a test that records moments and reads them. Not in this pack: charge, otherness, the 32 words, the language. I found no statement about them in these files.

## What I did not read, or could not settle

- I paged through all 4710 lines. I skimmed the long rows: unit-test "ok" lists, repeated tracebacks, criteria tables, timing and landing-number tables, and the node test log.
- I ran no code and checked no proof or number.
- Billy quotes here are second-hand, as written into AI records.
- Dates are taken from the record text or folder names; 030 and 031 are dated 10-26 from the note itself.
