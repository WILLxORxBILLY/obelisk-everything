# Step 256: the literal sign lives in products no act makes

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "keep going, forcibly answer the next open question".

**The question.** The last signed question, left open by steps 244 and 252: can any native operation give the literal action? Step 244 showed that native runs read only what enacted words do to held things, and V = −U do the same. Step 252 showed that a past holding one twin carries the order, not the sign.

**Terms.** A word of contacts (a product of lifts such as (x1 + x2)) is a sum of terms: one parent from each call, multiplied in order. A term is *made* if each step joins the product so far to the next parent, and the two are other. That is what acts do, so the made terms are exactly the held things that the word's acts can make.

## Answer: no, and the act itself forces it

| Claim | Status | Where |
|---|---|---|
| An act never makes nothing: two things that are other are not alike, so their sum is not nothing. So no made term means nothing. | **derived**, any world with an alternating form | Lean `UnmadeSign.act_never_nothing`, `made_never_nothing` |
| If V = λU, the loop word (V, then U backwards) is λ times a number, its scalar. So every term that carries λ means nothing, and no act makes it: it is a thing times itself, or a product of silent things. | **derived** from the row above | |
| A contact done twice: its acts make exactly the twins [x1, x2] and [x2, x1], and they cancel; the value is the unmade squares, +2 (squares +1) or −2 (squares −1). | **derived**, kernel | Lean `repeat_twins` |
| The chart pair's loop f e f e: −4, all from unmade terms, the made terms cancelling. The braid loop: −8. Step 236's triangle: −16 and +16. | **derived**, kernel | Lean `chart_loop`, `braid_loop`, `holonomy_loop`; `.obl` 83m |
| Over 3,156 pairs of words up to four calls with V = λU (16 cross blocks, shared parents, the triangle; squares ±1), no made term of the loop means nothing. | computed | `UnmadeSignScan.py` |
| What the two-sector control adds: it enacts every term at once, the unmade ones included. In the register's terms, that is an act between silent things, which "two others make their sum" rules out. | **derived** from the rows above | |
| The value stays native: comparisons read silent pairs (they commute) and the squares ([[x, y], y] against x), so the scalar can be computed (steps 236, 244) though it is never made. | from earlier steps | |
| Whether an act between silent things can come from the primitives. As they stand, the act is only between others, so it would be a new primitive. | **open** | |

**What this explains.** Step 244's `blind`: native runs hold made things, and no made thing is the sign. Step 252: a past records made things, so it holds the order, not the sign. Step 248: a round end holds made things too.

Nothing is supplied here: no reference, scheduler, probability, Euclidean or Hilbert structure. The squares are named where they matter (the audit's 14b note: what these results say hangs on the squares).

## Files

- `../checks/UnmadeSign.lean`, log `../checks/UnmadeSign.log` (core, no imports; about 5 s; the general theorems use propext and Quot.sound, the decided ones propext).
- `../checks/UnmadeSignScan.py`, log `../checks/UnmadeSignScan.log` (about 8 s; in `tools/run_all.sh`; coded apart from the Lean file).
- `../checks/obl/83m_sign_is_unmade.obl`, receipt `../checks/obl/receipts/83m_sign_is_unmade.json`: the 16 terms of the chart loop; 5 judgments, each refused alone when reversed (a made term never means nothing; every term that means nothing is minus). The letter m is this session's; the Pusey session uses a (relayed by the framework session), so prefixes stop colliding.
- `index.html`: choose a loop word and the squares; see every term (made or not, its meaning, its value), the sum of the made terms and the scalar. `test_page.js` and `visual.log` (6 browser checks).
- `plates/01-unmade.svg`, written by `make_plates.py`.
- `replay.sh`: the Lean file, the scan, the native file with its receipt and all reversals, the plate, `SHA256SUMS`; `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 256; `related/Grounding.md` Run AP; `STATUS.tsv` row 256; `checks/obl/README.md` row 83m.
