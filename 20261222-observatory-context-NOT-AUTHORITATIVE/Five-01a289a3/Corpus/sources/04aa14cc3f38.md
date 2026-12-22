# Can the record tell a fresh input from a pair?

17 December, 05:15 Chicago. [Lean decoder](Local.lean) · [Finite census](verify_local.py) · [Independent enumeration](survey.py) · [Results](local.log)

The useful join across sessions is a smaller condition than the [full exchange of roles](Roles.md). It concerns one fact about each pair of inputs. Choose a common preparation. For distinct active A and B let C be their visible result. Compare the records after AB, BA and C in chronological order. Can the record answer whether the input was direct or composed, with order undisclosed?

By Obelisk.recovery_iff_constant_on_fibres, this is possible exactly when AB and BA both differ from C. LocalTest.criterion proves the statement. Under order detection AB ≠ BA, this is equivalent to requiring that swapping the inputs does not change the truth of “this pair has the same effect as the direct input”. See LocalTest.unmarked. The records themselves must still distinguish order.

## What changed

For a reachable reusable sixteen-state memory, any two of the three such tests suffice to force the marked quaternion table. One test alone is insufficient. This is an exact finite calculation with a written reduction. The Lean result checks the decoder equivalence only.

| AB or BA versus C | AC or CA versus B | BC or CB versus A | Coordinate tables |
|---|---|---|---:|
| yes | yes | yes | 6 |
| yes | no | no | 20 |
| no | yes | no | 20 |
| no | no | yes | 20 |

The six passing tables are the same marked product up to naming the hidden elements. In particular the three tests can never all fail. If a boundary principle forces the same verdict on all pairs, it forces success. Assuming those verdicts agree would still be an added premise.

## Why the enumeration covers the model

Assume the visible XOR translations, reversible letters, repeat and triangle persistence, pair-order separation, and a reachable record that composes independently recorded words. Reuse.product_iff in [Reuse](Reuse.lean) puts the last property directly against Obelisk.recovery_iff_constant_on_fibres. No label symmetry, cyclic transport, or field exchange is assumed. The separate alternating four-step test is not required. Fixed preparation does not matter here because multiplication in a group cancels the common prefix.

Reachable records form a group under chronological concatenation. Every letter has a positive inverse by finiteness and reversibility. Projection to the four visible totals gives a kernel K of order four, hence either cyclic or Klein. Use the actual fresh letters as representatives rᵢ, with r₀ the identity. Every history is uniquely k rᵢ. Write fᵢ for conjugation on K and Pᵢⱼ for the element of K in rᵢ rⱼ = Pᵢⱼ rᵢ₊ⱼ. Here index addition is XOR. Since K is abelian, f factors through the visible group. Thus f₁ and f₂ are commuting automorphisms squaring to identity, with f₃ their product. The row and column of P at zero vanish. Associativity is exactly

    Pᵢⱼ + Pᵢ₊ⱼ,ₖ = fᵢ(Pⱼₖ) + Pᵢ,ⱼ₊ₖ

with slot addition in K. The three nonzero diagonal entries represent repeats. For the pair i,j with third k, order requires Pᵢⱼ ≠ Pⱼᵢ and triangle persistence excludes −Pₖₖ from either value. The direct comparison excludes zero from both.

The first enumeration fills the six off-diagonal values directly and rechecks associativity on all 16³ triples, reachability and every trial from every start. The second derives four off-diagonal values from the other two and the squares by associativity. Both lists agree exactly. For the six passing tables, K is Klein, conjugations are trivial, the squares are the same nonzero element S, AB,BC,CA have one common increment, and BA,CB,AC the remaining one. This is exactly the [checked table](Slots.lean) after renaming the slots. [Positive](Positive.lean) supplies the cycle in those coordinates.

## What to attack

Hold the visible comparison geometry fixed. In every rival exactly one unordered pair passes. Determine whether a participant limited to the boundary's own comparisons and permitted continuations can locate that exceptional pair, and at which step the distinguishing information first appears. Start with a single extra continuation or an occupied destination. Keep the two rivals with an input order equivalent to a direct letter as controls. A static comparison symmetry cannot by itself be transferred to the update law.

* [Relational completion](../Otherness-Actuality/Closure/README.md) reconstructs the visible sum under binary alternating hypotheses. Its associative extension is on visible charges. It does not require AB and C to be the same history.
* [Live actions](../continuation-readout/emergence/README.md) derive the third action under specified access and repair conditions. [Relabeling](../moving-witness-internal/Relabel.md) distinguishes a comparison-defined rule from independently installed dynamics.
* [Repair lattice](../repair-lattice/README.md) and [the two selectors](../../obelisk-v7/research/v7/topological-twist/TwoSelectors.md) relate longer tests to common squares and quaternion returns. Their four-fibre results have different assumptions. The present enumeration requires reuse.
* [Shared boundary](../../obelisk-v7/research/v7/topological-twist/SharedBoundary.md) and [the fifth bit](../../obelisk-v7/research/v7/topological-twist/FifthBit.md) keep a separate question open. A quaternion return table alone cannot identify a bulk if the transport has extra memory.

The cross-session pass screened local live and archived rollouts including compressed records and continuations, plus assistant messages in the projected history database. One older v3 record used a continuation pointer. Its messages were available in the database. This was a screen of the session history and targeted source reading, not a replay of the other teams' proofs.

To replay here after the prerequisites from roles.sh, use the same Lean 4.36.0 environment with this directory and the existing v7 Lean objects on LEAN_PATH, then run lean -j1 -DwarningAsError=true Local.lean and python3 -B verify_local.py.
