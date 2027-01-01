# Literal composition has no constant word cutoff

## Three tests on a contact

Start with the [positive-parent construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/PARENT-CONDITIONED-F18-20261231.md#L5-L21). The binary encounter gives the grade $a=p+q$ when $B(p,q)=1$. Its F18 action is $T_a(x)=x+B(a,x)a$. In the **conditional signed algebra**, the actual representatives $P,Q$ are involutions satisfying $PQ=-QP$. Then $u=(P+Q)/\sqrt2$ squares to one and sends $P$ to $Q$ by conjugation. Expanding $uXu$ gives grade $T_a(x)$ on each homogeneous operand. No geometry of probabilities is needed for this calculation. A grade production alone gives neither signed representatives nor a lawful way to sum and compare literal orders.

We use the two [cover](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md#L5-L34) and [mixed-sign](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md#L3-L30) proofs. In the independent all-anticommuting chart two disjoint contacts anticommute. For two sharing a vertex, their anticommutator is the product of the signs there, so equal shared signs give $(uv)^3=-1$, opposite signs give $+1$. The peer kernel criterion uses simple edges with one choice per edge and pairwise anticommuting independent marks. Dropping these hypotheses matters.

For independent $p,q,r,s$ the four products in $uv$ have distinct grades. In $vu$ each coefficient is multiplied by its corresponding cross sign. The words are scalar multiples exactly for a constant two-by-two cross matrix. All zero gives the same literal word. All one gives opposite words. The fourteen mixed matrices change even the full conjugation, since a monomial in the center must have grade in the radical, zero here. This is the [handoff discriminator](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md#L9-L13), independently replayed on both installed ranks. It does not classify five-contact role words. In particular, silence of the **produced actors** says only that the sum of the four cross bits is zero.

## A minimal family of long sign relations

For each even $k\ge4$ we construct $k$ roles in the same rank-six experiment as [Six](Six.md). Each uses five actual positive pairs in the algebraic presentation. Their grade maps are shortest, satisfy a unit demand, commute, and preserve the fair record for all words. The following are simultaneous.

1. No word of fewer than $2k$ role calls has literal effect $-1$. No nontrivial scalar other than $-1$ occurs.
2. Two orders of the same $k$ calls agree in complete signed action and full counts yet have opposite literal effects. Every proper subset of roles has injective projection from literal to signed action.
3. Thus no dimension-independent testing depth works for the **joint** task of verifying that the complete signed action with role parity determines the literal under all compositions and reversals. This concerns word tests, not decidability from a global presentation.

Use the orthogonal sum of the installed six-space and three standard auxiliary pairs. In this twelve-space the following are full masks. A row of actors uses the listed first parents, with second parent equal to first parent XOR actor.

| Type | Actors in order | First parents |
|---|---|---|
| A | 76, 282, 297, 1156, 692 | 128, 148, 32, 22, 256 |
| B | 588, 2522, 2537, 1156, 180 | 75, 95, 607, 22, 598 |

These are the third unit block $U=(30,1,1,1,1)$ of [Six](Six.md). For each pair the parents compare positively. Within either row the actors are silent. Column four has $p=22$, $a=1156$ and $q=p+a$ in grade notation. Its plane is perpendicular to all the other parent pairs. Use the self-adjoint grade convention below. Denote the product of the four remaining units by $W_A$ or $W_B$. Both square to one and commute. A short exact certificate is
$$
 ((\sqrt2)^4 W_A)^2=((\sqrt2)^4 W_B)^2=16,\qquad
 (((\sqrt2)^4 W_A)((\sqrt2)^4 W_B))^2=256 ,
$$
where each prefactor denotes $(\sqrt2)^4$. [Integer expansion](signed.py) verifies the three identities coefficient by coefficient.

## Why an order carries a bit

Adjoin $k-2$ auxiliary hyperbolic pairs, taking one silent direction from each for independent commuting involutions $T_1,\ldots,T_{k-2}$. Put $T_0=1$ and $T_{k-1}=-T_1\cdots T_{k-2}$. Their grades are $r_i$. This is an explicit **signed choice of presentation**. Both the negative and positive choices are compatible with the same binary primitives. Use type A for roles $0,\ldots,k-2$, B for the last. Replace the fourth contact of role $i$ by
$$
 u_i=(P+Q T_i)/\sqrt2,\qquad V_i=W_{\mathrm{type}(i)}u_i ,
$$
where $P,Q$ represent the common grades $p,q$. The actual parents still anticommute, with distinct produced actors $a+r_i$. The new grades pair silently with all old actors and one another, preserving every block. Require just one unit edge from 0 to the last role. This is a disconnected demand graph. The additional compatible edges may also be requested without changing the example.

Put $K=PQ$, so $K^2=-1$. Directly
$$
 2u_i u_j=1+T_iT_j+K(T_j-T_i),\qquad
 (V_i V_j)^2=(u_i u_j)^2=T_iT_j .
$$
The mixed term vanishes since $(1+T_iT_j)(T_j-T_i)=0$. Thus swapping letters contributes a central **within this generated group** factor $T_iT_j$. Such a tag need not be central in the ambient algebra. This distinction is what makes a long sign relation possible. The normal form is an increasing word with parity vector $x$, times $T^z$ for an even-weight vector $z$. On multiplying two normal forms the correction is
$$
 c(x,y)=\sum_{i>j} x_i y_j(e_i+e_j).
$$
Bilinearity gives the cocycle identity, and reversal reverses the letters because each squares to one. The generated even tag vectors include every pair $e_i+e_j$ by a commutator.

The map $z\mapsto \sum z_i r_i$ on even vectors has kernel exactly zero and the all-ones vector. Its latter word is $-1$ by the chosen sign. Therefore even-vector tags are all distinct literally. For signed conjugation the all-ones difference disappears. The presentation with a plus sign at the last tag has the very same grade actions but a different kernel on literal words.

## Proof of sharp length and price

Restrict the grade action to the fourth plane and new tag pairs. On that summand the maps are products of turns by the mutually silent $a+r_i$. They are independent. Indeed identity would give
$$
 \sum x_i(a+r_i)(a+r_i)^t=0
$$
by invertibility of the ambient comparison. In the independent coordinates $a,r_1,\ldots,r_{k-2}$ an off-diagonal entry between two tag coordinates forces $x_{k-1}=0$. The tag diagonals then force every interior bit zero and the first diagonal forces $x_0=0$. Thus a scalar relation needs every multiplicity even. A negative scalar also needs every tag index in $z$, so every letter must occur. At least $2k$ calls are necessary. The product of successive pair commutators attains this. Equivalently compare $0,1,2,3,\ldots,k-2,k-1$ with $1,0,3,2,\ldots,k-1,k-2$. Each order uses every letter once and their ratio is $-1$. This proves minimal maximum alternative length, as well as minimal support. No generator rephasing can change this ratio. A multiplicative section into scalar rephasings is impossible.

The grade, signed, literal cardinalities are exactly $2^k,2^{2k-2},2^{2k-1}$. Given the grade action, $k-2$ bits suffice and are necessary for the full signed action and $k-1$ for the literal. The latter increment of one bit prices distinguishable effects **if** there is an authorized comparison. It is neither a measure nor the cost of realizing a reference. For $k=4$ the exact counts are 16, 64, 128. [Cayley replay](signed.json) reaches every normal form through $k=10$. The all-rank proof uses no enumeration limit.

Within this commuting-tag construction, for arbitrary grades $r_i$ in a silent subspace and signs $\sigma_i$ relative to its multiplicative basis, literal descent given parity and signed action is equivalent to
$$
 \ker\begin{pmatrix}{\bf1}^t\\ R\end{pmatrix}\subseteq\ker\sigma^t .
$$
Indeed every even $z$ is attainable by pair commutators. Its grade is $Rz$ and, when this vanishes, its sign is $\sigma^t z$. The least negative closed word **with zero letter parity** costs twice the smallest weight of a violating vector. Pair its support to attain equality. A minimal violating support is an affine circuit, since a proper dependence either violates or can be removed. Size $k$ therefore requires affine dimension $k-2$, attained above. The construction is minimal in that class. No absolute minimum over arbitrary charge algebras is inferred.

## Finite global test and prior art

For any finite list of actual parent units in the binary symplectic presentation, normalize each grade by taking the ordered generator product with phase $i^{d(x,x)}$. Here $d(x,y)$ counts modulo two the crossings of higher generator indices of $x$ over lower indices of $y$, weighted by the installed comparisons. The raw product concatenates by XOR with sign $(-1)^{d(x,y)}$. This supplies exactly the integer replay convention and makes each normalized grade self-adjoint with square one. Each contact acts as a signed permutation of those representatives. Hence the full conjugation group is finite. Include a finite parity or reversible controller state if required.

Explore the resulting reachable action graph from identity, retaining one exact literal representative per vertex. On every edge compare the actual product with the stored target. With complete conjugation included, any discrepancy is scalar by the center test. All ratios one is necessary and sufficient for literal descent, by induction along paths. A discrepant edge gives competing words, and inverse paths give a loop when inverses are permitted. With permission restrictions keep the actual permitted states, and compare all required coalescences at a cut. A global solver can also include the [common product and symplectic realization test](../12/Carrier.md). The growing family rules out constant-length behavioral certification, even with the grade chart already fixed.

Classical antecedents include [Schur's projective permutation representations](https://doi.org/10.1515/crll.1911.139.155), [Zaslavsky on signed graphs](https://doi.org/10.1016/0166-218X%2882%2990033-6), and [Dehaene and De Moor, Theorems 1–2](https://arxiv.org/abs/quant-ph/0304125) for binary Clifford composition. The [earlier cycle obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/F18-SIGNED-CYCLE-20261231.md#L9-L21) already hides a signed orientation from local unsigned tests. Here **all** individual signed actions are retained, and the obstruction is in their literal scalar kernel, even at fixed multiplicities. The special deductions are the calibrated five-turn realization, the circuit law and the exact opposing lengths for these contracts. No publication-priority assertion.
