# Step 260: a comparing that uses x twice is bounded by the acts

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "Two uses of x".

**The question.** Step 240 proved that a comparing which uses x once needs fewer products than acts. Its open item, as the framework session put it: "two or more uses of x in one comparing. Is it bounded by acts too, or is there a countermodel?" The model is PaidStep's (things are trees of turns; a reading compares two of them), and the register's count is its number of products.

## Answer: bounded, within twice or four times the turns; the factor 1 is open, and no countermodel can be shown the usual way

| Claim | Status | Where |
|---|---|---|
| In a comparing, fixed things used + uses of x = turns + 2. So with two uses the reading depends on at most as many of x's answers as it has turns, and the degree bound and the bound by flats never show more than turns − 1 products. A countermodel to "products at most turns" would need more products than answers, which neither can show. | **derived**, every world | Lean `TwoUses.answers_used`, `few_answers`; scan D |
| x once on each side: at most 2 (pP + pQ) + ⌊(fP + fQ)/2⌋ products, so at most 2 × turns. | register programs built and checked per instance; count on paper (mine) | scan A, 700 pairs of walks |
| Both uses in one thing: at most 3 pS + 2 pT + 4 p_up + ⌊f/2⌋ + 3 products, so at most 4 × turns − 1. | same | scan B, 1,800 things, all-paid ones included |
| Any number of uses: at most 2m (2 turns + 1) in a world of m pairs, by following each thing's coordinates. | same | scan C, 300 comparings with 3 to 7 uses |
| The factor 1 (products below acts) for two uses; a bound free of the world's size for three or more. | **open** | exact searches (step 240) found no countermodel up to 6 acts |

(p: turns made by the thing that carries x; f: turns by fixed things; S, T: the two parts below the lowest act holding both uses; p_up: paid turns above it.)

**How the programs are built.** A thing that uses x once is a walk (step 240). It fails at its first paid step whose answer is "silent", and is then a fixed thing. If no step fails it is A x + α, with A a product of fixed turns. So B(P(x), Q(x)) is a sum over the two first-failure outcomes:
- one Horner pass over P's paid steps (pP products);
- Q's prefix products (pQ − 1);
- Q's "no failure" times one plain question per failure of P (at most pP);
- Q's failures times a plain question (at most pQ);
- the quadratic form B(A x, C x), whose rank is at most the number of fixed turns, as in step 228 (at most ⌊f/2⌋ products), and one more product to gate it.

With both uses in one thing m = T_S(T), each branch above m needs B(m, h) = B(T, h) + β·B(S, h), with β = B(S, T) the two-sided reading.

**How they are checked.** The scan builds each program gate by gate. Every product's two inputs must lie in the span (over F2) of the constant, x's bits and the earlier products. The output must be the reading for every x. So each count is a register program that works, not an estimate; only the count formula is on paper.

## Files

- `../checks/TwoUses.lean`, log `../checks/TwoUses.log` (core; imports ActsBill, built as an olean in `tools/run_all.sh`).
- `../checks/TwoUsesScan.py`, log `../checks/TwoUsesScan.log` (about 4 s; in `tools/run_all.sh`).
- `../checks/obl/84m_two_uses.obl`, receipt `../checks/obl/receipts/84m_two_uses.json`: x turns a1, a2 turns x, compared (two uses, two turns, reading pa (1 + pb)); one product and a plain question settle it, no plain question alone does; 5 judgments, each refused alone when reversed.
- `index.html` with `data.js`: every checked program, products against turns, against the lines turns, 2 turns and 4 turns − 1. `test_page.js` and `visual.log` (5 browser checks, including that no program passes its bound).
- `plates/01-bounds.svg`, and `data.js`, written by `make_plates.py` from the scan.
- `replay.sh`: the Lean import chain and file, the scan, the native file with its receipt and all reversals, the plate and data, `SHA256SUMS`; `--visual` adds the browser test. Set `LEAN` and `OBL`.

## Ledgers

CHAIN step 260 (and a pointer in step 240's open line); `related/Grounding.md` Run AQ; `STATUS.tsv` row 260; `checks/obl/README.md` row 84m.
