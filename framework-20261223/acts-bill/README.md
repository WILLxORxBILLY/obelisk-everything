# Step 240: does the register's count stay below the acts?

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1: "keep going, forcibly answer the next open question".

**The question.** Step 228 (CHAIN, its *Open* line): "With turns by things that carry x, and several comparings, I have no bound either way. ... Whether products stay below acts there is the next question." Here acts = turns + comparings, and the register's count is its number of products (D5/F9/F11, as in steps 212 to 228).

**The model.** PaidStep's own (`checks/PaidStep.lean`): things are trees of turns (`Act`), and a reading (`Ask`) is one comparing or the sum of several. Any world where F2 and the sum hold. None of Billy's choices (H-require, H-two, H-all) is used.

## Answer

| Claim | Status | Where |
|---|---|---|
| Any comparing depends on at most as many of x's answers as it has acts, whatever the nesting. So its degree is never above its acts. | **derived**, every world | Lean `ActsBill.factor`, `leaves`, `at_most_acts` |
| With reuse and several comparings: at most as many answers as acts (the constants next to a thing that carries x). | derived on paper from `factor` (mine); scan | `ActsBillScan.py` part B |
| A comparing that uses x once needs at most one product per turn made by the thing that carries x, and none for turns by fixed things. A sum of such comparings needs at most acts − comparings. | **derived**, every world | Lean `one_product_per_paid`, `to_walk`, `bill`; scan part A rebuilds each formula and checks it for every x |
| The bound is met: the `along` chain (x turns each next fixed thing) reaches degree = acts, so it needs acts − 1 products. | computed to 8 acts; exact for 4 acts (3, not 2) | `ActsBillScan.py` part C, `ActsBillExact.py`, `obl/76a_acts_bill.obl` |
| Two or more uses of x in one comparing (for example step 220's `in_place`). | **open**. No countermodel: exact searches of random programs with reuse, up to 6 acts (and 7 in scratch), all need at most acts − 1. Upper bound only: each pair of nodes costs at most one product (`turn_is`), so at most turns × nodes. | `ActsBillExact.py` |

Nothing is supplied: no reference, scheduler, measure, Euclidean or Hilbert structure enters. No countermodel was found.

## The construction (why one product per paid turn)

Follow the way from x to the top of the tree; off the way every subtree is fixed.
- **The thing that carries x is turned by a fixed σ.** For the rest of the way this only changes which answers are asked: answer g becomes answer g + answer σ when σ is other to g. A change of answers costs nothing.
- **The thing that carries x turns σ.** If x is silent to σ, the rest of the way is fixed, a constant c. If x is other to σ, x becomes x + σ. So the reading is c + (x's answer to σ)·(c + the rest, asked of x + σ): one product, and the rest is a shorter way.

Both cases use only `turn_is` and `placed` from the earlier files. A formula (`Fm`) counts products; answers, constants and sums are free.

## Files

- `../checks/ActsBill.lean`, log `../checks/ActsBill.log` (imports PaidStep; no `sorry`; axioms propext, Quot.sound and the Classical.choice that `turn` already uses).
- `../checks/ActsBillScan.py`, log `../checks/ActsBillScan.log` (about 1 s, numpy; in `tools/run_all.sh`).
- `../checks/ActsBillExact.py`, log `../checks/ActsBillExact.log` (needs python-sat; not in run_all).
- `../checks/obl/76a_acts_bill.obl`, receipt `../checks/obl/receipts/76a_acts_bill.json`: 7 judgments, each refused alone when reversed.
- `index.html`: build a way from x and see the formula, the product count, the acts and the degree; `test_page.js` and `visual.log` (6 browser checks).
- `plates/01-construction.svg`, `plates/02-chain.svg`, written by `make_plates.py`.
- `replay.sh`: builds the Lean import chain fresh, runs the Lean file, the scan, the exact counts if python-sat is there, the native file with its receipt and all reversals, regenerates the plates, and checks `SHA256SUMS`. `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 240; `related/Grounding.md` Run AL; `STATUS.tsv` row 240; `checks/obl/README.md` row 76a. Step 228's *Open* line now points here.
