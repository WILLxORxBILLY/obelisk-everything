# Step 248: under H-all, one source is forced, not one bill

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "Bill in forced rounds".

**The question** (the framework session, for hard problem 2, one common implementation): "under forced rounds, what is the common bill? Is it forced to be the acts per round, the count of the register, or the products of your step 220? ... In forced rounds, is each of those [linked starts, the cycle holonomy and the parting at one comparing] one reading of a round end, so that one source and one bill are forced? Prove it or find the split."

**What "forced rounds" means now.** The audit withdrew one common moment (sections 14a, 14b). What stands: H-all is supplied (every act of two things that are other is done, in both orders), and a round end is a depth class, all things of depth at most d, fixed by the things alone. Its record keeps each thing's meaning, sign and depth (Turok's Common_12, reported). This step works in that setting.

**Three bills.** The *round bill*: the acts up to a round end. The *register's count*: the products a reading needs on the cases the round end holds (step 224: a cost is a cost on its cases). The *word bill*: the acts of the reading's own word (step 240: products stay below it when x is used once).

## Answer: one source is forced; the bill splits between two records

| Claim | Status | Where |
|---|---|---|
| The round bill is a count of the round end, one number for every reading: 2, 10, 90 acts up to round ends 1 to 3 for one pair; 8, 80, 3648 for two pairs and one link. | **derived** (kernel) | Lean `RoundBill.round_bill_bare`, `round_bill_linked`; scan |
| Linked starts are one reading of a round end: 5, 9, 14, 15 meanings with the link, 4, 6, 6, 6 for pairs alone. The source is forced: one that links its pairs. | **derived** (kernel) | Lean `round_bill_linked`, `pairs_alone`; scan (also three pairs and two links: all 63 meanings at round end 4) |
| The register's count is a reading of the round ends: step 220's p1 q1 + p2 q2 costs 0, 1, 2, 2 on the cases of round ends 0 to 3 of the linked start, and 0 at every round end of pairs alone. | **derived** (kernel) | Lean `cost_rises`, `alone_free`; scan, by elimination |
| The word bill is not: [[[x, y], x], x] and [[[x, y], x], [y, [x, y]]] have the same meaning, sign and depth, and 3 and 5 acts. On the linked start 28 of the 63 records at round end 3 hold two bills. The record fixes only the parity; the makers' acts fix the rest. | **countermodel** (kernel) | Lean `record_misses_word`; scan; `.obl` 79a |
| The holonomy is not: from round end 2 every meaning is held with both signs, the held [x, [z, x]] is −z, and lifting the contact x, z from z or from −z gives holonomy −1 or +1 (step 236). | **countermodel** (kernel) | Lean `both_signs`, `holonomy_choice`; scan |
| The parting at one comparing: at round end 2 of the linked start, 220's reading has register count 2 and word bill 5; the round bill is 80. The count is in the round-end record, the word bill only in the record of acts. | derived from the rows above | |
| Whether the least word bill over the words of one record is a reading of the round end. It is not always the depth. | **open** | scan |

Nothing is supplied beyond H-all: no clock, scheduler, probability, Euclidean or Hilbert structure.

**So.** One source is forced: a linked start, seen at the round ends. One bill is not. The round bill belongs to the world. The register's count belongs to a reading on the round end's cases. The word bill and the holonomy belong to the record of acts, which the round end does not keep; that is Turok's finding (the round end fixes neither makers nor first maker) applied to the bill. What ties a reading's two bills is step 240: products below acts, when x is used once.

## Files

- `../checks/RoundBill.lean`, log `../checks/RoundBill.log` (core, no imports; about 60 s; axioms: propext only).
- `../checks/RoundBillScan.py`, log `../checks/RoundBillScan.log` (about 0.2 s; in `tools/run_all.sh`): every thing built as a word and counted one by one; the count by elimination; the records; both signs; the holonomy from held copies; the native file regenerated.
- `../checks/RoundBillObl.py` writes `../checks/obl/79a_one_record_two_bills.obl` (the 92 things of one pair's round end 3; 8 judgments, each refused alone when reversed); receipt `../checks/obl/receipts/79a_one_record_two_bills.json`.
- `index.html`: choose a start and a round end; see the round bill, the meanings, the register's count, the records with two word bills, and the holonomy from z or −z. `test_page.js` and `visual.log` (7 browser checks).
- `plates/01-bills.svg`, written by `make_plates.py`.
- `replay.sh`: the Lean file, the scan, the native file with its receipt and all reversals, the plate, `SHA256SUMS`; `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 248; `related/Grounding.md` Run AN; `STATUS.tsv` row 248; `checks/obl/README.md` row 79a.
