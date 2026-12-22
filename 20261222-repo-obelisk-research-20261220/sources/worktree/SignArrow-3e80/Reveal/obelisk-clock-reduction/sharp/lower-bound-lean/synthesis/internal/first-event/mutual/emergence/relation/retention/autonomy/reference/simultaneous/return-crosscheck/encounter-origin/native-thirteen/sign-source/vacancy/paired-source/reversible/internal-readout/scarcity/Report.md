# The cost of one exception

[Interactive returns](Returns.html) · [Rank and period proofs](Sparse.lean) · [Coherent encoding](Coherence.lean) · [Enumeration](evidence/check.log)

## 1. What the record forced

**Contract.** Take the [earlier 17-row law](../Report.md) for the binary choice after a word. It identifies AA, BB and ABAB in every left and right context. Require different choices after A and B at the start. The 65,536 binary laws with this property are the population here. Follow means apply the currently chosen letter. Deviate means apply the other. Each policy is one fixed unitary F or G. We require a sharp binary choice at all prefixes through H with at most k deviations. There is no free history register. The policy words are allowed experiments. No experiment has to occur. Logical equations specify the target even outside the tested set. Memory means complex dimension, with all persistent degrees counted.

The lower bounds use only these two policy unitaries. In the earlier full selector with proposals A,B and A projector P, the complementary operation G = A(I−P)+BP is automatically unitary by the same transported-projector identity that closes F = AP+B(I−P). The upper bounds below can meet this stronger architecture as well.

### The Autonomous Period Theorem

With zero deviations the exact dimension is the shortest positive period p of the finite choice string from time 0 through H. A period d requires agreement at all pairs of positions separated by d, so H+1 always works. For every smaller positive lag d a mismatching pair has orthogonal state supports. Their common evolution is unitary, so the inner product for that lag vanishes everywhere. The first p orbit vectors are therefore mutually orthogonal. For mixed starts use one nonzero vector from the initial support. Conversely rotate a p-cycle carrying the first p outputs. Both proposals may perform that rotation. This proves the exact cost even when no alternative is tried.

### The Single Deviation Theorem

For every initially sensitive law, exact operation with at most **one** deviation at an arbitrary position requires unbounded dimension as the horizon grows.

The recurrent eight rows are the signed quaternion charges. Call sensitivity recurrent when some recurrent row has children with different choices. In this case the autonomous transition on eight states fails to be a permutation. Indeed for a split at q the children qi and qj reach the same destination −q under either two selected last letters or two declined last letters. If only the declined map collided anywhere, the selected map would have a missing predecessor at that destination. Equivalently each destination has two candidate incoming edges, with zero or two selected exactly when their sources differ in choice.

Here is the finite graph fact used in the proof. For every one of the 252 recurrent colourings with sensitivity, from every recurrent starting charge, within at most five autonomous steps there is a base with two return words U and D. U follows throughout. D deviates exactly once. Both use four or six contacts, finish with F and elicit opposite choices immediately before that last F. The [certificate](blocks.json) lists the approach length, U length, D length and zero-based deviation position. [The checker](check.py) replays all 2,016 cases including the opposite orders UD and DU. The remaining four recurrent colourings are constant on each of the two parity classes. The first five contacts always reach the recurrent rows.

Let n = floor((H−10)/6) for H ≥ 10. Every string of n return blocks containing at most k detours is legal. Compare two distinct strings at the last differing block. Cancel their identical suffix of unitary operations and then the common last F. Opposite sharp choices force orthogonality. Unequal block lengths cause no problem because the same unitaries act independently of time. Hence

    dimension ≥ B(n,k) = sum of binomial(n,j) over 0 ≤ j ≤ min(k,n).

In particular B(n,1) = n+1. [Lean](Sparse.lean) proves this packing by subspace induction for a finite deviation cap, including multiplication by the dimension of the seed space. Its hypotheses are instantiated by taking S(t,j) to be the span of the seed images under t blocks with at most j detours. The two prefixes before the common last step land in complementary choice sectors, interchanging the projector with its complement if necessary.

For a law without recurrent sensitivity, sufficiently late choices depend only on contact parity, regardless of the letter taken. At the origin the outcomes after following and deviating disagree. At every sufficiently late even time they agree and have the same value across those times. Choose the one policy that differs from this late value at the origin. It distinguishes the initial state from every autonomous state at an even lag ≥ 6 with one more contact. Unitary shift invariance now separates the orbit at positions 0,6,12,... up to H−1. This proves a linear lower bound. The earlier all-word linear construction supplies the matching upper bound.

### The Hidden Qubit Theorem

Work first with an unbounded exact realization testing arbitrary policy words. Let M be the closed span of reachable vectors at the chosen base charge. The return operations U,D map M into M. Their images are orthogonal by the common-last-step argument. In particular M cannot be finite dimensional.

There is a stronger equal-duration construction. Use the two orders of the same pair of blocks. In operator notation define

    J(x,y) = D U x + U D y.

For x,y,a,b in M, the two cross terms vanish, so

    ⟨J(x,y),J(a,b)⟩ = ⟨x,a⟩ + ⟨y,b⟩.

Thus J embeds a qubit tensored with M into M, preserving arbitrary phases and entanglement. Both branches take the same number of contacts and exactly one deviation. For a finite test horizon this holds from any eligible input span with room for those blocks. Iterating m times uses m deviations and at most 12m contacts beyond the approach. The stronger fixed-weight version encodes binomial(n,j) orthogonal alternatives with exactly j detours, the same time and the same final charge.

Every permitted forward choice measurement is scalar on the encoded subspace after a common continuation. All generators of that subspace start at the same logical row and share each subsequent deterministic outcome, hence so does their entire span. This statement is restricted to the tested continuations. The inverse of the final F exposes the last branch. Reversing the appropriate remainder then recovers the older state. Linear extension gives a coherent decoder on the code image. The physical availability of this decoder, or a device preparing arbitrary superpositions, is an additional question. The orthogonal subspaces already exist in any exact unitary realization. [Lean checks the inner-product identity and closure](Coherence.lean).

## 2. What it did NOT force

A bounded autonomous orbit is a real loophole. Exactly 4,112 laws have periodic choices from the beginning. A finite cycle realizes their entire autonomous record. For example the row bits 00100100000100000 in the ordering of [the original table](../evidence/study.json) have recurrent sensitivity but periodic autonomous output. A finite cycle can agree on that one path forever. One deviation at an arbitrary time closes the loophole.

No claim asserts that a deviation happens spontaneously. The system can also remain idle. A reversible operation, an allowed alternative, an executed alternative and a measured alternative are distinct physical commitments. The one-exception result applies to the family of all placements of that one exception. A known single date would be a different contract. The model supplies the split, the common-square equations, sharp outputs and the policy operations.

## 3. Exact minimum repair

### The Equal Time Collision Theorem

Fix n and j. The record of elapsed contacts, detour count and terminal logical row is constant on all binomial(n,j) schedules. The target is the subset of detour positions. By Obelisk.recovery_iff_constant_on_fibres an auxiliary label must separate every pair. The subset index attains this minimum. The orthogonality argument explains why a reversible physical system must carry the distinction even without a request to print that subset. [Six native jobs](evidence/native.log) check 8, 45 and 120 symbols and the corresponding repaired records. The two-branch fibre equivalence is checked in Lean.

### The Sparse Memory Classification Theorem

For a fixed nonnegative integer k, let r be the minimum number of deviations distinguishing the initial state from its eventual autonomous phase, with infinity allowed. Compute that phase by following 24 steps. After five steps the graph is recurrent and its autonomous cycles have lengths dividing 24. Comparing both starts on the same policy words is essential. The two finite checks use cycle alignment and independently a 24-step shift.

| Recurrent sensitivity | r | Laws | Dimension for fixed k |
|---|---:|---:|---|
| Yes | 0 | 60,480 | Θ(H^(k+1)) |
| Yes | 1 | 3,484 | Θ(H^k) below r, Θ(H^(k+1)) from r |
| Yes | 2 | 426 | same rule |
| Yes | 3 | 54 | same rule |
| Yes | ∞ | 68 | Θ(H^k) |
| No | 0 | 944 | Θ(H) |
| No | 1 | 80 | bounded for k=0, Θ(H) otherwise |

**Lower proof.** For recurrent sensitivity the return construction already gives order H^k. If k ≥ r, take initial autonomous lags 24,48,... up to H/3. The same fixed witness with r deviations distinguishes the origin from every such lag for sufficiently large H. By shifting the inner product, the corresponding orbit vectors are pairwise orthogonal. All positive multiples of 24 have the same logical row. Advance them together to the return base and append order H return blocks with at most k detours. Orthogonality within each schedule follows from common unitary evolution, and across schedules from the last differing block. The witness paths establish independence in separate experiments. They consume no deviations on the paths used to append blocks. This multiplies the lower bound by order H.

**Upper proof.** Use distinct basis states for all tested histories. There are at most (H+1)B(H,k). If k < r, replace the start by its eventual phase. All tested choices agree by definition. Keep the autonomous cycle as a cycle. At each first detour from each phase, grow a separate tree of remaining histories through H with at most k−1 further detours. This costs O(H^k) for k ≥ 1 and a constant for zero. There is at most one incoming prescribed edge per destination across both letters. Assign each destination the incoming source colour. If needed add dummy states to balance present and incoming colour totals, using at most twice the original dimension. Complete each letter independently by bijecting the unused slots of each source colour to unused destinations of that incoming colour. The selected and declined maps are both permutations. The bounds apply equally to unitary carriers and reversible classical slots.

The censuses [census.py](census.py) and [check.py](check.py) establish the counts. The former computes shortest paths on ordered pairs of rows with edge costs zero and one. The latter tests depths through three deviations and checks full transition closure for the remaining indistinguishable pairs. The enumeration, instantiation of the abstract Lean lemmas and asymptotic upper bounds are written and computational proofs.

## 4. Next foundational reduction

### The Vanishing Fraction Theorem

For recurrent sensitivity, if k tends to infinity and k/H tends to zero, the exact leading qubit cost is

    log₂ dimension = (1+o(1)) k log₂(H/k).

Indeed the lower ball contains binomial(n,k) ≥ (n/k)^k. The upper tree costs at most 2(H+1)(eH/k)^k by the binomial theorem with weight k/H. Since n is asymptotic to H/6, the additive gap is O(k+log H), negligible in the stated regime. Thus even a vanishing fraction of allowed departures has a precise information price. At H=32,512 the uniform lower bounds for one, two and three deviations are 13, 24 and 35 whole qubits respectively. This comparison concerns persistent sensitivity. The earlier paired device has no recurrent sensitivity.

[Lean rank audit](Sparse.log) · [Coherence audit](Coherence.log) · [Independent census](evidence/check.log) · [SHA-256 manifest](SHA256SUMS)
