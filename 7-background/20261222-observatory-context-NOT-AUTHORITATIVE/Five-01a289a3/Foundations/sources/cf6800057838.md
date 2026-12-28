# How many states does it take to implement forgetting reversibly?

A fresh derivation for F61–F62, H17–H19 and H33, C26–C31, O17 and O37, B04–B06 and B13. The comparison task and hardware requirement must be specified separately.

## The model

Let X be a nonempty finite set of visible states, with deterministic total commands fₐ on X. A simulator has a finite set S, an initialization i(x) for each x, a fixed reading π from S to X and **one fixed permutation Pₐ per command**. For every initial x and every word w of length at most T, including the empty word, require

    π(P_w i(x)) = f_w(x).

The same initialization must work for all continuations. There is no reset or discarded register between letters. T bounds the specification. Permutations have no time argument. The menu and all-word scheduling are supplied. We do not derive a source of commands or require its history to survive.

X can be a predictive quotient if closed under the chosen commands. Requiring every s in S to be a valid start for even one step changes the problem. Then πPₐ = fₐπ everywhere forces fₐ surjective, hence bijective on finite X.

## The exact recurrence

Start with m₀(y) = 1 for all y. Iterate

    mₜ₊₁(y) = max( {1} ∪ { Σ_{x : fₐ(x)=y} mₜ(x)  |  a in the menu } ).
    minimum |S| = Σ_y m_T(y).

Different permutations may reuse destinations. Inputs to a given permutation must stay separate.

**Lower bound.** Let Uₜ contain all simulator states reached by words of length at most t from any initialization. The empty word supplies one state over each y. For fixed a, every state in Uₜ displayed as x with fₐ(x)=y must go to a different state over y in Uₜ₊₁. Induct on t and maximize over a. Apply `Obelisk.recovery_iff_constant_on_fibres` to s ↦ Pₐ(s) on reached inputs with target s itself, fixing a. A collision prevents inversion. Within a visible output y, any extra label enabling inversion must separate all distinct inputs there. This recovers an input for a specified command. It does not recover which command occurred.

**Attainment.** The recurrence is monotone from the all-ones vector. Reserve nested sets Sₜ with exactly mₜ(y) slots over y, taking S = S_T. Use S₀ for initialization. For each a separately inject S₀ into S₁ respecting fₐ. At stage t extend the already fixed injection on Sₜ₋₁ to Sₜ, with images in Sₜ₊₁. Over each y the old images used exactly as many slots as there are old inputs requiring y. Subtract these counts from both sides of the recurrence inequality. The new inputs fit the unused slots. Complete the last partial injection arbitrarily to a permutation by matching the unused domain and range. Induction gives correctness for every prefix. For T = 0 use identity permutations. This attains all the bounds simultaneously.

## Four charges, three growth rates

Take the [uniform board of F61](../../encounter-bridge/closure/README.md). X consists of the 16 assignments to A, B, C, D relative to a fixed reference. Under the full menu, reading A and B now and after each of C and D copies into A separates all 16 assignments. For the reduced menus keep all four values as the specified output to make costs comparable.

| Commands supported | Minimum states through T | At T = 8 |
|---|---|---|
| Exchanges only | 16 | 16 |
| A receives B only | 16 + 8T | 80 |
| A receives B, plus all exchanges | 8 F(T+3) | 712 |
| Three copies around a directed triangle, fourth bit retained | 16 · 2^T | 4,096 |
| All 12 directed copies and 6 exchanges | 16 · 2^T | 4,096 |

Here F(1) = F(2) = 1. Each statement follows for all T.

* With a single map f on n points, summing the recurrence counts each old slot once plus one new slot for each point outside the image. The answer is n + T(n − |image f|). A fixed copy has image size eight. A menu of permutations keeps all counts at one.
* With a single copy plus all exchanges let u and v be the common slot counts for states with A=B and A≠B respectively. Initially both are one. Each equal output has two copy predecessors, one of each type. An unequal output has none, but some swap sends an equal state to it. One remaining bit matches A or B, so exchange it with the opposite bit. Since u ≥ v, the recurrence gives (u+v,u). There are eight states of each type. This proves the Fibonacci formula.
* Every binary assignment on a triangle has an equal pair. Copying along that edge has two predecessors for the indicated output. Every copy has at most two and every swap has one. Uniform counts therefore double at every step. More generally this maximal rate holds for ordinary copies on any non-bipartite underlying graph. On a bipartite graph a proper two-coloring misses every copy image, so maximal total growth already fails at step one.

The maximum rate costs exactly T extra **bits of state capacity** on the full board. No history distribution or entropy follows. Choosing the best incoming command separately for different y in the lower bound is legitimate because the same hardware has to support every word.

## A test using only relative distinctions

Take three sites on a directed cycle. Site i receives the next site's bit XOR a prescribed sign sᵢ. Identify simultaneous flips of all bits. Read A XOR B. There are exactly four predictive classes for every choice of signs. The present answer and the answer after B receives C recover A XOR B and A XOR C, since the sign is known. Global flips commute with every command. By `Obelisk.recovery_iff_constant_on_fibres`, these two readings suffice for all relative facts, and the immediate reading alone fails to recover the second on a two-element fibre. One more binary answer is sharp.

Write eᵢ = xᵢ XOR xᵢ₊₁ XOR sᵢ for a violated equation. Its three-bit vector has the parity of the signs and determines the relative state uniquely. A command has predecessors for a target only when its corresponding eᵢ is zero. Then there are exactly two, the target and the state obtained by flipping the receiver, which toggles its two incident equations.

| Sign parity | Predictive states | States stable under all commands | Minimum reversible states through T |
|---|---|---|---|
| Even | 4 | 1 | 4 · 2^T |
| Odd | 4 | 0 | 1 + 3 · 2^T |

For even parity every vector has a zero, so every count doubles. For odd parity the all-violated state has no predecessors and keeps one slot. Each remaining state has exactly one violation. Of the two satisfied edges choose the one whose receiver is incident to that violation. Flipping that receiver moves the violation, producing a second one-violation predecessor. Thus the three remaining counts double together. Only the all-satisfied vector is stable. A change at the third site can also reach an endpoint, as in F61.

**Even the same partition of raw states into predictive classes can coexist with different stability and different minimum reversible storage.** The transitions between those classes carry additional information. The signed rule, the read and the legal words are supplied.

## Which past survives?

For known w, a reversible implementation preserves its input given its final full state. For unknown w, even two nonidentity permutations may send distinct inputs to a common world. Swapping positions A and B in 010 and swapping A and C in 001 both produce 100. All three boards show otherness. If the source and controller are included and the entire world takes one fixed bijective step, the immediate predecessor is unique. The step count or a distinguished beginning does not follow. On a periodic orbit different durations give the same endpoint.

For a menu containing even one non-surjection, the single-map bound already precludes fixed finite reversible hardware for all horizons. This does not forbid irreversible fundamental laws. B13 instead concerns a specified quantum reporting process, closed updates, entropy deficit and tolerance. Neither theorem converts the other into a universal price.

[Implementation](lift.py) · [Checks](lift.log) · [Numbers](counts.json). The code constructs and checks the permutations on all reached sets up to depth eight for the displayed boards and all eight sign assignments. It also checks 645 small map families through depth five. The unrestricted formulas have written proofs here. They have not been formalized in Lean.

## Applying the bound to the live fifth thread

F62's [five-charge rule](../../encounter-bridge/erasure/Probe.lean) deletes an edge when both endpoints are missing at least one neighbor. A universal vertex loses nothing, and a non-universal vertex stays non-universal. The output consists of exactly those pairs with at least one universal end. Applying the rule twice gives the same output as once.

For any idempotent rule, let a fixed output y have k direct predecessors, counting y. Its other k−1 predecessors can never be outputs, so their counts remain one. The recurrence gives **1 + T(k−1)** slots above y. A witnessed many-to-one step implies a growing cost even when repeating the visible command does nothing.

| Task supplied to the simulator | Inputs | Outputs | Predecessors of a star | Slots over the star | Total minimum |
|---|---|---|---|---|---|
| Retain all five names | 1,024 | 27 | 41 | 1 + 40T | 1,024 + 997T |
| Retain graph isomorphism class only | 34 | 5 | 7 | 1 + 6T | 34 + 29T |

All subsets except singletons can be the set of non-universal vertices, by making those vertices mutually nonadjacent and joining every other pair. For the named task this gives 32−5 outputs. Up to permutation just the sizes 0, 2, 3, 4, 5 matter. For a given star, the four leaves can have any induced graph without a universal vertex. Inclusion-exclusion gives 64−4·8+6·2−4+1 = 41. The complement is a graph without isolated vertices on four vertices, hence either two separate edges or one of the six connected types. That gives seven anonymous predecessors.

For a single settled star, by Obelisk.recovery_iff_constant_on_fibres a supplement must separate every predecessor relevant to the target, and indexing those alternatives suffices. With arbitrary fixed binary labels the one-step costs are six bits for named history and three for graph shape. This is a local price conditional on that output. Implementing the map reversibly through a horizon requires the larger family of counts above. Anonymous output assumes no subsequent command can address an individual name. If it can, the smaller model may fail.

[Independent enumeration](graphs.py) · [Results](graphs.log). The script checks every labelled graph, quotient compatibility, the reversible constructions at depth eight and the two four-vertex paths in DYNAMICS. The claim of minimal graph size reported in F62 was not used in this derivation.
