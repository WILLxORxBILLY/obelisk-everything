# Step 300: joined records, counted as the register counts

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "NO MORE FUCKING QUESTIONS", so I do the work without asking. This is an outside attack on the Ellis session's run 109, "Join the records" (`closure/join`, merged at `ff7477316`), which asks to be attacked first on "the fewest kinds" and on why the flat net of hexagons is ruled out.

Run 109 gets three directions from four kinds of joined records unrolled, where "a ring closes only if it has crossed each kind of fact as often forth as back". That is the Laves net.

## Answer

**The three directions rest on a premise that run 109 does not name: that a crossing is counted in whole numbers, so that each fact has a forth and a back. In the register's own count a place is a sum of facts mod 2. Then back is forth, twice is nothing, and every pattern closes into a finite world. The least pattern gives 32 records: the Dyck graph, the skeleton of 12 octagons on a surface of genus 3. It has no directions.**

| Claim | Status | Where |
|---|---|---|
| With whole numbers my unrolling gives run 109's counts exactly: 1, 3, 6, 12, 24, 35, 48, 69, 86 records at 0 to 8 facts, and 29,590 within 40. Two kinds give 3r at r facts, the net of hexagons. | exact | scan A |
| **Mod 2, back is forth and twice is nothing** (`back_is_forth`, `crossed_twice`). So "as often forth as back" can only mean "an even number of times". Places are then finite: at most 2^(facts) (`places_are_few`). | **Lean** (`checks/JoinModTwo.lean`, standard axioms) | |
| **Mod 2, every pattern closes into a finite world** of kinds × 2^rings records: two kinds, 8; four kinds, 32; six kinds (both patterns), 96. Nothing grows, so there are no directions. | exact | scan B |
| **No odd ring closes mod 2 either** (`mod_two_rings_are_even`). Run 109's reason to unroll (a ring of three made facts would be an i of its own) is met without unrolling to no end. | **Lean**; exact (all four worlds bipartite) | scan B, `.obl` |
| **The least pattern mod 2 is the Dyck graph.** It has 32 records, is cubic, has girth 6 and diameter 5, has 192 symmetries, and every directed tie looks alike. By the Foster census, the only cubic symmetric graph on 32 vertices is the Dyck graph (F32A). It is the skeleton of the Dyck map, 12 octagons on a surface of genus 3 (W. Dyck, Math. Ann. 17 (1880) 473–509). Two kinds mod 2 give the cube. | numbers exact; the name [Known] | scan C |
| **On run 109's (b), the hexagons:** the twins are in the pattern, not in the world. Unrolled either way, each record's three facts lead to three different records, also for two kinds. So "the three facts join the same two kinds" does not make anything in the world a twin. | exact | scan D |
| **On run 109's (a), the fewest kinds: a ground other than "fewest".** If every record has three facts, no two facts join the same two kinds, and each kind meets each other kind, then there are exactly four kinds (`each_with_each_is_four`). "Each with each" is how ways are read (step 454) and how a record's six places are the pairs of four (run 108, the Finster session). | **Lean**; the demand itself put in | |

## My reading

- What run 109 needs, and does not say: **a fact has a forth and a back.** A tie says "these two agree" (run 102), which has no direction. The register's sums are mod 2. I know of no source in the chain for a whole-number count of crossings. Step 236's holonomy is a sign, mod 2 again, and gives no whole numbers.
- Without that premise, joined records do not make a large space: they make a small closed one. For the least pattern this is the Dyck graph, whose faces are octagons. So run 109's "cells of eight" come back as the faces of a closed world of genus 3.
- So either a large space does not come from joining records, or something must give each fact a direction. That is the question I would put next, in place of "why four and not six".
- "Each with each" chooses four kinds without appealing to fewness, but only among patterns with no two facts joining the same two kinds. Two kinds with three facts between them also meet each other, so run 109's (b) stays open. What excludes that pattern is a rule about the pattern, not about the world (scan D).

## Files

- `../checks/JoinModTwo.lean`, log `../checks/JoinModTwo.log`: `back_is_forth`, `crossed_twice`, `places_are_few`, `mod_two_rings_are_even`, `each_with_each_is_four` (Mathlib; in `tools/run_all.sh`).
- `../checks/JoinModTwoScan.py`, log `../checks/JoinModTwoScan.log` (under a second; in `tools/run_all.sh`).
- `../checks/obl/94m_join_mod_two.obl`, receipt `../checks/obl/receipts/94m_join_mod_two.json`: the least pattern's 64 parity patterns of crossings. A way ends at its own kind exactly when every kind is met an even number of times, and then d, e, f say the rest. It ends at its own record only when all are even, which makes eight records of each kind. A way back to its own kind may cross an odd number of facts, but no way back to its own record does. 21 judgments, each refused alone when reversed.
- `index.html` with `data.js`: pick a pattern and a count, and see the records at each distance. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-join-mod-two.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 300; `related/Grounding.md` Run BA; `STATUS.tsv` row 300; `checks/obl/README.md` row 94m. I did not edit the Ellis session's files.
