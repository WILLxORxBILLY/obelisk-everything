# The record's algorithm as the executor of a contract (Dec 29)

Agent-written, 2026-12-29 (UTC). Billy: "keep going". Check: `../tools/algorithm_executor_check.py` (log beside it). Builds on `CONTRACTS.md`, which audit N4 is checking now; this file goes to its own audit before it is reported.

## The record's algorithm
The record's own statement of the Obelisk algorithm (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28`, l.10706 to 10711):
1. Specify what is admissible.
2. Specify what survives observation.
3. Find two possibilities that collide.
4. Determine whether they disagree on something required.
5. Derive the least additional distinction that separates them.
6. Repeat after composition.

On targets the same text says (l.10685): "A comparison table can supply alternatives, questions and records simultaneously. Composition can generate new contexts. The system's own internal relationships can provide the targets." And it adds: "But we cannot silently eliminate these roles merely by giving them the same name."

## Running it on its own start
- **The requirement (step 4), a reading.** "Every distinction among what is present is recorded." That uses the table's own relationships as the target, in the text's sense. Read two ways, as the two contracts of `CONTRACTS.md`:
  - **M:** distinctions between meanings (F13: "Equality of meaning is profile equality");
  - **I:** distinctions between items.
- **A collision (step 3), a reading.** A required distinction not yet recorded. Two possibilities that differ only on it are not told apart by the record, and the requirement tells them apart.
- **"Least" (steps 3 and 5).** The least such collision first. This is .obl's canonical order used for its stated purpose: "Every collision refutation selects the lexicographically least twin pair" (`DICTIONARY.md`, core invariant 5). Earlier files used the same order to choose acts in general, and that was a reading (`OBL-TIEBREAK.md`; audit M).
- **Recording a distinction (step 5).** Perform `produce` on the pair and keep the witness. The act form and enlistment are named ingredients, as in `CONTRACTS.md`.
- **Step 6.** Each new item can make new distinctions owed, and the loop repeats.

## Results
Every comparison table up to 6 items with an edge, up to isomorphism (202 starts):

| Requirement | Run least first |
|---|---|
| **M**, meaning distinctions | ends in all 202 starts, after exactly as many acts as the closure has positive meaning pairs; final counts are the start count plus the number of positive meaning pairs that produce the meaning (202 of 202) |
| **I**, item distinctions | never ends. In all 202 starts every step is led by the first actor a, and the pair (j, a + j), owed after the first act (a, j), is never performed (within 300 acts) |

**Proofs.**
- **M ends.** The closure is finite, so it has finitely many meaning pairs, and each is recorded once. The counts are forced in any order (`CONTRACTS.md`, K4).
- **I starves (j, a + j).**
  - After (a, j) the new item t = a + j compares positively with a, and every later product of a with an item gives a new positive partner of a.
  - Pairs led by a always come first in the canonical order, so a leads every step (`OBL-TIEBREAK.md`, result 2).
  - The pair (j, t) is positive (B(j, t) = B(j, a) = 1), owed, and led by j, so it is never performed.

## What this shows
- **Run on its own start, with the target the record itself allows, the record's algorithm can carry out only the meaning version.** It ends, and its final counts are forced: for one qubit 0.4, 0.4 and 0.2; for the triangle exactly 1/3 each; for the path of 4, 4/34 and 3/34.
- **The item version is beyond it.** It owes pairs for ever, and the algorithm's own least-first rule starves some of them. An endless run that honors every owed pair needs a fair scheduler. The algorithm does not supply one, and nothing in the frame forces one.
- **The algorithm is a finite refinement, not endless enactment.** This agrees with what the record says of the bare frame: the static algebra need not "initiate execution or authorize a particular next action" (the Palomar study's table, `ENLISTMENT.md` §2).

## Limits
- Three readings carry the result: the requirement ("every distinction ... is recorded"), the mapping of a collision to an unrecorded required distinction, and the meaning-versus-item choice. The act form and enlistment are named ingredients.
- Starts up to 6 items; I is checked over 300 acts, with the proof above.
