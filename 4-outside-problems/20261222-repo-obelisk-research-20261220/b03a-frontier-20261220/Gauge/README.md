# Sparse simultaneous CSS logical fixing

The main theorem is [`B03a.Gauge.sparse_fix`](SparseFix.lean). For an indexed old Z family, [`sparse_family`](Incidence.lean) followed by [`SparseGauge.assemble`](SparseFix.lean) gives the same output directly. Both routes use actual binary Hamming bases.

## Finite theorem

Let the old code have m data sites, X stabilizer U inside X normalizer N, generating sets for U and Nᵒ, dimension K = k + 1, and sector distance lower bounds dx, dz. Assume every old generator has weight at most w and each site occurs in at most w generators of each type. The old generators can be dependent. Use any common padded cube dimension r satisfying m ≤ 2^r.

Lean constructs a commuting binary CSS code with **one logical qubit**, length **m + kr2^r/2** and sector distances **at least dx, dz**. Its output `OneCSS` includes both generating sets, their spans and a common physical coordinate basis with its dual. The following conservative bounds hold.

| Quantity | Upper bound |
|---|---:|
| X check weight | w + 1 + r |
| Z check weight | w + k⌊w/2⌋(2r) + 4 |
| X degree | w + k + 2 |
| Z degree | w + 4w² + r |

`budget k r w` is a common upper bound for either check weight and the **sum** of the two degrees. For m positive and r least with m ≤ 2^r, we have 2^r < 2m. Thus constant w and k = O(log m) give O(m log² m) qubits, O(log² m) check weight and O(log m) degree.

## Proof

1. [Gauge.lean](Gauge.lean) establishes the exact quotient rank loss, namely the rank of T(ker cut) modulo U. Repeated constraints count once. `z_span` handles dependent generators and arbitrary valid lifts. The recursive cube proof establishes connectedness, cut expansion by smaller-side weight, and square generation. It suffices to keep faces in one half and all vertical squares. A vertical square indexed by a horizontal edge coordinate p acts on (x,y,z) by p(x − y − cut z). Clearing the upper horizontal component of a cycle with those squares leaves a cycle in the lower half. Clearing a cut by stars cannot increase X weight. A nontrivial Z class projects to a nontrivial old Z class.
2. [Routing.lean](Routing.lean) proves the missing sparsity property of the lifts. `separate` applies the finite Hall theorem to choose one packet per input pair with distinct output pairs. The complementary packets also have distinct output pairs. Recursive routing in the two halves uses at most 2r edges per packet and at most four packets on any edge. Only the first and last transitions can use a vertical edge. For arbitrary directed packet demands label each packet by its separate ranks at its source and destination. Each of at most w² color pairs gives a partial permutation, extensible to a permutation. `Routed.extend` proves evenness of the selected sites, pairs them, routes the pairs and sums the resulting binary covectors. Each row uses at most ⌊w/2⌋(2r) edges per cube and each edge participates in at most 4w² routed rows.
3. [Incidence.lean](Incidence.lean) verifies star and face incidence by induction. Each component embeds the entire data index set at distinct vertex positions, masking off zero support bits. Supports across components may overlap. `SparseGauge.join` adds data degree and lifted Z row weight, while the edge registers remain disjoint. The empty family and dimension-zero cube are included.
4. [Coordinates.lean](Coordinates.lean) identifies the coordinate sets with a basis and its dual and proves that the two metrics and evaluation pairing become the usual binary Hamming weights and dot product. [SparseFix.lean](SparseFix.lean) combines the routed lifts and incidence estimates with the quotient and distance theorem. The earlier `binary_fix` in Gauge.lean uses arbitrary linear lifts and only proves the version without sparsity.

The finite result uses no graph, routing or covering hypotheses beyond the stated old-code bounds and m ≤ 2^r. The upstream code existence input and downstream weight reduction are separate mathematical inputs.

## Verification

From this folder run

```sh
for name in Gauge Routing Incidence Coordinates SparseFix
do
  ../lean.sh -o "$name.olean" "$name.lean" || exit 1
done
```

[The final dependency check](fix.log) lists only `propext`, `Classical.choice` and `Quot.sound`. [Additional checks](incidence.log) cover the cube routing, incidence and simultaneous constructions.
