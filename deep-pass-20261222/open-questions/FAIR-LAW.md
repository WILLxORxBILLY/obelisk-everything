# Process weights and the fair law as the rank grows (Dec 31; corrected after audit N8)

Agent-written, 2026-12-31 (UTC). Billy: "keep going, forcibly answer the next open question". This takes the Open item in `../STATE.md`: "Whether the process weights meet the finite-law fair law (2^−length) as the rank grows, and what the missing zero meaning means there." Check: `../tools/fair_law_check.py` (log beside it). Audit: `../audit-20261228/N8.jsonl` (18 findings: 3 high, 8 medium, 7 low; all applied here).

## The answer was already in the collection
- **The charge-observer study** (`3-studies/gravity-and-charge/charge-observer/README.md`).
  - Suppose "Every nonzero question has a common hit probability \(p\)." (l.34). Its Complete Record Theorem then gives the exact law of every joint reading: "\Pr(R|_E=a)=h\,\mathbf1_{a=0}+(1-h)2^{-d}" with "h=1-2p" (l.39 to 41).
  - Its never-silent case is the full family: "If \(W\) has dimension \(d\) and the response is never silent, setting the zero-pattern probability to zero yields \(p=2^{d-1}/(2^d-1)\)." (l.55).
  - Its Infinite Record Theorem is the limit as the rank grows: "With probability \(h\) the entire profile is silent. With probability \(1-h\) assign independent fair bits on a basis and extend linearly." (l.49).
- **The deep pass's own MEASURE file** already has:
  - the full family's single-probe lean, "A probe reads 1 on a share (N/2)/(N − 1) of the items" (l.27);
  - the pattern counts, "each of the 2^k reading patterns occurs N/2^k times, except the all-silent pattern, which occurs once fewer" (l.111);
  - the edges share: "For edges on N marks the share is 4(N − 2)/(N(N − 1)), which falls toward 0 as N grows." (l.83).
- **The quadratic count** is in the v7-ship quadric paper: "For $x\ne0$, $\#\{y:B(x,y)=1,\ Q(y)=0\}=\tfrac14\bigl(N+s-s\sigma(x)\bigr)$." (`2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/hyperbolic-quadric-supersaturation/hyperbolic-quadric-supersaturation.tex` l.303). It also gives the flat Walsh spectrum (l.300). MEASURE's table and `contraction_ratio_check.py` give the member-probe values.

So the Open item was stale. This file restates the answer with its conditions, and adds at most:
- the explicit distance;
- the quadratic sets' behaviour over every length;
- the even-mark edges case, checked.

## The comparison, and its status
- **The yardstick.** The finite-law theorem (`3-studies/memory-and-records/continuation-readout/finite-law/README.md` l.3) is about "a normalized, splitting, strictly positive real weight on binary return words", read through a supplied pair reader ("Form disjoint pairs from the stated origin, delete AA and BB, and send AB to A and BA to B."), with reproduction in every window and a finite linear span of continuation laws. Its conclusion is the fair law, 2^(−|w|) on every word.
  - None of that structure is used here. Only the conclusion is used, as a yardstick: the uniform law on words of length k.
  - The words compared are the readings of one meaning by k linearly independent probes. That is an analogy, not the theorem. MEASURE, after audit E-09: "Its single-reading share is not the 2^(−length) law on sequences".
- **The weights.** Equal weight on the family of meanings the process reaches. They rest on:
  - readings W and I, with enlistment, and premise P2;
  - the act form `produce`;
  - the start with one item per member, which MEASURE calls "a modelling choice";
  - the session-built process S0 to S6, with the counting convention S2.
  - From other connected starts with more than 3 meanings, equal weight is checked up to rank 8 (edges up to 9 marks). It was proved first for every census start up to 6 items and 600 starts with twins (Dec 31, `CONVERGENCE.md` §6), and answered on the night of Dec 31, on stated terms (the processes' ingredients), for every start whose reach is connected, told apart by comparison and has more than 3 meanings: Report 37's written proof, with the limit in Lean for the framework's round process; not rerun here (`../BACKFILL-20261231.md` §8). Beyond that it is known only from one item per member.
- **The families.** The classification is a written derivation, not Lean, resting on Seven's theorem and leaving out infinite rank (`3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` l.3 and l.23). Its families are:
  - the full family (every nonzero meaning);
  - the quadratic sets (where a hyperbolic or an elliptic quadratic form refining the comparison is 1);
  - edges on n marks (pairs of marks, compared by the parity of their overlap; n = d + 1 or d + 2).

  At small ranks they coincide: edges on 5 marks are the elliptic set at rank 4, edges on 6 marks are the full family at rank 4, and edges on 8 marks are the hyperbolic set at rank 6 (Classification l.19). The hyperbolic set at rank 4 is two silent triangles, not a connected family. So each verdict below is about a sequence of families as the rank grows. N = 2^d counts the meanings of the space, zero included.

## What holds, given all of that
**The full family.**
- Each word of k independent probes has count N/2^k, except the all-silent word, which has one fewer (the charge-observer formula with h = −1/(N − 1); MEASURE l.111).
- So the law is the uniform law conditioned on a nonzero meaning. Its total-variation distance from the uniform law, computed from the counts, is (1 − 2^−k)/(N − 1). For every fixed k it falls to 0 as the rank grows.
- Up to length d, the law is strictly positive below length d, and has one zero-weight word at length d: the all-silent word, whose uniform weight 1/N is the zero meaning's.
- This is not the theorem's premise. No law of readings in a finite space is strictly positive on words of every length: at length d + 1 half the words have weight 0, even with the zero meaning included (N8).

**The quadratic sets.**
- A single probe reads 1 with weight 1/2 ± 2^(d/2 − 1)/(2|S|). The sign is fixed by whether the form is 1 at the probe, and by the form's type (the quadric paper's count).
- For each fixed length k, every word is within 2^(d/2 − 1)/|S| of 2^−k, which falls to 0.
- Over all lengths up to the rank they do not approach the uniform law. At length d the distance is 1 − |S|/2^d, about 1/2, at every rank. The all-silent word already has weight 0 at length d/2 (hyperbolic: probes spanning a subspace where the form is 0) or d/2 + 1 (elliptic).

**The edges families.** A probe that is one pair of marks reads 1 with weight 4(n − 2)/(n(n − 1)), which falls to 0 (MEASURE l.83). Probes of about half the marks read 1 with weight near 1/2 (N8). So, read by pair probes, the edges families do not approach the uniform law.

**Zero.**
- From a connected start, the round process never holds the zero meaning: it performs only positive comparisons (S0), and then p + q is never zero. .obl's `produce` itself returns the zero profile for a silent pair.
- An isolated start item has the zero meaning from the start, in 47 of the 202 tables up to 6 items. Its share falls to 0.

## Added Dec 31: the fairest law without zero
report-parity (Codex, Dec 28 to 29; it reports a Lean proof, not rerun here) states that on the full family (every nonzero report present), without the zero report, under any law on the nonzero reports (even signed weights), some parity is odd with probability at least 2^(d−1)/(2^d−1), with equality exactly when every nonzero report has the same mass (the weights inside a repeated fibre may vary). So on the full family, equal weight per meaning is the unique fairest law possible without the zero meaning (corrected after audit N12-22). It is a static fact and says nothing about a process reaching it (`../BACKFILL-20261231.md` §3.4).

## Verdict
Given the analogy, the weights above, and total variation as the measure:
- At each fixed word length, the full family and the quadratic sets tend to the uniform law, and the edges families read by pair probes do not.
- Over all lengths up to the rank, only the full family does.
- With a ratio measure (such as relative entropy), none does: in the full family the all-silent word of length d has weight 0, against a uniform weight of 1/N, at every rank.

So "meets the fair law as the rank grows" is Free across these choices of measure and length range. It is Forced only once the measure, the range of lengths and the allowed probes are fixed. The missing zero meaning is, in the full family, the whole difference from the uniform law. The collection's charge-observer study already says this exactly.

## Least witnesses
- **Full family at rank 2, from one item per member** (x, y, x + y): one probe reads 1 with weight 2/3. With two independent probes, the words 01, 10 and 11 have weight 1/3 each, and 00 has weight 0. From F2's minimal pair (x and y only), the round process's shares swing for ever (MEASURE), so this witness does not apply there.
- **Quadratic, elliptic at rank 4:** single probes read 1 with weight 2/5 or 3/5. At length 4 the distance is 3/8.
- **Edges, 7 marks:** a pair probe reads 1 with weight 10/21. With 31 marks it is 58/465.

## Checked (`fair_law_check.py`, exactly, by counting)
- **Full family, ranks 2 to 10:** the counts, and the distance computed from them, for k up to 4 (up to d).
- **Quadratic sets, ranks 4 to 10:**
  - the single-probe weights, as predicted;
  - words with k ≤ 3 within the bound;
  - the distance at length d, equal to 1 − |S|/2^d;
  - an explicit zero-weight word at length d/2 (hyperbolic) or d/2 + 1 (elliptic).
- **Edges:** 5, 6, 7, 8, 9, 10, 11, 12, 15, 21 and 31 marks (even counts taken modulo the all-ones vector), the pair-probe weight exactly.
- The joint law of two or three readings is fixed by comparisons and sums at ranks 4 and 6, for probes in the family (triples sampled at rank 6; `probe_relations_check.py`).
