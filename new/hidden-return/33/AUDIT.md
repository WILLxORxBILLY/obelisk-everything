# 33.16 · The first open pure case is localized

**Two-dimensional first displacement.** A pure reader cheaper than 50 with $\dim\mathcal D_1=2$ must have **four to seven exceptional destinations**. In particular many bad arrivals distributed over the bank cannot explain such slow growth.

Take two independent actual discrepancies as a basis. Each is supported on the plane spanned by its two distinct rays, with rank two. If the planes coincide, every nonzero discrepancy has range in this plane. Restricting $H_5$ to its four Hermitian dimensions loses at least two, allowing at most two exceptional destinations. This contradicts 33.4.

If the planes intersect in a line, their sum has dimension three. Each exceptional write belongs to that three-space since every actual nonzero discrepancy has rank two and its range contains both rays. On the nine Hermitian dimensions there, $H_5$ has rank at most seven. Any eight exceptional sites would contradict the independence of their columns provided the minimum support exceeds eight.

In fact the support test of 33.4 can use **three** patterns. Delete any two patterns from the nine and the remaining seven still span four coordinates, as checked in replay. Thus a nonzero null vector has support at least twelve.

Finally if the planes intersect trivially, a combination using both basis matrices has rank four. Indeed concatenate bases of the two planes as columns of a full-rank matrix. The combination is its congruence on two invertible diagonal blocks. Therefore each exceptional write belongs to one of the two planes. Each plane loses at least one of its four dimensions under $H_5$ and supports at most three exceptional destinations. This leaves at most six in this case. The lower endpoint four follows in all cases from 33.4. There is no assertion that any of the remaining counts is attainable.

<!-- page -->

## 33.17 · What it costs to hide a change

![One step in model B. Only the diagonal is queried in this chart.](atlas/01.png)

At grade 6 command 32 moves to 38. Model B's private difference from the fresh write is $(40A_{32}K+5K)/(69120\cdot10^6)$. Its Hilbert–Schmidt norm is $1.09375\cdot10^{-6}$. Yet all 135 frame probabilities agree and continue to agree under every permitted prelude. A second 32 restores the input density if no release intervenes. That fact uses the chosen implementation. It cannot be inferred from the visible agreement.

Both readers use 50 persistent levels, embeddable in six qubits, a supplied write address, eight gates, a public trit per request and an external stage selection. A direct compilation uses 135 temporary internal results (eight bits), 405 positive branch matrices and a sampler or ancillary system for the mixed output. Diagonalization allows sampling at most 50 pure components per normalized branch. These are implementation upper costs. Exact amplitudes and sampling are model resources. Neither authenticated acquisition nor protection of a coherent source reference follows.

<!-- page -->

## 33.18 · Verification and remaining question

[C++](checks/holes.cpp) exhausts the masks and orientation checks. [Python](geometry.py) reconstructs the graph, tetrahedra, null-space patterns and neighborhood floors. [Sign elimination](sieve.py) checks both strong and weak versions. [Rust](checks/direct.rs) constructs the comparison graph independently by binary cube adjacency, checks ideal relations on every position, multiplies the first inverse and verifies 145,800 joint cells after that inversion. [Python](reader.py) supplies positivity and the private matrix. See [the recorded run](checks/core.log).

[Slow.lean](proof/Slow.lean) checks 13 supporting statements about parity, rank arithmetic, equality transport and invisibility. The native interpreter accepts 13 judgments and rejects each independent reversal. The alternate evaluator checks all 13 without skips. The historical certifier exits 2 on missing `StandardComplexity`. The original output is retained. A separate copy removing just that import checks 30 generated Lean theorems with warnings as errors. See the [native log](native/Braid.checked.log) and [dependency output](proof/Slow.log). The graph exhaustions, linear algebra, representation arguments and positive instruments are written and computational proofs. These results have no end-to-end Lean formalization.

The [atlas](atlas/index.html) projects the inherited eight-dimensional lifts and displays the private matrix, joint laws, growth and 400 assignments. The projection and rounded labels are illustrative. The tests use exact coordinates. The [replay](replay.sh) reruns the previous core, new controls and three browser layouts.

The unrestricted six-turn minimum remains **13–50**. A cheaper pure device needs at least four exceptional destinations. A mixed device must evade the blind-rank theorem by higher rank or the spectral cut of 33.12. At either opening the first operation still has to implement a single positive instrument for all continuations, as in [31.17–19](../31/RELEASE.md). The examples show why privately different histories cannot be rejected for their mere existence.
