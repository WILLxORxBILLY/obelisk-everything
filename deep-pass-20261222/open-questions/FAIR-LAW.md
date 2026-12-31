# Do the process weights meet the fair law as the rank grows? (Dec 31)

Agent-written, 2026-12-31 (UTC). Billy: "keep going, forcibly answer the next open question". This answers the Open item in `../STATE.md`: "Whether the process weights meet the finite-law fair law (2^−length) as the rank grows, and what the missing zero meaning means there." Check: `../tools/fair_law_check.py` (log beside it). This file goes to its own audit before it is reported.

## The question, made exact
- **The fair law.** The finite-law theorem (`3-studies/memory-and-records/continuation-readout/finite-law/README.md` l.3) starts: "Let F be a normalized, splitting, strictly positive real weight on binary return words." Its conclusion: "F(w) = 2^(−|w|)   for every finite word w." So every binary word of length k has weight 2^(−k).
- **The process weights.** Equal weight on the family of meanings the process reaches.
  - From one item per member, the round process keeps it (`MEASURE-FROM-THE-PROCESS.md`).
  - From other connected starts with more than 3 meanings it tends there (checked, not proved).
  - These weights rest on the session-built process S0 to S6 and the counting convention S2. They are not forced by the register (`../PREMISE-LEDGER.md`).
- **A word.** The readings of one meaning, drawn with those weights, by k probes that are linearly independent.
  - Comparing these words with the theorem's words is the comparison `MEASURE-FROM-THE-PROCESS.md` already makes ("near-fair single readings, off by the missing zero meaning"). It is a reading of the theorem's "words".
  - Dependent probes cannot give a fair law. A probe that is the sum of two others always reads the sum of their readings (`many_readings_check.py`).
- **The families.** The classified connected families (observatory O038; `contraction_ratio_check.py`):
  - the full family (every nonzero meaning);
  - the two quadratic sets (the meanings where a hyperbolic or an elliptic quadratic form refining the comparison is 1);
  - edges on N marks (pairs of marks, compared by the parity of their overlap).

  The space has even dimension d, the rank, with N = 2^d meanings counting zero.

## The answer, family by family
**Full family: yes, as the rank grows, and the whole difference is the missing zero meaning.**
- k independent probes split all N meanings into 2^k equal groups, one per word, because the comparison is nondegenerate.
- The zero meaning reads the all-silent word, and the process never holds it:
  - `produce` acts only on positive pairs, and p + q is never zero when p and q compare positively;
  - a turn fixes zero and sends nonzero meanings to nonzero meanings.
- So every word has count N/2^k, except the all-silent word, which has one fewer. The process law is exactly the fair law with "nothing" removed: the fair law conditioned on a nonzero meaning.
- Its distance from the fair law (total variation, from those counts) is (1 − 2^−k)/(N − 1). That falls to 0 as the rank grows.
- At length k = d, the all-silent word has weight 0. So at the longest length the rank allows, the process law is not strictly positive. That is exactly the finite-law theorem's premise "strictly positive" failing. The zero meaning is the one word the process never reads.

**Quadratic sets: yes, as the rank grows, but more slowly.**
- A single probe a reads 1 with weight 1/2 + s × 2^(d/2 − 1)/(2|S|), where s = ±1. The sign depends only on whether the quadratic form is 1 at a, and on the form's type.
  - *Proof:* Q(m + a) = Q(m) + Q(a) + B(a, m). So summing (−1)^(Q(m) + B(a, m)) over all m gives ±2^(d/2), and half of that, with the opposite sign, is the sum of (−1)^B(a, m) over the set S where Q = 1.
- Every word of k independent probes is within 2^(d/2 − 1)/|S| of 2^−k. This follows from the same sums, over the 2^k − 1 nonzero combinations of the probes.
- Since |S| is about 2^(d − 1), the gap is about 2^(−d/2). It shrinks, but much more slowly than the full family's, which is about 2^(−d).

**Edges on N marks: no.**
- A probe that is one pair of marks reads 1 exactly on the pairs sharing one mark with it. That is 2(N − 2) of the N(N − 1)/2 pairs, a weight of 4(N − 2)/(N(N − 1)), which falls to 0 as the rank grows.
- So the word "1" of length 1 does not tend to weight 1/2 for that probe.

## Least witnesses
- **Full family, F2's minimal pair** (rank 2, N = 4, three meanings): one probe reads 1 with weight 2/3, not 1/2. With two independent probes, the words 01, 10 and 11 have weight 1/3 each and 00 never occurs; the fair law gives 1/4 each. The distance, 1/4, is the fair weight of the zero meaning.
- **Quadratic, elliptic at rank 4** (10 meanings): single probes read 1 with weight 2/5 or 3/5.
- **Edges, 7 marks** (rank 6, 21 meanings): a pair probe reads 1 with weight 10/21. With 31 marks it is 58/465, about 0.12.

## Results (checked, exactly, by counting; `fair_law_check.py`)
| Family | Ranks checked | Result |
|---|---|---|
| full | 2, 4, 6, 8, 10 | word counts N/2^k, all-silent one fewer, for every probe set tried (k up to 4); all-silent word of length d never read; distance (1 − 2^−k)/(N − 1): 1/6, 1/30, 1/126, 1/510, 1/2046 for k = 1 |
| hyperbolic quadratic | 4, 6, 8, 10 | single-probe weights 1/3 or 2/3, 3/7 or 4/7, 7/15 or 8/15, 15/31 or 16/31, as predicted; largest word deviation (k ≤ 3) within the bound |
| elliptic quadratic | 4, 6, 8, 10 | 2/5 or 3/5, 4/9 or 5/9, 8/17 or 9/17, 16/33 or 17/33, as predicted; within the bound |
| edges | 5 to 31 marks | pair-probe weight 4(N − 2)/(N(N − 1)) exactly: 3/5, 10/21, 7/18, 18/55, 26/105, 19/105, 58/465 |

## Verdict (force over every family, rank and independent probe set)
- **Meets the fair law as the rank grows:** Forced yes for the full family and the quadratic sets. Forced no for the edges families.
- **Equals the fair law at some finite rank:** Forced no, in every family.
- **The missing zero meaning:** Forced. In the full family it is the whole difference: the process law is the fair law conditioned on "what is read is not nothing". The weight it removes from the all-silent word of length d is the zero meaning's own fair weight, 1/N. At that length it is also where the process law stops being strictly positive, the premise the finite-law theorem needs.

## What was already known
- That every pattern of k independent readings in the full family is equally likely except "silent to every probe", which is one short: `many_readings_check.py` (N = 16 and 64), and STATE's line "the weight knows only that what is read is not nothing".
- The full family's pairwise covariance, −N/(N − 1)²: `MEASURE-FROM-THE-PROCESS.md`, "Two readings at once".
- That the joint law of two or three readings is fixed by comparisons and sums in every family: `probe_relations_check.py`.
- That reversible turns fix zero, so reaching zero needs "a separate, lossy step": `open-questions/README.md`, q4-008 and q4-009.

New here:
- the limit as the rank grows, with the exact distance;
- where strict positivity fails (length d);
- the quadratic sets' single-probe weights and word bound;
- the edges families' failure.

The sums used for the quadratic sets are the standard flat Walsh spectrum of a nondegenerate quadratic form.

## Limits
- The process weights are equal weight on the family reached. That is proved from one item per member, and from other starts it is checked, not proved. They rest on the session-built process and the counting convention S2.
- Reading the theorem's words as the readings of one meaning by successive independent probes is a reading.
- The quadratic word bound is checked on random probe sets with k up to 3; the bound itself is proved for every k.
