# Blueprint full-word identity for labelled stops

[Lean proof](Stops.lean) · [Dependency reports](Stops.log) · [Witness study](../README.md)

This is an independent proof of the combinatorial identity. There are $n$ labelled draws with stops $t_i\in\{0,\ldots,n\}$. For $0\le j<n$ let $a_j$ count the draws with $t_i>j$. The event $H$ specifies **every bit** of the output word by $a_j\equiv n-j\pmod 2$.

## 1. Exact event and count

Append $a_n=0$. For every $j<n$, the two consecutive counts $a_j,a_{j+1}$ have different parity. If no stop equals $j+1$, the counts coincide, a contradiction. All $n$ positive stops therefore occur in $n$ draws, once each. Conversely each permutation of the positive stops gives $a_j=n-j$. The Lean results `hit_iff` and `exact_count` identify the event and count its $n!$ labelled outcomes, including the single empty outcome at $n=0$.

## 2. Weighted mass and support

For any commutative semiring and table of weights $w_{i,k}$, `exact_mass` proves

$$
\sum_{t\in H}\prod_i w_{i,t_i}
=\sum_{p\in S_n}\prod_i w_{i,1+p(i)}.
$$

Here $p$ permutes the zero-based indices. The right side is the permanent of the positive-index columns. Column zero drops out. The identity concerns a sum of products. It gives event probability when independent draws have the indicated normalized row probabilities. It imposes no normalization on an arbitrary weight table and makes no claim about dependent draws with the same marginals.

For natural weights, `support_iff` identifies nonzero mass with the existence of a permutation using only nonzero entries. For example, at $n=2$ there are two labelled hits. All four positive-index weights equal to one give mass two, parity zero and nonempty support. Positive-index rows $(1,2),(3,4)$ instead give mass ten, still on two labelled hits. Signed weights can cancel. The unrestricted event count, weighted mass and support of a restricted table answer separate questions. This argument gives no CNF witness recovery or uniform complexity separation.

## 3. Replay

The run used Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` and mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. With built mathlib and package libraries on LEAN_PATH, run from this directory

```sh
set -eo pipefail
lean -j2 -DwarningAsError=true Stops.lean | diff -u Stops.log -
```

Exit status was zero. All eight reports use only standard Lean dependencies.

## 4. Source boundary and independent classification

The comparison pin is `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd` at `a4db1fadedcd2f0b5091642fe46970c7f5ad66c6`. The following files are unchanged from `afdf646838a887b51d47c240601bdad01da5d24e`.

* [Population.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a4db1fadedcd2f0b5091642fe46970c7f5ad66c6/new/blueprint-width/lean/Population.lean#L343-L394) includes zero-weight paths. `answer_exact` has an ordered-event hypothesis. Use one labelled population per row, ascending thresholds $1,\ldots,n$ within each population, XOR at common thresholds, and the specified full-word test. A threshold $j+1$ means precisely $t_i>j$.
* [Wide.draw](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a4db1fadedcd2f0b5091642fe46970c7f5ad66c6/new/blueprint-width/src/lib.rs#L63-L79) admits a fresh length-$n+1$ vector of unsigned weights per draw. Use one sector, origin zero, word width and maximum stop both $n$. The [full.rs fixture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a4db1fadedcd2f0b5091642fe46970c7f5ad66c6/new/blueprint-width/tests/full.rs#L55-L99) gives the permutation argument for common weights. There the mass is a factorial times a product. The heterogeneous permanent formula here is independently proved. I did not locate a named permanent declaration in the Blueprint trees at this pin.
* [Record semantics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a4db1fadedcd2f0b5091642fe46970c7f5ad66c6/new/blueprint-dec21/src/record.rs#L16-L49) use counts for possibility, oddness and Force. A ratio needs positive total mass. Signed examples are mathematical controls outside that unsigned implementation.

Use an explicit binary matrix $A$, with each row preceded by stop-zero weight 1. The $n(n+1)$ binary weight fields, $n$ target bits and a gamma header $g(n+1)$ suffice in a fixed single-origin layout. A literal u64 array instead uses $64n(n+1)$ payload bits. Either length is polynomial. There are $(n+1)^n$ labelled histories. The exact event count is $n!$ regardless of weights. It is positive and even for $n\ge2$. The **unnormalized mass is #P-complete under polynomial-time Turing reductions** in this explicit family, by the identity and [Valiant, 1979](https://doi.org/10.1016/0304-3975(79)90044-6). For binary weights a counted witness is a supported permutation in a unique fixed-width representation. For explicit nonnegative integer weights one can additionally certify one bounded index below each selected weight, accounting for multiplicity. Output lengths are polynomial in the explicit data. The row total product is known and positive with the chosen zero column, so an exact normalized ratio also determines the integer mass. This does not classify rational probabilities as #P functions.

For natural weights a **positive mass** is equivalent to a perfect matching in the graph of nonzero matrix entries. This is in P. The parity of integer mass is the determinant modulo two since signs disappear there. It differs from the parity of the unweighted count. With $n=2$ and identity matrix the count is two and mass one. Two identical rows $(1,0)$ give count two and mass zero. The [six exact controls](../controls.json) keep all labelled histories including zero weights. Neither the counting classification nor the exchangeable common-weight case settles the CNF promise.
