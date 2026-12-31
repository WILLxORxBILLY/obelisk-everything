# Independent mathematical continuation (not recovered historical dialogue)

## Arbitrary-start loop theorem for positive ordered rules

Let V be a finite binary profile space, B an alternating bilinear form. Take any fixed subset L of ordered pairs (x,y) with B(x,y)=1, initial finite multiset of distinctly identified items, and synchronous retained production: each admitted ordered pair of existing items is performed exactly once and produces a distinct item of profile x+y. Items never disappear. Let C be the least set containing initial support and closed under x+y for (x,y) in L with x,y in C. This is exactly eventual profile support: induction on rounds for inclusion; conversely each closure step appears in finite time because the positive pair has distinct profiles and eventually exists.

Build the directed graph on C, with edges x -> z and y -> z for each realizable admitted pair (x,y), z=x+y. Then:

**The process is endless iff this graph contains a directed cycle.** When acyclic, define counts in topological order:

$$
n_z=n_z^{(0)}+\sum_{(x,y)\in L\cap C^2,\ x+y=z}n_x n_y.
$$

This is the exact final item count, not just an upper bound. The final productive round equals the longest directed path in this graph (zero if no rule fires). More explicitly, define d(z)=max(0, max_{x+y=z}(1+max(d(x),d(y)))) in topological order.

Proof: acyclic graph bounds every item's parent-chain depth. Each ordered positive pair of eventual existing items acts once, so recurrence counts all and only new identities. A pair whose later-born parent is in round r produces its unique trace in round r+1. Consequently d(z) is exact, by topological induction: every x,y in C is present, and one can choose a last-born parent and any item of the other profile. Finite termination follows.

Conversely suppose the process terminates and a simple directed cycle x_0 -> x_1 -> ... -> x_0 exists. For each cycle edge choose an admitted ordered rule witnessing it. Fix one existing partner item at that rule's other parent profile. Pairing with it gives an injection from all final items at x_i to distinct final trace items at x_(i+1). Counts around the cycle must all be equal. Choose an earliest-born item anywhere on the cycle. That item cannot have been produced by the chosen edge from its cyclic predecessor, because that would require a strictly earlier-born item on the cycle. It is outside the injection's image. Thus at least one count inequality is strict, contradiction. This proof works even if no cycle vertex was present initially. No full-start assumption is necessary.

This strengthens the full-start FORMULATIONS.md loop theorem for positive-only production. Silent same-profile rules require separate argument since distinct-item condition can block an edge until two copies exist. Fixed static profile law, all eligible pairs once, retained distinct items, and synchronous rounds are essential to exact count/time conclusions.

Independent script: independent_loop_check.py, exact counts (integer pair-product differences between successive cumulative populations), 1,664 exhaustive rank-two cases of all six ordered positive rule subsets and all initial multiplicities in {0,1,2} except empty multiset; 320 seeded rank-four cases. 820 acyclic cases checked exact final counts and depth equality; 1,164 cyclic cases checked no stop within |C|+1 rounds. Finite checks supplement the proof.

## Beal trace loop: two corrections

Pinned algorithm/run_algorithm.py, lines 125–137: loops over every pair in items each round, appends new traces, does not retain a performed-pair set or subtract old pairs. This implements repeat firing, whereas the review (FORMULATIONS.md, loop_theorem_check.py) specifies each admitted ordered pair once. For source demo's symmetric initial population (one item at each of the three nonzero plane profiles), let m_r be cumulative count per profile after round r. Every ordered pair of different profiles produces a trace at the third.

Source repeat-firing recurrence m_(r+1)=m_r+2m_r^2: 1,3,21,903. New traces total 6,54,2646 as reported.

Once-only recurrence m_(r+1)=1+2m_r^2: 1,3,19,723. Total new traces by round are 6,48,2112. Difference is already visible in round two. Both grow forever and remain in same three profiles.

Second issue, independent of firing count: let record R partition items into fibres of sizes k_j, and require R plus a new b-bit record to distinguish every item. Exactly b=ceil(log2(max_j k_j)) bits suffice and are necessary. Necessity: the largest fibre requires k_j codewords. Sufficiency: assign distinct codewords within each fibre, reuse them on other fibres, since R already distinguishes fibres. Thus in trace demo minimum global additional width is 2,5,10 bits, for either repeated-pair or once-only counts at rounds 1–3. Source's 6,15,30 sums three per-fibre widths; correct for three independent dedicated record banks, not unrestricted shared added bits. This is a separation/encoding bound, not a claim arbitrary codewords are natively available as comparison operations, that incremental persistent allocation is free, or a single Boolean performed/not-performed flag separates every trace. Once-only trace counts require multiple identity codes.

Fixed-plane/unbounded-record conclusion survives, with corrected counts and resource meaning. No historical source overwritten.
