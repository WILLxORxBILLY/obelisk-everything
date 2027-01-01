# Step 268: the open lines of steps 228 to 264, settled where they can be

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "KEEP GOING LEAVE NOTHING OPEN".

I took every open line in my steps 224 to 264 in turn. Four are settled by proof or an exact count. One is settled up to six answers. Two stay open, and each has its reason.

## Result

| Open line | Now | Status | Where |
|---|---|---|---|
| 228: is every function of degree two one comparing and a plain question, for more than six answers? | Yes, for every number of answers. S with B(x, Sy) = A(x, y) splits into two S-invariant halves that hold no comparison inside, where S = diag(T, T^t). Taussky and Zassenhaus (Pacific J. Math. 9, 1959, 893-896) give a symmetric H with HT = T^t H, and R0 = [[I,0],[HT,I]][[I,H^-1],[0,I]] is a product of turns with R0 + R0^-1 = S. At most 3m^2 - m turns. | **on paper (mine)**, one step cited; run and checked: all forms for 2, 4 and 6 answers, samples for 8, 10 and 12 | scan A |
| 232: how do contacts on dependent parents compose? | Two invertible lifts commute up to a number just when the four comparisons are alike (this needs independent parents) or the two contacts make the same thing. In the second case the comparisons are mixed, yet a relation always holds, and which one flips with the product of the four signs. On a shared parent, or when three add to nothing: never. | **on paper (mine)**, any world; all 3540 ordered pairs of contacts on two pairs, 16 sign choices, squares -1 and +1; three pairs sampled | scan B, `86m` |
| 248: is the least word bill a reading of the round end? | No. In the world of three pairs and two links, the records (29, +) and (35, +) both first come at round end 3, with least bills 3 and 7; that round end holds every least bill from 3 to 7. | **exact count**, checked against step 248's word-by-word count | scan C |
| 244, 252, 256: can the literal action, or an act between silent things, come from the primitives? | No. Every mix of acts is a made term, and `made_never_nothing` says no made term means nothing; the sign lives only in terms that mean nothing. It can only be added, and that is Billy's choice. | reading (mine), from step 256's Lean | |
| 260, 264: is the factor 1 (products at most turns)? | Yes when the reading depends on at most six answers: by `answers_used` it depends on at most turns + 2 - uses of them, and Çalık, Sönmez Turan and Peralta (Cryptography and Communications 11, 2019, 93-107) state in their abstract that "n-variable Boolean functions can be implemented with at most n −1 AND gates for n ≤ 5" (Turan et al.) and "any 6-variable Boolean function can be implemented using at most 6 AND gates". So two uses and at most six turns, or three or more uses and at most seven, need at most turns products. | **on paper (mine)** from Lean and the cited results; the tables are not rechecked here | |
| 260, 264: the factor 1 beyond six answers; a bound linear in the acts for any number of uses | **Open.** A countermodel must show a reading that needs more products than it has answers; degree and flats cannot (step 260's barrier), and counting shows such functions exist, not that a program makes one. A proof needs a construction whose cost does not grow with the uses; I found none. | open | |

## Files

- `../checks/OpenSweepScan.py`, log `../checks/OpenSweepScan.log` (about 14 s; in `tools/run_all.sh`).
- `../checks/obl/86m_same_thing_made.obl`, receipt `../checks/obl/receipts/86m_same_thing_made.json`: the contacts on 1, 2 and on 5, 6 make the same thing 3 with mixed comparisons. Over the 16 sign choices, the product of the signs settles the relation; the comparisons do not, and neither do one lift's signs. 5 judgments, each refused alone when reversed.
- `index.html` with `data.js`: the ledger, the sign explorer for step 232, and the least bills of step 248 by world. `test_page.js` and `visual.log` (7 browser checks).
- `plates/01-sweep.svg` and `data.js`, written by `make_plates.py` from the scan.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 268, with pointers added to the open lines of steps 228, 232, 244, 248, 252, 256, 260 and 264; `related/Grounding.md` Run AS; `STATUS.tsv` row 268; `checks/obl/README.md` row 86m.
