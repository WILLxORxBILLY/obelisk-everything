# 04 · The return condition is also an exact observability condition

**Question.** Take a single frozen, authentic configuration after an unknown finite legal prefix. Each query reads one decoded phase bit at an adaptively chosen address. No elapsed time, record of writes, upper bound on the number of acts, end-of-support marker or mutable counter is supplied. Can an observer recover the absolute number k of root updates? This is a question about an actual prefix, including a stopped one. It does not require continued activity.

## Equivalence on the ray

For the [ray](WAVE.md) with known, decidable gate set G, the following are equivalent.

1. Every infinite sequence of productive legal acts revisits the root infinitely often.
2. The root count on **every** finite-prefix snapshot is exactly decodable with finitely many adaptive phase probes, with no fixed advance budget.
3. G is infinite.

The return proof gives 1 iff 3. On each edge the phases, with position parity, resolve the signed height change ±1. At a gated endpoint i, two consecutive upward edges imply hᵢ=hᵢ₋₂+2. If i had acted even once it would satisfy hᵢ≤hᵢ₋₂ by its last permitted rise. Hence hᵢ=i. This gives an absolute reference. Integrate the signed edge differences back to the root and divide by two. Infinitely many gates guarantee that a sequential scan encounters such a witness in the untouched tail.

For the converse choose a round after all gates are in a flat region. More explicitly the height profile

    Hₖ(d)=d+2 max(0,k−floor(d/2))

is reachable, even with every gate installed. Choose k so every installed gate has index ≤2k. Suppose a reader terminates on Hₖ. Choose an even D beyond k's plateau, all gates and all addresses queried. Add four to the whole profile through D, then descend by one per edge for two edges to rejoin the original ramp at D+2. The gradient is legal and all installed comparisons satisfy the visited-site inequality. This finite perturbation is reachable. Indeed the descent-to-a-slack-site proof of [Return](WAVE.md) works for **any** target above initialization with unit gradient, finite support of changes and hᵢ≤hᵢ₋₂ at every visited gated i. All queried phases agree. The root has made two more updates. The reader fails on one input. Even perfect access to the entire infinite vector as an abstract object differs from the finite interrogation problem.

## Sharp adaptive cost for the full ray and the two-sided computing tape

For any decoder correct for all counts, let Q(k) be its worst number of single-site phase probes on snapshots of root count k. Define radius by the furthest address queried in graph distance from the root. On the [one-track tape](TAPE.md), take the positive geodesic A₀,B₁,A₂,B₃,… . At distance d≥2 its grandparent is forced by the geometry. The result allows queries off this path.

**One algorithm simultaneously attains the pointwise minimum Q(k)=k+3 and minimum worst radius 2k+2 for every k≥0.** These are decoded phase queries. Raw comparison costs for the fault-tolerant decoder are separate. The phase-only contract is essential.

Read the root phase. From distance 2j, query the next even phase. If equal the height difference is zero. Otherwise read the intervening odd phase. Equality of the midpoint phase to the left endpoint means the two edges go up. Stop. Inequality means both go down. Count these downward pairs in r. At the stop the left endpoint has height 2j by the gate witness. Thus k=j+r. The query total is one initial read, j advances, r extra midpoint reads and two terminal reads. This yields k+3, reaching distance 2j+2≤2k+2. [Native decision](data/Shift.obl) · [Lean certificate for the inference and budget](Clock.lean).

### Deriving the minimum by record conflicts

Start with Hₖ on every shell of distance d. Consider the following possible alternative completions of the partial phase record, with different actual root counts.

* Raise the root alone by two. Only shell 0 differs.
* For each j=0,…,k put Hₖ₊₂ through 2j and thereafter take the maximum of Hₖ(d) and 2k+4−(d−2j). Phases differ only on shells 2j+1 and 2j+2 for j<k, and only on shell 2k+1 for j=k.
* Use Hₖ₊₂ everywhere. The phase difference begins at shell 2k+2.

These are reachable on either geometry. They have unit edge gradient and each visited site is at most its grandparent's height, as follows by inspecting the flat, descending and untouched pieces. To see sufficiency on the tape, take exactly the events below the proposed final heights at their sites. Unit gradient supplies all neighbor predecessors and the grandparent inequality supplies the same-height predecessors. This finite ideal can be executed. No artificial probe records are needed.

Each alternative must be separated from the base on the base transcript of any adaptive decoder. Their k+3 nonempty difference sets are pairwise disjoint, even for probes on different tracks of the two-sided geometry (A and B here denote the two sublattices). One probe can meet at most one. The last set forces radius at least 2k+2. This lower bound and the decoder prove optimality. For k=0 even the all-initial snapshot costs three phase probes.

[Generator](clock.py) builds the conflicts first, collapses interchangeable columns on this hard family and asks the original Swift engine for the minimum repair at k=0,…,6. [Example at k=6](data/clock6.core.json) · [All examples](data/clock.json). It separately checks the shells through k=64 and the decoder on 8,191 ray restrictions through k=12. The all-size arguments above do not extrapolate from the controls.

### What survives erasure

The actual number of updates at **every** specified site is finitely recoverable by first anchoring the root and then integrating to that site. On the tape a root count k also bounds support by d<2k, so the entire event ideal can be recovered with O(k+1) phase reads. There are only four sites per shell beyond distance one. The count and event set can therefore be acquired from one stopped state while Θ(k² log k) bits of actual order can still be absent [at the latest cut](TAPE.md). History, amount of work and logical state are distinct targets. The result does not identify invisible idles, prove hardware execution or give an atomic snapshot protocol during concurrent writes.
