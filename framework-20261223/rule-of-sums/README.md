# Step 288: the rule of sums, read from the register

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "Attack rule of sums". The framework session relayed the Pusey session's request on steps 446, 450 and 454 ("ways add with their signs"): can the rule of sums be got from the register? Steps 446 to 454 are staged by the Pusey session and not pushed. I attack them as the framework session's audit describes them (`closure/PRIMITIVE-CLOSURE-AUDIT.md`), together with the Lincoln and Ellis attacks recorded there, from the register's own acts (step 256).

## Answer

**As an act: no. As a reading: yes, and what remains put in is exactly one thing: an opposite pair counts minus one.**

| Claim | Status | Where |
|---|---|---|
| Step 446's act with counts, (u + v w) s (u − v w), is u² s + u v ([w, s] − [s, w]) − v² [[w, s], w]: made words with weights. | exact, in all 197,568 cases (world of three pairs, u and v from −3 to 3, squares −1 and +1) | scan A |
| Under all of it, counting each making once (makings are trees), the makings of each meaning add up to nothing with their signs: [w, s] and [s, w]; and [[w, s], w], [w, [s, w]], [w, [w, s]], [[s, w], w]. So all of it gives the act with counts only as (u, v) = (1, 0), s left alone (step 26d). Every other act with counts needs weights on makings: a line followed, or counts kept. **They are put in, not made.** | exact | scan A |
| **A pair of ways of one meaning is never made** (`pair_is_unmade`). Their product means nothing, and `made_never_nothing` (step 256) says no made term does. Comparing two such ways reads exactly that product's sign. So every answer step 454 adds is the value of a pair no act makes. Comparing still reads it: step 256's "the value stays native". | **Lean** (`checks/RuleOfSums.lean`, standard axioms); 84 lists of made words | scan B |
| Adding those answers over all pairs gives the square of the signed sum (`pairs_square`). | **Lean**; checked | scan B, C |
| **Which readings that add over pairs**: g(1)(n₊² + n₋²) + 2 g(−1) n₊ n₋ (`pair_reading`). It is the square of the signed sum only if an opposite pair counts −g(1) (`square_needs_minus`). Counting every pair alike gives n², where no sign shows (`counts_alike`). Counting agreements only gives n₊² + n₋². | **Lean**; every list of up to 8 signs | scan C |
| So step 454's "no sums" is the rule of sums squared. "Why ways add" becomes "why an opposite pair counts minus one". Comparing's own answer for an opposite pair is −1, so the last premise is that a reading adds comparing's answers as numbers. | reading (mine), on the theorems above | |

Against the earlier attacks:
- Lincoln said step 446 is "a representation of quantum odds by acts, not a derivation", and that the count of pairs is the square of the signed sum. Both are confirmed here, the first with the exact split into made words and weights.
- Ellis said under all of it the signed count stays the start's. Confirmed here for the act with counts: each making once, all of it cancels.

**New here:**
- Every pair answer is the value of an unmade pair, so step 454's reading sits exactly where step 256 put the literal sign: in terms no act makes and comparing reads.
- The family of readings that add over pairs is two numbers, and only "opposite counts minus" is a square of a sum with signs.

## Files

- `../checks/RuleOfSums.lean`, log `../checks/RuleOfSums.log`: `pair_is_unmade`, `pairs_square`, `pair_reading`, `square_needs_minus`, `counts_alike` (Mathlib; in `tools/run_all.sh`).
- `../checks/RuleOfSumsScan.py`, log `../checks/RuleOfSumsScan.log` (about 3 s; in `tools/run_all.sh`).
- `../checks/obl/91m_rule_of_sums.obl`, receipt `../checks/obl/receipts/91m_rule_of_sums.json`: three ways of one meaning, over the eight patterns of their signs. The three comparisons settle the pair reading; one way's sign, a name, does not. 6 judgments, each refused alone when reversed.
- `index.html` with `data.js`: turn the signs of up to six ways and see the three readings. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-rule-of-sums.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 288; `related/Grounding.md` Run AX; `STATUS.tsv` row 288; `checks/obl/README.md` row 91m. I did not edit the Pusey session's files.
