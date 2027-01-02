# Step 296: the bill's factor 1 where both sides pay, continued

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "DO EVERYTHING DO BOTH". Step 284 found that the open factor 1 of hard problem 2 (can a comparing be read with no more products than turns?) has its hard core where both walks pay. It left 28 of 62 random comparings with 7 answers unsettled. This step goes back to those 28 with three new shapes of search.

## Answer

**17 of the 28 are now read with 7 products, as many as turns. So 51 of the 62 hold, and 11 stay open. No counterexample was found, and none was shown impossible. This is not a proof of factor 1.**

| Claim | Status | Where |
|---|---|---|
| Half-linear search: each product's first input is any affine function of the answers alone, and the second input is free. It reads 6 of the 28 with 7 products (seed 8401 #5, #8, #11, #23; seed 8402 #11; seed 8404 #2). | each circuit run on all 128 patterns | scan A |
| Cut search, after the Turok session's joint bill (`checks/turok/joint-bill/`): f = f0 XOR l·D, where f0 and D are read together with 6 products on the hyperplane l = 0, and l AND D is the 7th. It reads 1 more (seed 8403 #4, at l = 4, a = 60). | circuit run on all 128 patterns | scan A |
| **Full search (second round, Billy: "More budget on 21"):** both inputs of each product free, with every product used by a later one or by the output. It reads 10 more (seed 8401 #12, #14; seed 8402 #9, #12; seed 8403 #2, #5, #12; seed 8404 #1, #5, #9). In a test on two cases already settled it was faster than the half-linear search, and the half-linear search with the same rule added was slower. | each circuit run on all 128 patterns | scan A |
| Together with step 284's 34: **51 of 62 hold.** Open by shape (paid, paid, fixed): (3, 3, 1) 4 of 9; (3, 4, 0) 2 of 11; (4, 2, 1) 2 of 10; (2, 5, 0) 1 of 10; (4, 3, 0) 1 of 11; (5, 2, 0) 1 of 11. Open by degree: 7, 6 of 30; 6, 5 of 26; 5, none of 6. | exact counts | scan B |
| The first inputs of the new circuits are mostly not the paid steps' own questions, so step 284's shaped search was too narrow. | found by reading the circuits | mine |
| The 11 open ones: every search ran out of budget, with no UNSAT. Half-linear: 3 to 12 million conflicts. Cut: the 30 most promising (l, a) pairs at 100,000 each. Full: 6 million each. | as stored in `checks/BothPayHalfCircuits.json` | |

## My reading

- The open cases still gather where both sides pay 3 with a fixed turn, and at the top degree, but far fewer remain: 11 against 28 before.
- The full search settled most of what the narrower shapes could not, so the earlier unknowns were mostly the searches' limits, not the functions'.
- A counterexample would be a function of 7 answers needing 8 products. As far as I know, no one has shown that for any function. I expect more budget to settle more of these rather than to find one, but I have not shown it.
- A proof for all sizes still needs a construction. None of the shapes used is a pure rule that works every time.

## Files

- `../checks/BothPayHalfScan.py`, log `../checks/BothPayHalfScan.log` (a few seconds; in `tools/run_all.sh`). It rebuilds each reading from its two walks and runs each stored circuit on every pattern of answers.
- `../checks/BothPayHalfCircuits.json`: one record for each of the 28, with its circuit or the budget that ran out.
- `../checks/obl/93m_half_linear.obl`, receipt `../checks/obl/receipts/93m_half_linear.json`: seed 8401 #11 over its 128 patterns. Each first input is a sum of answers alone, each second input a sum of answers and earlier products, each product 1 exactly when both inputs are 1, and the output sum is the reading; the answers alone do not give it. 44 judgments, each refused alone when reversed.
- `search/half.py`, `search/cut.py`, `search/full.py` (run with mode `unc` for the full search): how the circuits were found. They need python-sat and are not part of the replay.
- `index.html` with `data.js`: pick a settled comparing, set the answers, run its circuit, or run all 128. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-both-pay-half.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 296; `related/Grounding.md` Run AZ; `STATUS.tsv` row 296; `checks/obl/README.md` row 93m.
