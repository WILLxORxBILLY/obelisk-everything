# Step 284: the bill's factor 1 where both sides pay

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "READ ALL RELEVANT CONTEXT ACROSS THE REPO AND SYSTEM AND CODEX AND CLAUDE SESSIONS ETC THEN DO A FUCKING MASSIVE BREAKTHROUGH AND DO NOT STOP UNTIL YOU HAVE A MASSIVE FUCKING BREAKTHROUGH FORCIBLY USING OBELISK ALGORITHM AND ROOTED IN THE OBELISK PRIMITIVES AND CORE LOGIC ETC".

**Where this sits.** Hard problem 2's bill has one question left in my lane: the factor 1 (products at most turns) beyond six answers (framework audit, section 18). Step 276 proved it when one side does not pay. This step goes where it is hardest: x used once on each side, and both sides pay.

**Plainly: this is not the breakthrough asked for.** It finds the hard core of the question, a normal form for it, a fast way to certify it, and a proof that one natural kind of proof cannot work. The question stays open.

## Result

| Claim | Status | Where |
|---|---|---|
| **The normal form.** A walk is the sum of its prefix products: P(x) = Σ_k π_k Δ_k. Here π_k is the product of its first k paid questions, each affine in x, and Δ_k is how what it is left with changes when it first fails one step later. So the reading of two walks is Σ_(k,l) π_k ρ_l B(Δ_k, E_l): a bilinear form in the two walks' prefix products. Its inner entries are constants, its last row and column are affine, and it has degree at most p + q + 2 (p + q + 1 with no fixed turns). | **on paper (mine)**; checked exactly on 300 random pairs of walks (paid and fixed turns, every x); `.obl` `90m` | scan A |
| **The hard core is where both sides pay.** 62 random comparings with 7 answers where both sides pay (p + q = 7, or 6 with one fixed turn): 34 are read with at most turns products, and 28 are not settled within the budgets. Step 276's random trees had 3 unsettled in 120. | circuits checked by evaluation; the page checks them again | scan C |
| **A new certificate: the shaped search.** All 34 were found by asking a SAT solver for a circuit whose every product has one paid step's own question as its first input. That takes seconds where the unconstrained search ran minutes without an answer. | circuits checked | scan C |
| **No proof by a pure chain.** A pure chain pays one product per paid step: W_i = m_i (A_i + W_{i−1}), with the questions in each walk's inside-out order, merged in any order, A_i affine, and the output an affine function plus any of the W_i. Whether one exists is a linear condition, decided exactly by elimination. None exists for 8 of 20 comparings with p = 3, q = 2, 16 of 20 with 3, 3 and 13 of 20 with 4, 2 (1 of 20 with 2, 2; 4 of 20 with 5, 1). Yet at 4, 5 and 6 answers the published tables already give at most turns products. So if the factor 1 holds where both sides pay, its proof is not a pure chain. | exact | scan B |
| The factor 1 where both sides pay, beyond six answers. A countermodel would be a function of 7 answers needing 8 products. The literature has none: "no specific δ-variable function has yet been proven to have multiplicative complexity larger than δ − 1 for any δ" (Dessouky et al., NDSS 2017, quoting Turan and Peralta 2014). Later Çalık, Sönmez Turan and Peralta (2019) exhibited functions needing exactly as many products as variables, and none needing more. | **open** | |

## Files

- `../checks/BothPayScan.py`, log `../checks/BothPayScan.log` (about 2 s; in `tools/run_all.sh`), and `../checks/BothPayCircuits.json`: the 62 comparings (seed, position, two walks, reading) with a circuit for 34.
- `find_circuits.py`: how the circuits were found (needs `python-sat`; not part of the replay). It reproduces the stored runs exactly.
- `../checks/obl/90m_both_pay.obl`, receipt `../checks/obl/receipts/90m_both_pay.json`: two walks that both pay, eight cases. The reading is the sum of the six terms of the normal form, and the first walk's terms alone are not the reading. 2 judgments, each refused alone when reversed.
- `index.html` with `data.js`: the pure-chain counts, and every comparing with its outcome; each stored circuit can be checked in the browser. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-both-pay.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 284; `related/Grounding.md` Run AW; `STATUS.tsv` row 284; `checks/obl/README.md` row 90m.
