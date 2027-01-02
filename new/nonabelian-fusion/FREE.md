# When every braid lift gives exact descent

**Theorem I (free outputs).** Take any finite family of partitions of any finite ordered list of Fibonacci objects. For each partition bring its blocks together by **any** braid lifting its specified sorting permutation, apply the tensor product of full block endomorphism algebras, and pull back. Keep every total charge, applying the same local morphism across the charges. Let R be the intersection, and N the algebra on the nonempty common cells using some one sorting braid. Then
$$
\dim R\;≤\;\dim N=\prod_e\dim\operatorname{End}(X_e).
$$
Here $X_e$ is the product in cell e. **Whenever the cell inclusion holds, $R=N$ and $I_c=1$.** This includes arbitrary labeled cabling, every size, cycles of any rank and any number of partitions. It includes constituent braids under the actual algebra inclusion alone. With simple singleton cells no inclusion check is necessary. More generally the theorem holds in a braided fusion category with a split symmetric reduction as defined below and no nonidentity invertibles in that reduction. The categorical equality requires no chosen trace. The index assertion uses a positive faithful trace in a unitary realization.

For example, on the very same Fibonacci $2×L$ arrangement with two upper and one lower strand per column and labeled cables, the answer is **1 at free output** and **$L F_L/F_{L-1}$ at vacuum**, including 6 at three columns by [the six-strand argument](BRAIDS.md). An intersection can grow on a single central summand. The theorem is independent of the geometric preprint used for that last 6.

## 1. An exact flow formula in a symmetric category

Work in a split semisimple rigid symmetric fusion category over a field (extension to an algebraic closure is harmless). Semisimplicity of the *category* is the hypothesis, with no averaging over a permutation group. Group the two partitions as rows and columns. There is one edge per nonempty cell, combining all parallel atoms. Let $D_e=X_e⊗X_e^*$, $m_e(t)=[D_e:t]$. Orient the graph row to column. Take labels in the abelian group H of invertible simples. A flow is a labeling with identity product at each vertex (inverting all incident labels on one shore makes no difference). Then
$$
\boxed{\dim R=\sum_{h\;\mathrm{flow}}\prod_e m_e(h_e).}
$$
The identity term is exactly the cell algebra dimension. There are $|H|^{|E|-|V|+\#\mathrm{components}}$ possible flows by solving on a spanning forest after assigning the chords. Only terms supported on every edge contribute.

**Proof.** Bend the inputs, then symmetrically regroup. This identifies the global endomorphisms linearly with
$\operatorname{Hom}(1,\bigotimes_e D_e)$.
By naturality and the symmetric coherence relations, row operators become products (linear span understood) of row invariant tensors, and column operators likewise on columns. Decompose every $D_e$ into simples. Both subspaces split over the same edge labelings, since projection onto a summand of $D_e$ acts locally in either grouping. The multiplicity spaces are free on both sides, so fix one copy of each label $t_e$.

Choose a row and write $U=\bigotimes_{e\text{ in row}}t_e$. Bend its outputs to get a map
$$U^*\longrightarrow\bigotimes_j V_j,$$
where $V_j$ is the remaining product in column j. In the row subspace this map factors through a direct sum of units, by expanding as a sum of products. In the column subspace **every nonzero such map is split injective**. Indeed a column meets the row once at most. Write $s_j$ for that simple edge label or the unit when absent. The column subspace consists of sums of tensor products of maps $s_j^*→V_j$. Choose inclusions of the simple copies as bases, with projections composing to Kronecker deltas. Select one nonzero coefficient by postcomposing with its tensor of projections. The result is a nonzero multiple of the identity of $U^*$ up to the fixed symmetry for ordering. Divide by that coefficient.

Consequently U can contain only units. For any one factor t, choose a simple summand y of the product of the others. Then $t⊗y$ is nonzero and consists of units alone, with at most one by rigidity and simplicity. Hence t is invertible (equivalently use positive Frobenius–Perron dimensions in the fusion ring). Apply this to each row. Both vertex products must now be trivial. Conversely if they are trivial, the global invariant for that labeling is one dimensional, and each grouping spans it. Restoring multiplicities proves the formula. No Hilbert-space inner product, complex conjugation or probability was used here.

For a general symmetric category this gives an exact criterion. Descent holds iff there is no supported nonidentity flow. For example on a four-cycle in $\operatorname{Rep}(\mathbb Z/3)$ with regular object per edge, all three edge multiplicities are 3. The three flows give $\dim R=243$ and $\dim N=81$. For a forest no such excess occurs. Compare [v6 Theorem 3](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/overlap.md), which computes a weighted index by a group quotient. Here the formula counts invariant dimensions even in symmetric reductions of positive characteristic.

## 2. Specialization can lose rank

Use a local integral domain with fraction field embedding into the characteristic-zero coefficient field, with split simple labels and free fusion bases. Require all associativity, duality, braid and inverse structure maps integral, and their reductions to define a split rigid fusion category on the same fusion rules, with symmetric braiding. This is the split symmetric reduction hypothesis. In particular rigidity maps must survive. It does **not** require an invertible global dimension in the residue field.

Use all output matrix units as ambient coordinates. Map the direct sum of the abstract local product algebras to copies of that ambient module by taking differences of each transported image with the first. In either field each local embedding is injective. Indeed decompose each block into simples, then tensor the multiplicity matrices. Each simple tuple has nonzero product and at least one observable output. Thus the kernel dimension is exactly the intersection dimension in that field. A nonzero minor modulo the maximal ideal stays nonzero in characteristic zero. The intersection can only grow on reduction.

In residue the braids implement their permutations unambiguously. For two partitions the flow formula now gives an upper bound even in characteristic zero. With only the identity invertible, the symmetric meet is exactly the refinement by dimension and inclusion. Iterate in residue, where the new refinement can freely be sorted again. This proves Theorem I by applying the differences map **once to the entire family**. No intermediate characteristic-zero inclusion is assumed. In particular a global result here does not follow just from a collection of pairwise feasibility checks.

For Fibonacci take $ζ=e^{2πi/5}$, $a=ζ+ζ^{-1}=1/φ$, $b=√a$. The only nontrivial F block has rows $(a,b),(b,-a)$, with $F^2=I$. The two R entries are $ζ^{-2},-ζ^{-1}$. Localize $\mathbb Z[ζ,√φ]$ at $ζ-1$. The quotient is $\mathbb F_{25}$ since $φ→3$ and 3 is nonsquare over $\mathbb F_5$. Trivalent bases and inverse moves survive. Cups and caps in the unitary gauge use the unit $√φ$ on the vacuum channel, with zigzag $φa=1$. The coherence identities specialize and exchanges square to identity, hence by the hexagons all objects braid symmetrically. The additive category of label multiplicity spaces with these reduced structure maps is split semisimple by construction. The fusion rule $τ^2=1+τ$ excludes any further invertible. This uses the prime chart of [v6 Theorem 4](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/fibonacci.md), for a different intersection argument.

**Separation from the perfect path.** Absence of invertibles alone fails by [G](PERFECT.md). Conversely a split symmetric reduction for that path category is impossible. The cubic relation and the involution relation would make the reduced exchange scalar. Its two adjacent copies then cannot move a nonscalar pair projector to the next pair by naturality. Such pair algebras have scalar intersection in residue by the forest formula. The pair has at least two summands by self-duality and noninvertibility. This also explains why changing prime cannot simply erase that example.

## 3. Exactly how much external charge makes the representation faithful?

Put a passive object Y beside the active object X, impose global vacuum, and use only $T⊗I_Y$ for every active operation T. Then
$$
\operatorname{Hom}(1,X⊗Y)≅
\bigoplus_b \operatorname{Hom}(b,X)⊗\operatorname{Hom}(b^*,Y).
$$
Thus the represented **whole active endomorphism algebra** is faithful iff every active output b has its dual in Y. Necessity follows by testing the missing central idempotent. Sufficiency follows block by block. Under this condition all active intersections are preserved, so Theorem I applies with a fixed global vacuum. Copies can change block weights but cannot change equality of algebras. For two or more active Fibonacci τ's the least number of passive τ's for faithfulness is exactly two, or a single supplied object $1⊕τ$. No necessity for a particular smaller family of observations is asserted. Allowing an operation to touch the spectators changes the theorem. This is a charge support requirement on a representation, independent of whether an experimental state populates the sectors or a common preparation exists.
