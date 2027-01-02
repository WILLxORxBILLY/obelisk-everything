# How far can an effect get?

Agent-written, Dec 26, 2026. Not audited.

**Setting.** Signed words. Every positive ordered pair is performed once. The target keeps the trace, so a part is a choice of start items and what descends from them. "Signed total" is the signed count of each meaning in a part. A link: two start items are one link apart if they are other. Distance is the least number of links. Nothing else about space is put in.

**R1. One link per round.** Up to round n, a part's signed total is the same as if every start item more than n links away had never been there. Any start, any number of pairs. [Lean: `one_link_per_round`; Python: 447 cuts on random starts, 0 changes]
In Obelisk's own terms: the start within n links recovers the part's signed total at round n, and one link less does not. [`obelisk-lang`: covers and not covers, 81 starts on a chain of five, columns measured by Python]

**R2. The traces themselves go much further.** In a chain, a trace of round n can use start items up to 2^n - 1 links away: 1, 3, 7. The signed total depends on 1, 2, 3. Everything further out cancels. [Python] Plain counts, without signs, have no such limit.

**R3. Room needs pairs.** With one pair, any two different meanings are other, so no two are further than one link apart. With r pairs, no two start items are more than 2r links apart. [A shortest chain of n links needs comparison rank n + 1 for n odd and n for n even, and the rank is at most 2r. Search over meanings: 1, 4, 6 links for r = 1, 2, 3]

**What it rests on**
- Signs. Without them R1 fails.
- Both orders of each pair. With one order only, R1 failed for 11 of 40 random choices of order.
- The product rule for commutators, true for signed words.
- It does not matter whether target or actor keeps the trace, or whether pairs are performed once or again each round. [Python, chain of five, two rounds]

**What is not new**
- `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Locality.lean` proves that k nested commutators reach at most k steps, "the exact, time-free core of the Lieb-Robinson bound". It says it adds "a Hamiltonian" and "a relation saying which sites touch".
- What is added here: in the process, the total of the start plays the first part and the comparison itself the second; the run obeys the limit although its traces do not; and R3.

**Limits**
- It is a speed limit on a graph, not the light cone of relativity. There is no distance in metres, no direction, and no reason for three dimensions. Which graph there is depends on the start.
- "Round" is depth of derivation, not time. If rounds are spread over a continuous time, the limit is no longer sharp; the part outside is only very small.
- It is about signed totals of parts. The keeper rule that defines a part is a choice (audit 3).

---

# After the audit (Dec 26)

- **R1 and R2 hold.** Missing premises, now listed: the law and the keeper read only the two meanings, and rounds are complete. "One link less does not" is true on chains, not in general.
- **R3 changes.** 2r is right for items joined by links. "Room needs pairs" is too strong: more pairs allow distance but do not give it. With one item of every nonzero meaning, nothing is more than 2 links away.
- **R4 is withdrawn.** The open question is whether recoverable distinctions force a causal cone. R1 takes the link graph from the start.
- **Earlier work I missed:** `3-studies/gravity-and-charge/charge-separation/README.md` lines 92 to 114 (First Influence Theorem, Symmetry Collapse Theorem) and `3-studies/otherness/earlier/Otherness-Foundations-2148/domains/Horizon.md`.
