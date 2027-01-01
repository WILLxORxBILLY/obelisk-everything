# Step 252: is a thing's past, holding one twin, the carrier for the literal action?

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "Test the carrier".

**The question.** Step 244 left one signed item supplied: a carrier for the literal action. No native run reads the sign of two enacted words U and V = −U, since they turn every held thing alike (`SignOutcome.blind`). The framework session's lead (audit section 15; Ellis run 82; its twin count): a thing's past can hold [A, B] without [B, A], a held record of which order was done. "A past that picks one twin is not turned alike by U and V = −U if the pick itself is read. Test it on your countermodel chart 1, 2, 7, 11."

## Answer: no. The past carries the order of the calls, not the literal action

| Claim | Status | Where |
|---|---|---|
| The lead is right that U's and V's enactments leave different pasts, so `blind` does not apply and a native run can read the pick. | agreed | |
| Two held things are other just when their two products are opposite. So a past that holds an order picks between opposite twins, and the pick's same-or-opposite always says "opposite". | **derived**, kernel | Lean `PastCarrier.twins_opposite`; scan |
| One world, one pick reading, two literal signs: the chart pair e = {1, 2}, f = {7, 11} (V = −U) and the pair e, f' = {4, 8} (V = U) both have pasts that hold an order, [[[1, 2], 1], [[7, 11], 7]] and [[[1, 2], 5], [[4, 8], 4]], and both read "opposite". | **countermodel**, kernel | Lean `chart_anticommute`, `pair_commute`, `same_pick_two_literals`; `.obl` 81a |
| The pick depends on the past chosen: for the chart pair, [[1, 2], 1] and [[7, 11], 4] are silent, so that past holds no order. Over all 1,800 pairs of disjoint contacts, every literal class gets both readings. | **countermodel**, kernel and scan | Lean `pick_depends_on_past`; scan |
| Joined only through the contacts' own parents, the pick is the value: "opposite" for every anticommuting pair, nothing for every commuting one. That is step 244's reading of the cross parents. | **derived**, kernel and scan | Lean `local_is_value`; scan |
| For contacts that share a parent, e f e and f e f differ by −1 as literal words, but their calls are not one multiset and their made things differ in meaning: no pick meets this sign. | **derived**, kernel | Lean `braid_not_a_pick`; scan |
| Whether any native operation gives the literal action. | **open** | |

Nothing is supplied beyond H-all and the linked start of step 224: no reference, scheduler, probability, Euclidean or Hilbert structure.

**So.** A thing's past is the order record, held in a thing. It tells U's enactment from V's, as the record does, but its reading is not the literal sign: it says "opposite" for V = U as well, and it misses the braid sign. Read through the contacts' own parents it is the value (step 244). The supplied item of step 244, a carrier for the literal action, stands.

## Files

- `../checks/PastCarrier.lean`, log `../checks/PastCarrier.log` (core, no imports; about 20 s; propext only).
- `../checks/PastCarrierScan.py`, log `../checks/PastCarrierScan.log` (about 0.3 s; in `tools/run_all.sh`; coded apart from the Lean file).
- `../checks/obl/81a_past_is_the_record.obl`, receipt `../checks/obl/receipts/81a_past_is_the_record.json`: 5 judgments, each refused alone when reversed (the pick says "opposite" just when the order was swapped, so it does not settle the sign; the local past does).
- `index.html`: choose two contacts and the things t, u a past joins through; see the literal relation, whether the past holds an order, the pick, and the readings over all pasts and over local ones. `test_page.js` and `visual.log` (6 browser checks).
- `plates/01-pick.svg`, written by `make_plates.py`.
- `replay.sh`: the Lean file, the scan, the native file with its receipt and all reversals, the plate, `SHA256SUMS`; `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 252; `related/Grounding.md` Run AO; `STATUS.tsv` row 252; `checks/obl/README.md` row 81a.
