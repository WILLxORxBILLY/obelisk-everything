# Recovery, charge and composition

## What the verifier answers

Take an admissible domain X, the retained information R and the demanded answer f. A decoder on attained records exists exactly when every pair with equal R has equal f. The [v6 theorem](../proofs/Obelisk/Recovery.lean) applies to arbitrary domains. Exhausting the pairs, or grouping them by their records, implements the criterion on finite inputs.

For [recovery](../examples/recovery.json), supply parallel arrays `records` and `targets` of at most 512 entries. Nested JSON arrays and dictionaries are allowed. Object key order is irrelevant. Array order matters. Boolean true differs from integer 1. Use strings for exact decimals and choose a consistent representation. Empty input gives an empty decoder.

* `collision` contains two row indices with identical records and different targets. These two legal cases also defeat a proposed universal decoder on any larger domain admitting them unchanged.
* Otherwise, use `decoder_rows[classes[i]]` to select a representative and look up its target. [Example with a decoder](../examples/decoder.json).
* When recovery fails, `auxiliary_codes[i]` indexes the distinct target within its record class. The repaired representative index is `repaired_decoder_rows[classes[i]][auxiliary_codes[i]]`. The maximum number of targets per class is both necessary by counting and sufficient by this construction. Its rounded-up binary logarithm is the minimum extra fixed-width bit count. These codes are computed using the answer itself. A real instrument needs its own supply of extra information.
* `probes` holds up to 12 candidate columns. A subset repairs the record iff it distinguishes every conflicting pair. The code marks every subset contained in the agreement mask of a conflict. It reports an optimum by count, the number of optima and the probes indispensable even when all others are kept. When the full list fails, `remaining_collision` identifies one failure.
* For exhaustive enumeration instead of an explicit table, use [finite_model](model.md).

## Charges

[The four-name example](../examples/charges.json) supplies rows of a symmetric binary matrix B with diagonal zero. A word consists of one bit per generator, in input order from left to right. Combining words uses XOR. The answer to probe p on x is pᵀBx modulo two. These choices are assumptions.

The engine eliminates rows over GF(2). Words differing by a radical vector are the same charge for the full response profile. `cell_pairs` are mutually orthogonal hyperbolic pairs. Each optional transvection sends x to x + p when p detects x. `probes` measure the final word. `target_probes` ask about the initial word. Both default to the named basis. `words` requests explicit traces. The proof by rank applies to every binary word, including those omitted from that list.

A zero word and a silent word with different target profiles certify failure. Otherwise `decoder_xor_masks` specify how to XOR the retained bits to obtain each target bit. Stacking the target rows under the record rows increases rank by exactly `missing_bits`. Up to 64 generators are supported. The original word and its equivalence class may carry different information.

## Geometry and games

[Geometry](../examples/geometry.json) uses a fixed meridian and exact rational pairs [r,h]. It computes both setpoints (1−h,h) and (r,1−r), along with exterior-site, cone, apex and cell predicates. The symmetric block uses diagonal 1−h and off-diagonal r. Supply `sharing_game` to apply the two-port sharing model to each admissible cell. For [arbitrary symmetric games](../examples/two_port_game.json) supply the four row-player payoffs in row-major order. The engine also exchanges the ports as a control. A game can have an empty stable set.

## One domain across the engines

[Run the integrated example](../examples/analyze.json) using `./obelisk run < examples/analyze.json`. Three case indices correspond to the plus, minus and zero qubit preparations. The first probe reads the population of zero.

| Case | Probability | Target | Next case under the action |
|---|---|---|---|
| 0 | 1/2 | plus | 2 |
| 1 | 1/2 | minus | 1 |
| 2 | 1 | zero | 0 |

The first two preparations collide. Their next readings are 1 and 1/2. Retaining just the current reading cannot implement the update. The smallest future-preserving memory has three classes. The specified addition table modulo three independently distinguishes the same pair by adding 1. The extra binary probe in this example is an idealized classical label on the cases.

The stochastic step swaps 0 and 2. Uniform preparation within each observed class gives G(1) with rows [1/2,1] and [1/2,0]. G(2) is the identity. The only intermediate divider has rows [0,2] and [1,−1]. Its negative entry rules out a stochastic divider for this pair of times. This is a statement about observed probability tables. The permutation of case labels is supplied separately from quantum evolution.

For new problems, put every array in exactly the same case order. The current record is the tuple of any supplied classical records, final quantum probability bins and final charge readings. The `charges` section separately reports recovery on its full linear domain. The combined `current` result uses only the listed cases. `from_all_contexts` tests the target against the simultaneous refinement under actions and both operand translations. This corresponds to access to all specified continuations. A single actual history may reveal less. The optional `process` uses the current partition and a uniform lift within each class. Use `dynamics` directly for a different lift.
