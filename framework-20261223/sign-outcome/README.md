# Step 244: can the sign of two enacted words be read as an outcome, natively?

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "Sign as outcome".

**The question.** The framework session's audit (`closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 13) lists, among what is still supplied: "The reading of a sign as an outcome, if that is wanted beyond a held fact. That means the two-sector control of the cover." The framework session asked: on the linked world of steps 224 to 236, can that reading be done natively, "with one more act and a comparison of held things, as Pusey's 282 does for made things, with no two-sector control? If yes, the supplied column loses its last signed item. If no, give the smallest countermodel."

**The cover's setting** (COHERENT-CONTACT-COVER at `32e210f90`, section 5): two literal words U, V with the same signed action, V = s U. A supplied two-sector control reads s. "If ordinary conjugations are the only admitted probes, the two phases remain exactly indistinguishable."

## Answer: no as an outcome; yes as a held fact; what is missing is the literal action

| Claim | Status | Where |
|---|---|---|
| A native run (start from held things, make held things from two, turn held things by enacted words, read any comparison of two held things) reads alike for any two words that turn every held thing alike. So it never tells V = −U from V = U. | **derived**, every world (no axioms) | Lean `SignOutcome.blind` |
| Smallest countermodel: on the chart 1, 2, 7, 11 of the linked world, U = e f, V = f e (e = {1, 2}, f = {7, 11}). V = −U; both turn all 32 held things alike; 282's reading of the turn results says "same". | **countermodel**, kernel-decided | Lean `collision`, `no_native_reading`, `says_same` |
| It is the smallest: over all 72 contact graphs on three and four marks, no collision with 0 or 1 contact; 2 calls need two disjoint contacts; shared marks need 3 (e f e against f e f). Pairs alone have no chart of three (step 232). | computed | `SignOutcomeScan.py` part 2 |
| The made things never carry the sign: for all 16 cross blocks, the lifts have a sign only when the block is constant, and then the made things are silent, so their two orders give the same word. | **derived**, kernel-decided | Lean `exclusive` |
| The cross parents carry its value: [x1, x3] against [x3, x1] is "opposite" just when the lifts anticommute. With the record of which pairs were swapped, one more act and one same-or-opposite give the value. In forced rounds both orders are held already. | **derived**, kernel-decided | Lean `parents_carry`, `silent_block`; `.obl` 77a |
| 282's way fails here because the enacted word is never a held thing: U h is four words for every held h, and V h = −U h. The two-sector control's outputs (U + V) x/2 and (U − V) x/2 are 282's same-or-opposite applied to the literal actions. | **derived**, kernel-decided | Lean `not_held`, `two_sector` |
| Whether a carrier for the literal action can come from the primitives. | **open** | |

Nothing is supplied here: no reference, scheduler, probability, Euclidean or Hilbert structure. The lifts and their enactment are the cover's own hypotheses; this step tests them and does not derive them.

**For the audit's table.** In the signed-reference row, the *value* moves to "derived": the record and one reading of the cross parents give it, or the pair [x, y], [y, x] that forced rounds hold. *Observing* it in what the words do is impossible natively (the countermodel), and needs a carrier for the literal action. No native continuation uses that carrier, since every one factors through the signed action. So the supplied item narrows from "a two-sector control and a same-action reference" to "a carrier for the literal action". The same-action reference (V, made from the same contacts) is native, and so is the comparison.

## Files

- `../checks/SignOutcome.lean`, log `../checks/SignOutcome.log` (core, no imports; about 30 s; `blind` uses no axioms, the rest propext).
- `../checks/SignOutcomeScan.py`, log `../checks/SignOutcomeScan.log` (about 0.2 s; in `tools/run_all.sh`). Part 6 recomputes the native file's reads from the algebra.
- `../checks/obl/77a_sign_not_an_outcome.obl`, receipt `../checks/obl/receipts/77a_sign_not_an_outcome.json`: 7 judgments, each refused alone when reversed.
- `index.html`: choose the cross block and type two words in e and f; see the literal words, the turns, 282's reading, the made things, the cross parents and the two-sector outputs. `test_page.js` and `visual.log` (5 browser checks).
- `plates/01-sign.svg`, written by `make_plates.py`.
- `replay.sh`: runs the Lean file, the scan, the native file with its receipt and all reversals, regenerates the plate, and checks `SHA256SUMS`; `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 244; `related/Grounding.md` Run AM; `STATUS.tsv` row 244; `checks/obl/README.md` row 77a.
