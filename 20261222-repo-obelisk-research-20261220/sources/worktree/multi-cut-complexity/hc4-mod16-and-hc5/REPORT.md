# Directed cycle parity under unrestricted reuse

[Interactive checks](visual.html) · [Lean source](HC5.lean) · [Axioms](lean.log) · [Replay](replay.log) · [Manifest](receipts.sha256)

![Two tests](overview.svg)

**Results and limits.** The scalar HC₄ interval remains **[9,15]**. A specified split of the inputs needs at least **four** mixing ANDs, allowing arbitrary local preprocessing. A new modulus-16 obstruction excludes two mixing ANDs with reuse on that split. These statements leave unrestricted nine-gate circuits open. I did not find a smaller upper witness.

For HC₅ the standalone Lean file proves the direction and counting argument through a conditional theorem, `HC5.joined`. **The requested zero-hypothesis concrete Lean exclusions are incomplete.** The numerical tests have kernel proofs and all 16,384 directions have been independently rechecked by Python. The [previous written result](../hc4-kernel-and-scaling/REPORT.md) remains $J_1\ge16,\ J_2\ge15$. Below I also extend the written lower bounds to simultaneous uniquely solvable product systems, the model raised in the [linked thread](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7).

## 1. HC₄ and the ninth gate

Use the previous six $z$ and six $r$ parities, with dot-product masks in order

`512 128 8 2048 64 1024 | 516 144 9 2304 66 1056`.

This supplies a split, it is not a property required of an unknown circuit. A local bit is any function of just one side. Allow the span of **all** local bits at no cost. Each charged product has operands in that span plus any earlier products, and the output is in the final span. This permits arbitrary fan-out. It does not give a free nonlinear operation on a mixed result. Use lexicographic non-loop arc order and masks starting at bit zero.

Let $W$ be the ordinary signed Walsh transform. Reshape $W/16$ using these masks as frequency basis vectors. Up to scaling, this matrix is the sign matrix of the function in $z,r$ coordinates transformed by independent invertible Walsh matrices on its two sides. Rational ranks agree. [cross.py](cross.py) checks the duality of the input and frequency bases, the target and both [saved DAGs](../hc4-kernel-and-scaling/gauss.json).

### Rank lemma with reuse

Write $\chi(b)=(-1)^b$. Each separated XOR has sign rank at most one. Eliminate the last product in the output sign by
$$
2\chi(AB)=1+\chi(A)+\chi(B)-\chi(A+B).
$$
Each summand is the sign of an affine combination of earlier products and local bits. On this expansion one gate costs at most four rank-one summands, two at most sixteen. A gate absent from the scalar output after eliminating later gates may be skipped.

If the second gate actually reads the first, its two coefficients of that bit form a nonzero pair. Of the four expansions exactly two erase the first product, even with an arbitrary bypass XOR. The other two cost at most four each. Rank is at most $2+2\cdot4=10$.

For three products write the last one's internal operand coefficients as two vectors on gates 1 and 2. If their span contains a vector with second coordinate one, exactly two terms erase gate 2, giving $2\cdot4+2\cdot16=40$. If their nonzero span only uses gate 1, the coefficient of gate 2 is fixed. If gate 2 reads gate 1, each term costs at most ten. Otherwise two terms erase gate 1 and leave at most one local-operand multiplication, again giving at most 40. If the last gate is independent, dependence can only be from gate 1 into gate 2, giving at most $4\cdot10$. This covers any three-product representation with an internal edge. For three independent gates, instead take the mixed ANF coefficient matrix over $\mathbb F_2$, omitting the empty monomial on each side. Each $(a(z)+b(r))(c(z)+d(r))$ contributes at most two outer products. Its bound is six.

### Concrete tests

* Agreement of $W/8$ modulo 16 forces an integral $W/16$ congruent to the target modulo 8. The target has 13 nonzero Smith factors there, one unit and twelve 4s. Rational rank of an integral lift is at least 13, by reducing an integer Smith decomposition. This exceeds ten and rules out every two-product representation with an internal edge. The independent two-product case remains possible at this precision. The earlier one-product bound was four.
* For exact computation, [rank3.json](rank3.json) gives a 42-column selection and a left inverse over $\mathbb F_3$ of the selected columns of the integral Walsh quotient. The directly checked product is $I_{42}$, so rational rank exceeds 40. Separately the mixed ANF matrix has rank 13, exceeding six. Thus every exact representation under this split requires **at least four mixing products**. In particular, no circuit with six purely local gates and only three remaining products can work. This excludes replacing the last three gates while keeping the first six of either survivor, even with all local functions available.
* [cuts.py](cuts.py) also checks 462 unordered balanced splits per basis. The modulus-8 quotient rank exceeds ten on 421 splits in the displayed basis and 240 in the original one. At modulus 256 the rank exceeds 40 on 22 and zero respectively. These counts alone test dependence cases. The selected split above has a separate independent-gate check. Smith elimination uses an entry of minimum valuation as pivot, removes its odd factor, clears its row and column, and recurses.

An unrestricted circuit may mix early and use four or more such products. Charging independent splits additively would double count gates. The split result supplies no global increase to ten.

## 2. HC₅ proof boundary

The formal proof imports Mathlib directly. There are no admitted lemmas. `pairCarry` proves the cancellation for the two translated unit tests. `directional` starts with
$$H=Q+G+\sum_i(a_i+c_i)(b_i+d_i)\ell_i$$
for additive $a_i,b_i,\ell_i$ and constants $c_i,d_i$. For a direction $h$ fixing $G$ and every $\ell_i$, and taking $Q$ to an affine difference, only pairs with $(a_i(h),b_i(h))\ne0$ can contribute a product. The difference of their first two factors has linear part $b_i(h)a_i+a_i(h)b_i$. In `polarBound` each polar row of a sum of $w$ affine products is decoded from $w$ pairs of linear readings. There are at most $4^w$ rows. If $4^j$ rows occur then $j\le w$.

Let $J$ be the direction group, $u$ the number of unit pairs, $k$ the number of pairs forced to zero, and $j(h)$ the polar half-rank. `fibre` injects a finite group into the product of the codomain and its kernel by subtracting a chosen preimage. Thus every $k$-subset leaves at least $|J|/4^k-1$ nonzero elements. A nonzero direction can be counted in at most $\binom{u-j(h)}k$ subsets. `shorten` proves the scaled inequality with natural subtraction
$$
\binom uk (|J|-4^k)\le4^k\sum_{h\ne0}\binom{u-j(h)}k.
$$
`population` and `fromCounts` bound the sum by the population of each rank, assigning zero to impossible bins $j>u$. `allEleven` checks every numerical contradiction for $0\le u\le10$, $|J|\ge2^{u+2}$ and the bounds 35, 1, 27, 600, 7320, 8400 at half-ranks 3 through 8. `joined` composes these implications. [verify5.py](verify5.py) regenerates the complete spectrum and checks it against the earlier binary file, changes coordinates to a basis beginning with the polar radical, checks that all degree-four or higher terms avoid those 14 variables, constructs the 14 derivative polar matrices and checks the full list of 16,384 ranks. [rank5.json](rank5.json) includes the matrices, basis and tests.

**What is still external to Lean.** The proof does not instantiate the spectral interface from `Dag 20 15` computing the 24 cycles. The derivation of the displayed form from all omission layers, identification and dimension of the projected kernel, and verification of the concrete rank populations from HC₅ remain written or computational. The two-output decoder reduction has not been instantiated for this target in Lean. The axiom report concerns only the actual declarations.

## 3. Extension to simultaneous products

Let the cost be the number $s$ of equations $y_i=z_{i1}z_{i2}$, with $z=Rx+Cy+d$, allowing arbitrary $C$ but **exactly one** solution $y$ for every $x$. Read out an affine bit of $x,y$. This is the unique-solution model discussed in the linked thread. It includes triangular DAGs. The prior scalar HC₄ and HC₅ obstructions survive this relaxation as written proofs.

Indeed, insert the product of all equation indicators into the Walsh sum over $x,y$. Uniqueness makes the resulting sum identical to the target Walsh transform. No order was used. Expanding each indicator by
$$
4[y=uv]=\sum_{a,b}(-1)^{ab+au+bv+y}\big(1+2[(a,b)=0] (-1)^y\big)
$$
and summing the affine characters yields exactly the previous omission series. With $M=(R^T,C^T)$ acting on operand characters, odd normalization forces a singleton top fibre at every frequency and injective $M$. The image is the full frequency space times $\operatorname{im}C^T$. The latter has dimension $2s-n$. This follows by subtracting top solutions and projecting. The shift and carry derivation uses only this linear system. Each unit is a coordinate vector in $\operatorname{im}C^T$. Unit-pair shifts add, so their cubic cross terms cancel the corresponding terms from the singles. Terms on just one block have degree at most two by idempotence. Remaining double tests use only nonunit blocks. This gives the displayed form of $H$ with $G$ depending only on nonunits, just as in [the prior derivation](../hc4-kernel-and-scaling/REPORT.md).

The sign digit has polar form induced by the symplectic pairing on nonunit blocks. At HC₅ its rank is six. If the projection of the linear top solution to those blocks has dimension $l$, then its radical of dimension $l-6$ lies in an orthogonal complement of dimension $2(15-u)-l$. Hence its kernel $J$ has dimension $20-l\ge u+2$, giving the same contradiction. At HC₄ the prior radical detection forces the projection to be injective, impossible since $12+6>16$. Padding by zero equations and adjoining a single equation for a two-bit decoder preserve uniqueness. Consequently the bounds **9 and 8 for HC₄, 16 and 15 for HC₅** hold even with cyclic unique solutions. The separate mixing-gate lemma does require an order.

[cyclic.py](cyclic.py) directly checks the full signed series on 32 seeded four-input systems with reciprocal syntactic dependencies and unique fixed points, enumerating all auxiliary assignments. These controls test the expansion only. None has an everywhere odd quotient. A preliminary random search with additional full-rank and saturation filters found no examples in 100,000 draws. No structural conclusion is inferred from that search.

## Reproduction

Run `sh replay.sh > replay.log 2>&1` from this folder and check `shasum -a 256 -c receipts.sha256`. The replay checks all seven earlier manifests before and after, runs the canon and closed queries, both engines, the finite tests, viewer arithmetic and single-file Lean. [canon.log](canon.log) records the search. The returned thermal Hamiltonian closure concerns a different notion of Hamiltonian. No Lake build is used.

## What the record forced

On the explicit three-object population HC₄ and the two saved nine-gate functions have identical complete $W/8$ residues modulo 8. At modulus 16 the survivors still agree with each other. Both have zero signed high digit, while the target has 203 terms and quartic ranks 12 and 30. This also rules out matching by invertible affine input changes and affine output additions to either witness, since these act by a permutation of frequencies and signs, preserving zero high digit.

## What it did NOT force

The common residue record cannot recover the next residue vector. There are 1,636 separating frequencies. The choice of a three-object population, refinement by individual frequency bits and the $z,r$ split are explicit extra choices. The survivors are circuit witnesses for the truncated test only.

## Exact minimum repair

At mask 1 the raw Walsh values are 432, −16 and −16. Bit 3 of $W/8$ is therefore 0, 1 and 1. It recovers the full modulus-16 class on this population. A constant probe cannot do so. [recovery.py](recovery.py) sends the checked equivalence-class IDs to core `finite` and local `recovery`. Both return one bit. [Receipts](engine_receipts.json) include the core digest verified by replay with `expected`.

## Next foundational reduction

For HC₄ the unresolved family includes circuits with at least four interacting products on the chosen split. For HC₅ the main missing formal object is a kernel-derived description of the Walsh digits on the radical, including the 14 polar generators, connected to the actual cycle function. The present Python comparison cannot replace that theorem.
