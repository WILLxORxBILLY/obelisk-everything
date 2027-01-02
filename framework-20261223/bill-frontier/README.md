# Step 276: the bill's two open questions, pressed

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "Start bill questions". The two questions, as the framework session's map lists them for hard problem 2 (`closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 18):
- Is the factor 1 (products at most turns) true beyond six answers?
- Is there a bound linear in the acts for any number of uses of x?

Step 268 settled the factor 1 up to six answers.

## Result

| Claim | Status | Where |
|---|---|---|
| **The factor 1 for a whole class.** If every paid turn of a comparing is on one side (the other side is x turned only by fixed things), a Horner chain over the paid steps, ending in one quadratic form, reads it with at most (paid turns) + ⌊(fixed turns)/2⌋ products, whatever the number of answers. This improves step 260's 2 × (paid turns) for this class. In 147 of the 400 comparings built, the count equals degree − 1, so it is the least possible there. | **on paper (mine)**; each program built gate by gate and checked | scan A, `88m` |
| **No countermodel beyond six answers among 118 comparings.** 82 with 7 answers (7, 8 or 9 turns; 2, 3 or 4 uses) and 36 with 8 answers (8 turns, 2 uses), random trees with meetings and walks. Each has a circuit with at most as many products as turns. A SAT search found them; the scan rebuilds each comparing from its two trees, projects its reading onto its answers, and runs the stored circuit on every input. The page does the same in the browser. | circuits checked by evaluation | scan B |
| **Two comparings not settled.** 7 answers, 9 turns, 4 uses, degree 6 and 7: the search did not finish in the time given. They are kept in the file, with no circuit, and the scan names them. (A third of the same size first looked hard; a longer search found 8 products for its 9 turns.) | open | scan B |
| **What a countermodel to the factor 1 must be.** With two or more uses a reading depends on at most turns + 2 − uses ≤ turns answers (`TwoUses.answers_used`). So a countermodel is a function with more products than answers. The literature I checked certifies at most as many as the variables: Çalık, Sönmez Turan and Peralta (Cryptography and Communications 11, 2019) show every function of n ≤ 5 variables needs at most n − 1 products and of 6 at most 6, exhibit 6-variable functions that need exactly 6, and show that x7·f needs 7. Counting gives functions of 7 or more variables that need at least n. I found none certified to need more than n. | on paper (mine), with the cited results | |
| **What a countermodel to a linear bound must be.** Products ≤ c·acts fails only for readings with more than c·N products, N ≤ acts their answers. A family of them given by a rule is computable in polynomial time, and a circuit over all two-input gates needs at least as many gates as products. So for c above 3.1 such a family would beat the best lower bound known for any explicit function: 3.1n − o(n) (Li and Yang, STOC 2022, "3.1n - o(n) circuit lower bounds for explicit functions"; called the state of the art in Carmosino, Dang and Jackman, arXiv 2604.23958, 2026). | on paper (mine), with the cited results | |
| The factor 1 beyond six answers, and a bound linear in the acts for any number of uses. | **open** | |

**So.** The factor 1 now holds for every comparing whose paid turns are all on one side, and for every one of 118 random comparings with 7 or 8 answers. Two are not settled. A countermodel to either question would be a new result about circuits: a function needing more products than it has variables, or, for a linear bound with a large constant, a new explicit circuit lower bound. A proof needs a construction that does not pay twice for paid turns on both sides. Step 260's pays 2 per paid turn; the one-side chain pays 1.

## Files

- `../checks/BillFrontierScan.py`, log `../checks/BillFrontierScan.log` (about 2 s; in `tools/run_all.sh`), and `../checks/BillFrontierCircuits.json`: the 120 comparings (seed, position, two trees, turns, uses, answers, reading), with a circuit for 118.
- `find_circuits.py`: how the circuits were found (needs `python-sat`; not part of the replay). It reproduces the stored runs exactly.
- `../checks/obl/88m_one_side_paid.obl`, receipt `../checks/obl/receipts/88m_one_side_paid.json`: a comparing with its paid turns on one side, four answers, degree 4. The last Horner product and one plain question settle the reading; neither does alone. 6 judgments, each refused alone when reversed.
- `index.html` with `data.js`: every stored circuit, checked in the browser on every input; the one-side counts. `test_page.js` and `visual.log` (5 browser checks).
- `plates/01-bill-frontier.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 276, with pointers from the open lines of steps 264 and 268; `related/Grounding.md` Run AU; `STATUS.tsv` row 276; `checks/obl/README.md` row 88m.
