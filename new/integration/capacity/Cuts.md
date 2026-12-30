# The stabilizer identity and the access boundary

## An all-party proof at replica index two

For a pure qubit stabilizer state on $q\ge2$ parties (any grouping of the qubits), use $2^{q-1}$ copies. In the replica contraction translate the copies on each party $i<q$ by the corresponding binary coordinate and leave party $q$ alone. Then
$$
 Z_2^{(q)}=\prod_{\emptyset\ne S\subseteq[q-1]}\mathrm{Tr}\,\rho_S^2 .
$$
There is no absolute value or unspecified sign. This reconstructs the Atlas G00060 target, independently of its unavailable linked proof.

By the local Clifford graph-state normal form for pure qubit stabilizers (Van den Nest, Dehaene and De Moor, [graphical description](https://arxiv.org/abs/quant-ph/0308151)), it suffices to use a graph with binary adjacency $A$. Party-local unitaries commute through the contraction and preserve the purities. Label copies by the even subgroup $G\subseteq\mathbb F_2^q$, with translations $g_i=e_i+e_q$. In the graph-state sign convention each edge between vertices in parties $i,j$ contributes to the exponent over $\mathbb F_2$ the bilinear form
$$
 \langle x,(1+T_{e_i+e_j})y\rangle
$$
on their copy bits. This follows by adding the ket and translated bra graph phases and reindexing. Intraparty edges cancel. The normalized sum averages $(-1)$ to this total exponent over independent uniform copy bits.

For a vertex of party $i$ use basis vectors $b_U$ indexed by $i\in U\subseteq[q]$, the indicators of even subsets supported on $U$. They form a basis since in the coordinates $e_k+e_i$ for $k\ne i$ these are the indicator columns of the Boolean subset incidence matrix, triangular with diagonal one. The pairing of $b_U,b_V$ at two vertices is exactly $[U\cap V=\emptyset]$. Indeed the untranslated intersection has size $2^{\max(|U\cap V|-1,0)}$. The translated intersection has the same size if the sets overlap, since $e_i+e_j$ splits through any common element. For disjoint sets the translated intersection is empty by odd parity on each side. This proves the claim also for equal party labels.

**Triangular reduction.** On the abstract vector space with basis all nonempty subsets put $D(U,V)=[U\cap V=\emptyset]$. There is a unit triangular basis $c_U=b_U+\sum_{W\supsetneq U}a_{UW}b_W$ with
$D(c_U,c_V)=[V=U^c]$.
Here the abstract symbols are restricted to each vertex separately. To prove existence process unordered disjoint nonempty pairs in decreasing order of union size. Complementary pairs already pair to one. If a noncomplementary pair still pairs to one, add $c_{V^c}$ to $c_U$. This is allowed by strict inclusion. It flips the desired entry because the complement pair is unchanged. Only entries with a second set contained in $V$ can change, and all proper ones come later. The form is alternating on nonempty sets and intersecting pairs always vanish. The full set stays in the radical. Every basis change preserves the subspace of sets containing any given party. Thus the same reduction really applies at all vertices at once.

Now for each unordered cut $U|U^c$, exactly the variables indexed by $U$ on its side and $U^c$ on the other side pair, giving $x^t A_{U,U^c}y$ where sides include all corresponding qubits. Different cuts use independent coordinates. The radical coordinates contribute factor one. The signed average for the cut is $2^{-\mathrm{rank}_2 A_{U,U^c}}$ by summing over $y$. This is also the purity, since the graph-state coefficient matrix across that cut, up to local diagonal phases, consists of normalized characters with equal multiplicity for each of the $2^{\mathrm{rank}}$ distinct rows. Multiplication proves the formula, including trivial cuts.

## Exactly what transfers to memory

For **pure state preparation** in a specified one-pass order by sequential isometries with emitted systems unavailable thereafter, the minimal peak coherent bond dimension is the largest Schmidt rank across a prefix cut. Necessity follows by cutting the only connecting register. Sufficiency follows by taking orthonormal suffix Schmidt bases at successive cuts and expressing each previous suffix basis in the next physical system times the next suffix basis. These change-of-basis coefficients are isometries. Thus the individual graph cut ranks give the exact log cost there. The product alone loses location. Two Bell pairs AB and CD cost one qubit in ABCD order and two in ACBD while their full replica scalar is unchanged. State emission is a different interface from both measurement and closed command processing.

For a **streamed measurement** with ordinary intermediate channels, at a cut the past is encoded by a CPTP map $E$ to memory. For every allowed independent suffix state $\sigma$ a common target effect $P$ induces $P_\sigma=\mathrm{Tr}_{future}[(I\otimes\sigma)P]=E^*(F_\sigma)$ for some effect. In particular the complex span dimension of the required effects is at most $D^2$ for a $D$-dimensional total memory. If free classical branches have quantum dimensions $D_c$ replace this by $\sum_c D_c^2$. A **sharp** recovered subalgebra gives a stronger test below. Necessary cut tests alone do not construct compatible encoders at consecutive cuts. A postselected implementation with a variable success denominator need not obey the linear equation for the normalized target.

For an exact delayed choice of projective measurements on **every** input, with a single encoding and a choice of readout after storage, let their algebra be
$\bigoplus_i (M_{d_i}\otimes I_{m_i})$.
The minimum total output dimension is $\sum_i d_i$, or quantum dimension $\max_i d_i$ with a free classical label. For necessity a lifting effect $F$ with $E^*(F)=P$ sharp has
$P^2\le E^*(F^2)\le P$.
Equality puts $F$ in the multiplicative domain by the Stinespring intertwining relation. The algebra generated by the lifts therefore maps homomorphically onto the required algebra. A finite-dimensional star quotient retains simple blocks. Its faithful representation upstairs contains at least one copy of each retained block, and each irreducible in a classical direct sum occurs within some branch. Sufficiency is sector measurement, tracing multiplicities and retaining the sector and its matrix factor. This is the static exact version of the sharp mechanism. Compare [Bluhm, Rauber and Wolf](https://arxiv.org/abs/1708.04898) on measurement-relative quantum compression with classical side information. Two binary projective tests have irreducibles of size at most two by the two-projections lemma. Diagonalize $PQP$ on the range of $P$ and pair each eigenvector of eigenvalue in $(0,1)$ with its normalized $(1-P)Q$ component. These pairs yield orthogonal invariant planes and the remaining commuting part splits into lines.

Consequently a binary and a ternary test generating $s$ distinct retained blocks of size $3\cdot2^n$ force at least $3s2^n$ total dimensions. The factor $s$ cannot be charged as qubits with a free classical label. Neither outcome counts alone nor generation by unsharp effects suffices. For instance effects $(I+\eta X)/2,(I+\eta Z)/2$ with $0<\eta\le1/\sqrt2$ generate $M_2$ but are marginals of the POVM $(I+\eta(aX+bZ))/4$ for signs $a,b$. A classical record suffices.

## What the physical reports establish here

* T01 G00935 reports the **same effect and success normalization** on 120 spins, at least 73 qubits in physical ring order and at most 8 in column order. That would imply a gap of at least 65 qubits and a ratio of dimensions at least $2^{65}$ under matching conventions. The effect, cut witness, implementation and resource conventions need the original paper. In fact the elementary span bound alone cannot certify 73 for 120 qubits, since the operator Schmidt rank is at most $4^{60}$. No substitution of a graph-state example verifies this fixture.
* G00936 separates the two-column shared-record optimum from unrestricted streaming. G00942–45 report the binary/ternary local energy realization, momentum isolation and the later marker checks, with minimum $k$ changed from 12 to 5 and spin count from 144 to 25 at those minima. The reported aligned-witness overhead improvement from $3k$ to $2k$ has that restriction. The generic argument above assumes the block structure. It does not verify the local operators, physical encoding, approximate inverse-square threshold or rare-success threshold.
* In both cases a common retained state must answer a family of futures. Only the closed command model requires a unitary extension at each step. Free disposal in a streaming proof cannot be inserted into that extension.
