# 30.30 · Seven qubits if the detector has to know

**Theorem.** With the same instrument on both requests, the same turn commands, and no stage or history input, continued two-release service costs between **70 and 100 levels**, hence exactly **seven qubits of persistent memory**. Even the other-agreement effect alone being identical at both stages suffices for the lower bound. The first instrument may use any permitted discarded work. By 30.12 the upper bound needs no promised deadline. A finite horizon of 9,790 suffices for this theorem. The six-turn interval for this contract is 13 through 100. One fixed address for the ideal comparator is common to all these statements.

**Finite reduction.** For $d\le69$, let $m=d^2+135$. Fix each input and propagate the pair of physical and ideal initial vectors by block diagonal turn maps on matrices and on the 135 position coordinates. The span of this orbit is generated through length $m-1$ by the first plateau argument. Apply the two first-outcome maps to the two components (on the ideal side, multiply the position weights by that outcome probability). Starting from each resulting vector, the second orbit is again spanned through length $m-1$. Equality is tested by subtracting the ideal terminal probability from the physical one. Thus correctness through $2(69^2+134)=9790$ certifies all words at these widths. This argument is for a fixed pair of stages with fixed instruments. It does not supply a clock.

**Proof strategy.** Positive words of unbounded length allow averaging over the hidden part of the dynamics. We show that below 70 the entire visible representation must live in a *unique* copy inside a particular irreducible 50-dimensional register. Reusing the effect would then force the first nonselective operation to preserve that whole copy without loss. Equality forces commutation with every branch. The resulting copy would have to be a commuting family of 84 independent observables inside fifty levels. This last step uses positivity and actual delivery of an answer by the first operation.

<!-- page -->

## 30.31 · The algebra available to a repeated reader

Take the compact closure of all pairs of prelude words $(g,U)$ in $G\times U(d)$. It is a group. Positive powers of each element accumulate at identity by compactness, giving inverses in the closure. Correctness passes to the closure by continuity on each side of an answer separately. Let $H$ be the kernel over $G$. Averaging conjugations over $H$ gives a trace-preserving completely positive orthogonal projection $E$ onto its fixed matrix algebra $\mathcal A$. The induced conjugations $\alpha_g$ on $\mathcal A$ are independent of lift. All averaging in this proof is an implication of equality tests. There is no extra experimental operation.

We can use covariant preparations
$$
  r_x=|G|^{-1}\sum_g\alpha_g E(\rho_{g^{-1}x})
$$
and on $\mathcal A$ the outcome maps $E\mathcal I_b$ with second effects $E(D_c)$. In fact, before and after a release every hidden kernel move is a limit of permitted continuations that preserve the ideal position. Linear averaging preserves the joint identities with every subsequent turn and release. The first effect is the restriction by $E$ of the original one, so an identical effect is still identical. By the full six-turn rank, the $r_x$ remain independent. Hence $\mathcal A$ contains both $V_{84}$ and $V_{50}$ under the actual quotient action.

**Multiplicity lemma.** At $d<70$, if $\mathcal A$ contains these two modules then there is a fixed simple matrix block with a 50-dimensional invariant carrier subspace $S$. The action there is irreducible, and the copy $X$ of $V_{84}$ in the whole algebra is unique and supported on $S$.

We prove the lemma in 30.32–35. Throughout we count full matrix block sizes once each. Multiplicities on the physical space only increase cost. A fixed simple block may carry a reducible projective action. We must exclude both block permutations and smaller reducible actions.

<!-- page -->

## 30.32 · Which blocks can supply the hidden part?

A scalar-block orbit has total dimension at most 69. Supplying the 50 would already cost at least 50 levels. The remaining at most 19 levels cannot supply the 84 by 30.24 (its representation argument only requires the presence of the 84). If there are many scalar orbits, apply this argument to the one carrying the 50.

A nonscalar orbit has at most 34 blocks. Its permutation representation can contain only characters and a 28 by 30.16–19, since its central parity is even. The latter is impossible. On restriction to $\bar N$ its 28 weights are all pairs. On each orbit of the elementary abelian subgroup, the occurring weights form a subspace, the annihilator of a point stabilizer, each occurring once there. A subspace consisting of pairs and zero has dimension at most two. Distinct pairs must meet in a point for their sum to be a pair. Two independent ones generate a triangle, and no additional edge meets all three. Hence at most three quarters of the dimension can carry pair weights. This is less than 28. The permutation therefore factors through the sign and orbit sizes are one and two.

For a swapped pair, each block has size at most 34. Repeat 30.21–22. For nondegenerate commutators the multiplicity space has size at most four and the commuting algebra is its endomorphism space. For commuting lifts the additional affine possibility at this size is the 28-element orbit, possibly with one fixed weight of arbitrary multiplicity. In that case we need an extra check on the fixed weight.

In the affine eight-point case the multiplicity also rises to four. We have to exclude the 14 from the endomorphisms of these multiplicity spaces, or from the modules induced by moving between weights. Mere comparison of their total dimensions no longer suffices.

<!-- page -->

## 30.33 · The new swapped-block cases

On the 28 weights the lines have multiplicity one. The extra fixed weight, if present, has multiplicity at most six. On a fixed weight the projective $A_8$ action in degree at most six is trivial. Indeed take the regular translations $C_2^3$ on eight letters inside $A_8$. Its normalizer includes $GL(3,2)$ since elementary shears are even. The scalar commutator form is invariant and has a radical of odd dimension at least one. Irreducibility makes it zero as a form. Normalize the three lifts to commuting involutions. The resulting joint characters are permuted affinely by the linear group with the specified dual linear part. An orbit of odd size has a fixed barycenter over the binary field. With a fixed point the only sizes are 1 and 7. Without a fixed point there can be no orbit of size two or four, since $GL(3,2)$ is simple of order 168 and cannot inject into $S_4$. An orbit of six would leave two. Thus a representation of dimension at most six has only one weight. The translations act as scalars, forcing projective triviality by simplicity of $A_8$.

Consequently the fixed weight contributes only trivial modules. The 28 individual lines contribute the pair permutation module. Neither supplies the required 14. A singleton alone was already handled in 30.22. In the nondegenerate case the same $A_8$ argument handles multiplicities through four. In the affine orbit of size eight the multiplicity is at most four. The required 14 on restriction to the point stabilizer $A_7$ is irreducible of shape $(4,3)$ by branching. Endomorphisms of a projective representation of degree at most four cannot contain this 14. In degree four only two dimensions would remain, necessarily trivial. A reducible projective action has pieces of sizes at most three with all Hom spaces too small, while an irreducible one has only one invariant. Apply Frobenius reciprocity. This eliminates all swapped pairs as sources of the 50.
<!-- page -->

## 30.34 · The unique visible copy

It remains to consider fixed blocks. Use 30.16 with one central parity per block. To supply $V_{50}$ the sign-invariant endomorphisms must supply the 14 of shape $(4,4)$ under $A_8$. These endomorphisms are the direct sum of the endomorphisms on the weight spaces. Each weight orbit induces that of one stabilizer.

* In odd parity singleton multiplicity is at most eight. The stabilizer $S_7$ allows only the trivial, standard and their twists. Under $A_7$ their endomorphisms miss $(4,3)$. The standard tensor square has shapes $(7),(6,1),(5,2),(5,1,1)$ by the pair and exterior decompositions of 30.17. No shape or transpose matches. A triple orbit has multiplicity one and gives just the three-set permutation module. Neither orbit supplies the 14.
* A pair orbit has multiplicity at most two. The $S_2\times S_6$ action there splits into characters by hook lengths. The induced endomorphism terms are the first two rows of 30.17 up to twists. They miss the 14. With two pair orbits counted with multiplicity the zero weight has size at most 13. With one and no four-orbit the sieve in 30.18 through degree 69 leaves just 28 and 35, besides characters. Thus again the zero weight contains only characters and standard types. Their endomorphisms miss the 14 by the same tensor-square calculation for eight letters.
* A 35-weight orbit and a pair orbit cannot coexist. The trace of a two-sign flip is $d'-64\le5$ on the block of size $d'$, since 20 and 12 weights respectively are negative. A double transposition is conjugate to that flip in $W$ by orthogonal-pair transitivity. Its trace is at least $7+4$, from the third or fourth and first or second rows of 30.17. Any remaining at most six zero weights contribute positively.
<!-- page -->

## 30.35 · From multiplicity to a fixed channel

For the lone four-subset orbit, run 30.18 with $d'<70$ on its irreducible summand. The sole solution after class-sum integrality is the added-halves row with $w=(0,1,0)$ and $(d',t)=(50,20)$ up to twist. [shared.py](shared.py) checks all rows. Every other constituent on this block is a character. The irreducible 50 restricts to three inequivalent $K$ parts of dimensions 35 on the weight lines and 1 and 14 at weight zero. Its $K$ commutant therefore has dimension three.

No remaining block can supply the 84 by 30.24 as at most 19 dimensions remain. On this fixed block the characters and their cross terms with the 50 also cannot supply an 84. After undoing the determinant twist the 50 has a $K$-fixed line, so by Frobenius reciprocity it is exactly $V_{50}$ itself. Its endomorphisms contain the full position module by the independent projectors of 30.10. These exhaust the three $K$-fixed dimensions. There is no room for a second 84. This proves the multiplicity lemma.

Write $X$ for that unique, adjoint-stable copy. The span of the translates of the common other-agreement effect $F$ contains $X$, since its evaluation on $r_x$ includes the nonzero centered charged row. Likewise the span of $r_x$ contains $X$. Put $L=\sum_b E\mathcal I_b$ restricted to $\mathcal A$. Summing over the first answer gives
$$
     \operatorname{tr}((\alpha_g F)(L(r_x)-r_x))=0
$$
for all $g,x$. Hence the projection of $L$ onto $X$ on inputs from $X$ is identity. Twirl $L$ by $G$. The resulting channel fixes $X$ pointwise by uniqueness.
<!-- page -->

## 30.36 · Equality would make the detector classical on its visible part

Compress the twirled channel to $S$ on both sides. This is a completely positive trace-nonincreasing map $T$ on $M_{50}$. It still fixes $X$. On the identity, $T$ and its trace adjoint both give the same scalar multiple $\lambda I$ by irreducibility and equality of traces. Here $\lambda\le1$ and the block occurs once because two copies would exceed the budget. A nonzero fixed Hermitian matrix forces $\lambda\ge1$ by applying positivity to its two operator-norm bounds. Thus $T$ is unital and trace preserving.

No branch in the twirl loses any mass from $S$ to the outside. The lost traces on $I_S$ are nonnegative and average to zero. Use the Kraus operators $K_j$ of the compressed branches, with the averaging weights included. For Hermitian $A\in X$,
$$
 \sum_j\|K_j A-AK_j\|_2^2
    =2\operatorname{tr}(A^2)-2\operatorname{tr}(A\,T(A))=0 .
$$
Hence all the Kraus operators commute with $X$. So do all the compressed outcome effects, including all translates of $F$ on $S$, since no branch leaks. These span a space containing $X$. Thus $X$ commutes with itself. A commuting adjoint-stable subspace of $M_{50}$ has dimension at most 50 by simultaneous diagonalization. This contradicts 84.

![The memory cost of using one instrument.](atlas/07.png)

The pivotal equality sums over a **real earlier delivery**. If the two effects can differ it no longer says that $L$ leaves the visible component invariant. The padded contraction in 30.12 exploits exactly that freedom. Conversely retaining a bit of stage in two orthogonal 50-dimensional sectors makes one physical instrument sufficient. At long horizons seven qubits are necessary and sufficient without external stage addressing. The exact number of levels inside the interval 70 through 100 remains open.
