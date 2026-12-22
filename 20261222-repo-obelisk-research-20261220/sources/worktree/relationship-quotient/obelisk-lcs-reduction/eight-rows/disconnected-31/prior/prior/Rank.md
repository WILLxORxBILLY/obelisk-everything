# The Block Saturation Theorem

Let D be a finite binary space represented projectively by signed-exchanging involutions. Add blocks of one or two involutions. Within a two-letter block require a scalar exchange sign. Between distinct blocks suppose any two letters have a prescribed sign and **all their independent D conjugates have that same sign**. Assume a nonzero complex realization of finite dimension n. Then there is a binary alternating form on the background and the added formal letters preserving

* the form on D,
* all mutual letter signs,
* for every letter u, every signed exchange of u with a background word d.

Its rank is at most 2 log₂ n. This is a written lemma. It does not require the conjugates within one block to commute. It generalizes the local rank argument of [Single](prior/prior/prior/prior/Single.md). The proof below includes the two-letter transfer so no global three-letter assumption is needed.

## The Two-Letter Bound

First suppose there is just a list of mutually signed background generators and at most two distinguished letters u,v with their mutual sign prescribed and arbitrary subsets of their background entries prescribed individually. A missing letter may be padded by identity.

If the background form has rank 2p, split off p qubit pairs. Diagonalize its radical R simultaneously, choosing phases on an independent basis. The space is a sum of character blocks, each a p-qubit space times a multiplicity space. This follows by taking Z eigenstates in each block and translating by the paired X operators. Write N=n/2^p for the sum of multiplicities. On the abstract background span let E_u,E_v be the affine sets of extensions of the prescribed bits. A nonzero block of a letter from character χ to ψ supplies an element of its E with restriction χ+ψ to R. Expand that block in the p-qubit Pauli basis with rectangular multiplicity coefficients. Any nonzero coefficient works since conjugation by each background generator acts diagonally on the Pauli basis and contributes the radical character difference. Write D_u,D_v for the resulting allowed affine sets of restrictions, taking **all** extensions.

Let h be the smallest dimension of the span of one choice from each D. When h>0 at least one letter excludes zero. A binary functional taking value one on its affine shift set exists by linear separation. The unitary exchanges the two character halves cut out by that functional. Hence N is even. If N=2 every letter excluding zero must admit the same difference of the two occupied copies. Choose zero for all others. Thus h=2 requires N≥4.

For minimizing shifts choose lifts to E. Eliminating the p symplectic pairs and h dual pairs from the radical leaves only an alternating form on the kernel of the map from the two-letter space to R* given by those shifts, plus a zero radical. For h≥1 that kernel has dimension at most one, so the total rank is 2p+2h. For h=0 the extra rank is at most two, affordable unless N=1. At N=1 both operators act on a single p-qubit space. Some pair of nonzero Pauli coefficients has the required mutual sign. Otherwise every term across the two expansions has the opposite sign, which contradicts invertibility and the actual exchange. Take that pair. This proves the bound including saturation.

## The Subspace Transfer Theorem

Form a group F on the generators of such a list with involution relations and commutations only at prescribed positions. Write Q for its binary parity space and F_T for the preimage of a subspace T of codimension k. Suppose F_T has a projective unitary representation of dimension m with multiplier inflated from T and alternating commutator form B on T. There is a form L supported only on the unspecified generator pairs such that
\[
 \operatorname{rank}(B+L|_T)\le 2\log_2 m .
\]

Extend the multiplier by a linear retraction Q→T. Induce the representation from F_T to F with this multiplier, of dimension 2^k m. Explicitly use the central circle extension by the pulled-back cocycle, take one copy per coset, and send a copy to the translated copy using the subgroup factor in the coset decomposition. The circle acts by its scalar character. Rephase the resulting generator operators to be involutions. Where F imposes commutation their exchange is the extended alternating sign. Add k diagonal involutions recording dual coset bits. They exchange with each generator with the corresponding parity sign and mutually commute. The two-letter bound applies with these as extra background generators. The completed matrix has rank exactly 2k plus the rank of its restriction on T, by eliminating the dual pairs. Subtract 2k to get the assertion. The argument uses finite coset index even when F is infinite.

## The Local Kernel Theorem

Let Q be D plus all formal letter coordinates, and q_i its projection to D and block i. For a letter u the signed directions form a subspace S_u of D and the signs there are linear, by composing conjugations. In each local copy of D choose a basis simultaneously adapted to its at most two subspaces. First take a basis of their intersection, then complementary bases inside each and complete to D. These bases may differ across blocks. Pick an alternating baseline K₀ on Q using the given background and mutual signs and arbitrary linear extensions of the signed directions. Only the letter-to-background entries outside S_u are adjustable.

For precision we give the projective bookkeeping. Tensor the generators temporarily with Hermitian Pauli representatives of K₀, obtained by symplectic elimination. The new D generators commute, as do all added letters with each other. Products on D can now be chosen multiplicatively on a basis. The independent translates in distinct blocks commute exactly. Conjugation by a background d now fixes each letter on its signed subspace. A zero-parity word in these tensor generators acts on the original space times a scalar on the auxiliary factor, since the Pauli labels sum to zero. Identify its value with the corresponding operator on the original space. We charge no auxiliary dimension.

For block i take F_i as in the subspace theorem, with the adapted basis of D and the one or two letters, imposing all background and within-block commutations and the prescribed coordinate commutations. This is represented by the tensor generators. Write N_i for the image of its parity kernel, identified on the original space as just described. To evaluate any word, move the background to the right. Each surviving letter is translated by its preceding background parity. At zero parity the background disappears. Since translates in distinct blocks commute, the value is exactly the product of the local kernel evaluations on the words obtained by dropping all other letters, keeping the same background. In particular

1. N_i commute pairwise and are normal under the full generator action.
2. Conjugation on N_i by any global word is the local conjugation after dropping the other letters. This also holds for the original, untensored generators.
3. The tensor value of every global parity-zero word factors as above. On the original space its value differs by the inverse scalar of the K₀ Pauli word.

## The Dimension Theorem

For the commuting N_i take one joint isotypic component in the **original** space. It has the form (⊗ U_i) ⊗ M with U_i irreducible for their respective groups. This follows by successively decomposing finite-dimensional unitary representations into isotypic summands. All group images can equivalently be replaced by their compact closures. Global conjugation acts on the tuple of types via Q, since a zero-parity word acts by local kernel elements times a scalar. If T is the stabilizer of this tuple of codimension k, distinct translates are orthogonal. Thus
\[
 n\ge 2^k\dim M\prod_i\dim U_i .
\]

The type on U_i is invariant under the local preimage of q_i(T). Indeed each such parity has a global lift in T, and two local lifts differ by a kernel element. Choose one unitary intertwiner on U_i for each of these parity cosets, identity at zero. On a kernel element times the coset representative use the kernel representation times that intertwiner. Products differ from the representative of the product by scalars by Schur's lemma. The factors depend only on the two parities since kernel multiplication is exact and the intertwiners implement conjugation. Denote the alternating commutator of this multiplier by B_i. The subspace transfer supplies adjustable forms L_i with
\[
 \operatorname{rank}(B_i+L_i|_{q_i(T)})\le 2\log_2\dim U_i.
\]

For a global word of parity in T, divide its original action on the chosen component by the tensor of the local intertwiners just constructed on its local words. The residual operator acts only on M. On a zero-parity word it is exactly the inverse Pauli scalar by item 3. Consequently these residual operators give a projective representation of T. To see its commutator, take any two lifts of t,t′ and their word commutator. The original commutator equals the product of its local kernel values times the baseline sign. Each local intertwiner commutator equals the same local kernel value times its B_i sign. Cancelling leaves the alternating form
\[
 K_0|_T+\sum_i q_i^*B_i
\]
on M. Its rank is at most 2 log₂ dim M by the anticommuting-pair eigenspace bound. This calculation accounts for multiplicities when a projected operator would fail to be invertible.

Set K=K₀+Σ q_i* L_i. The adjustments affect distinct permitted positions and preserve every prescribed sign. Rank subadditivity on T and at most 2k additional rank off T yield
\[
 \operatorname{rank}K\le 2k+2\log_2\dim M+\sum_i2\log_2\dim U_i
 \le 2\log_2 n.
\]
This proves the lemma. Arbitrary independent local minimization would not have justified the last inequality. The common stabilizer pays for all simultaneous type changes exactly once.
