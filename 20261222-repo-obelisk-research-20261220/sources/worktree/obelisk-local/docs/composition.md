# Can two records be combined from their visible answers?

The [three-state example](../examples/composition.json) uses the following table. Each cell is the new state after combining the row with the column.

| State | Observation | 0 | 1 | 2 |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 2 |
| 2 | 1 | 0 | 0 | 0 |

States 0 and 1 look identical. Append state 2 on the right. The results are 0 and 2, which give different answers. A reusable record needs three distinct states. Prepends alone would need only two. This is the witness in `memory-from-composition/Core.lean`.

## `composition`

Supply `observations` and `table` for 1–48 states. Use zero-based state indices and an n by n table with `table[x][y]` the result of x combined with y. Each value must be another state index. Observation labels follow [the memory tool](memory.md). All supplied states are included in the minimization.

* `observation_sufficient` means the readouts of both operands determine the output readout. Check `right` and `left` separately to localize a failure. A right context z acts by x ↦ table[x][z]. A left context z acts by x ↦ table[z][x]. Each side gives a minimal state count for all sequences on that side and an explicit one-step `failure` if one exists.
* `classes` gives the coarsest partition preserving the current observation and stable under both types of contexts. Stability lets us replace either operand by any representative of its class. Replacing both in succession proves the resulting `quotient_table` handles arbitrary binary expression trees, even when the original operation fails associativity. A sequence of translations is itself a tree with one variable, so merging any two classes would fail in some tree.
* Optional `pair` requests a shortest sequence of contexts that distinguishes two states. Read `witness.contexts` from left to right. In the combined word, indices below n mean right contexts and indices n through 2n−1 mean left contexts with n subtracted. In each separate side's failure, the word contains just the fixed operand index. With no pair, a one-step failure appears when observations are insufficient.
* `laws` reports commutativity, associativity, witnesses to failures and a two-sided identity if one exists. These checks use the original states.
* Optional `generators` restricts only the closure calculation. `generated_closure` lists the states obtained by repeatedly combining the generators and their results, followed by a recipe for each new state. With no generators specified, all states are available.
* Optional `candidates` restricts only the backward question of which ordered pair produced the result. Give a nonempty list of at most n² pairs. Repetitions count once. Without it, all pairs are possible. `operand_recovery` checks whether the result state or only its observation identifies the pair, and reports a collision and the minimum number of extra fixed-width bits if necessary. A possible recipe alone gives no evidence of execution.

## `composition_trace`

The [trace example](../examples/composition_trace.json) asks whether any recorded step occurred. Each of 1–256 rows supplies a static `record` label and a `trace` of 0–64 Boolean flags. The flags are data supplied by the caller. An empty trace has both parity and occurrence false.

For each row, XOR yields parity and the persistent join yields occurrence. On a positive comparison edge, the join is 1 XOR the comparison of the two complementary encodings. It implements OR. Applying it repeatedly preserves the first true flag. The example pairs an empty trace with two true flags under the same record. Even keeping record and parity together leaves this collision.

The result compares four choices of retained information. Each includes either the zero-based indices of two rows that conflict, or one representative row per attained key in order of first appearance. The representative's `occurrence` is the decoded result. Conclusions apply to the supplied alternatives. See `minimum-recovery/occurrence/Join.lean` and `Composition.lean` for the positive-edge construction and cancellation argument.
