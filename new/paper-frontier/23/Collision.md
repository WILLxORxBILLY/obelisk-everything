# The missing 28 directions

## Start with force

Follow the [original algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ec844222818629c583828e3a07016a747967b6ad/algorithm-20261223/ALGORITHM.md#L1307-L1360), [32 words and December 21 sources](../MAP.md#the-built-candidate) and [v6](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/THEORY.md#L2217-L2235). Fix the cases and target before reducing the record. On binary masks, otherness is XOR. Set the polar rows to $(22,41,73,134,97,146,148,104)$ in increasing bit order. Charge $q$ adds the bit parity to the upper-triangular edge polynomial. Positive production admits $x+y$ when $B(x,y)=1$. Then $q(x+y)=1$ for charged parents. A turn $T_a$ adds $a$ precisely on that hit.

[Frame.obl](Frame.obl) starts with eight charged ports, produces $3,11$ first, then saturates by calls against the original actors. All 120 charged grades are reached. [Generator](make.py) and [checks](check.py) test these occupied fibres.

* Six readers $2,4,16,32,64,128$ cannot separate the original frame and its turn by 22. Reader 11 separates them. The [relative-frame proof §§1–2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53b03e84fce52f9d30bba55bca9850b7850e6b14/new/joint-acquisition-frontier/RELATIVE-FRAME-AND-HIDDEN-SECTION-20270102.md#L15-L50) gives sharp preparation cost two at seven readers. For all seven the common perpendicular is the singular line $s=144$. A linear isometry fixing the panel pointwise must differ from identity by $\lambda s B(s,-)$, impossible for $\lambda=1$ by charge. This proves rigidity on the simultaneous ordered frame.
* On one charged case the same record has **64 singletons and 28 doubles**. The doubles are precisely $\{x,x+s\}$ with $B(x,s)=0$, $q(x)=1$. In particular 2 and 146 collide while reader 1 differs. The native force verdict is free. Adding reader 1 recovers the full charged case and the derived root readings. Grade comparisons alone leave every lift sign free.

This is the actual change of target that drives the calculation. A force test over single columns loses the constraint of one common isometry. We now use its discarded pairs to identify a missing space of coherent observations.

## Real realization and a second eight-space

Let $\eta$ have diagonal one and strict lower part given by the polar rows. The signed product on the grades uses this bilinear cocycle. The singular independent masks $9,6,96,144$ span a maximal totally singular space, hence $q$ is split. Choose a hyperbolic basis. There the real shift and sign matrices on four bits give the $16^2$ orthogonal monomials of this algebra. Indeed their squares and commutators are prescribed by $q,B$, and changing between two bilinear cocycles with these data is rephasing by the upper-triangular quadratic of their alternating difference. This constructs the real $J_x$ of [the theorem](Frontier.md). Each charged $J_a$ is skew. $R_a=(I+J_a)/\sqrt2$ conjugates $J_x$ to itself on a miss or $J_aJ_x$ on a hit, squares to $J_a$ and has fourth power $-I$. Thus the eight rotations supply the whole signed kernel. These are stipulated coherent controls.

Now use a different, **eight-dimensional** Euclidean space to analyze their grade permutations. The charged masks
$$1,\ 2,\ 4,\ 39,\ 11,\ 27,\ 97,\ 148$$
give the $E_8$ tree with zero-based parents $-,0,0,2,0,4,5,6$ under binary comparison. Form its integral Cartan matrix $C$ with diagonal two and edge entries $-1$. It is positive definite of determinant one. Identify its simple-root lattice modulo two by these masks. Half squared length modulo two is $q$. [Exact reflection closure](geometry.py) finds 240 norm-two roots in opposite pairs, one line per charged mask. Simple reflections reduce to the charged turns. Every charged turn belongs to the original group by positive closure and conjugation. Conversely all charged masks occur in the root orbits, so root reflections lift all original generators. An element reducing to identity must fix every root line, hence has common sign on the connected simple system. The lifts therefore define on $O$ the nonzero representation
$$
 W(A)=\det(A)\,\Lambda^2 A
$$
independently of the scalar choice. This uses the classical Weyl reduction, reconstructed here on the supplied ports. The grade group has order 348,364,800 by [permutation calculation](query.g), also the standard split orthogonal order $2\cdot 2^{12}(2^4-1)\prod_{i=1}^3(2^{2i}-1)$. Thus it is the full group.

## Collision basis theorem

For **every** nonzero singular $s$, choose one length-$\sqrt 2$ root $X$ over each charged $x$. In the carrier of $W$ form
$$
  X\wedge X' \quad\text{for every unordered collision } \{x,x+s\},\quad X'\text{ over }x+s.
$$
There are 28 by transitivity or the split six-dimensional quotient $s^\perp/\langle s\rangle$, with $2^5-2^2$ charged classes. These form an orthogonal basis of squared length four. Sign and ordering matter only to the choice of oriented unit vector. The stabilizer of $s$ acts monomially with an additional determinant sign.

Indeed the partners are distinct orthogonal roots by parity. For two different pairs all four cross products have the same parity. If even all vanish. If odd all are $\pm1$. The sum of the four roots is zero modulo two, so its half belongs to the even lattice. Its squared norm is two plus half the sum of the four cross products. Thus that sum is divisible by four. The sign product is positive and the cross determinant vanishes. This is precisely the exterior inner product. [Exhaustive control](results.txt) checks 105,840 entries over 135 choices. An unsigned collision count alone would miss the next obstruction.

## Why five permutation factors fail

For any five-tuple let $U$ be its span. Select any three-space $L\subset U^\perp$. We prove that its pointwise-complement stabilizer (fixing $L^\perp$ pointwise) has no invariants on $W$. It suffices because an equivariant map from the tuple permutation module sends each orbit seed to a stabilizer-fixed vector.

Every charged $x\in L$ supplies a reflection. On the twisted exterior square its fixed vectors must be divisible by the corresponding root, since the reflection alone must act by minus. Three independent such roots leave no bivector. Distinct charged masks in a binary plane number at most three, so four charged masks suffice. Three independent masks also suffice by reduction of minors. If $B|_L=0$ and $q|_L\ne0$ there are four. At polar rank two with charged radical there are four, and with singular radical and anisotropic quotient there are six.

We use the shear $D_{a,b}x=x+B(a,x)b+B(b,x)a$ on a totally singular plane. Its root lift is an involution of determinant $+1$ and exterior trace $-4$. Check one plane, $a=9,b=6$. The lift fixes simple roots 1,2,3,5 (one-based), negates 7,8 and sends 4,6 to the columns
$$(-2,-1,-2,-1,-1,0,0,0),\qquad(-2,-1,-1,0,-2,-1,0,0).$$
These preserve $C$, reduce correctly and give trace zero and square identity. Conjugacy follows by extending a singular pair to a hyperbolic basis. [Direct replay](check.py) also tests every plane.

* For a totally singular $L$ the seven planes give the seven nonzero elements of the additive shear group $\Lambda^2 L$ (all bivectors in three dimensions are simple). The average trace is $(28-7\cdot4)/8=0$.
* In the remaining case write $L=\langle a,b,s\rangle$ with singular generators, $B(a,b)=1$ and $s$ radical. The two charged masks $a+b,a+b+s$ force precisely their collision line in the exterior square. $D_{a,s}$ swaps the root lines. Its lift squares to identity, so the exchange negates their wedge. Its determinant twist is positive. There is no survivor.

This proves absence without an irreducible-character table. For the exact deficit the [class trace check](geometry.py) independently evaluates the lift over representatives from GAP. The character has norm one, and
$$
 \sum_F \chi_W(F)t^{\dim\ker(F-I)}
 =28(t+1)(t+2)\prod_{i=0}^5(t-2^i).
$$
At $t=2^j$ divide by $|O|$ for multiplicity. Removing the twist already gives multiplicity one at $j=2$, a decisive negative control.

## A constructive inverse at six factors

Here is an upper certificate independent of the large character table. For the full group take $z=0$, for a twelve-call grade read take $z=1$ or $9$ and work in $H_z$. Choose three independent totally singular mutually perpendicular directions $a,b,c$ orthogonal to $z$ and with span disjoint from $\langle z\rangle$ for $z\ne0$. Use respectively $(6,9,96),(6,9,96),(6,96,144)$. The shears on $(a,b),(a,c),(a,b+c)$ are the three nonidentity elements of a four-group $K$.

For each plane use a basis of its perpendicular, six entries, beginning with $z$ if nonzero. The pointwise stabilizer is just the corresponding order-two shear subgroup. Indeed the difference from identity maps into the plane and factors through the two polar coordinates. Charge preservation requires an alternating two-by-two matrix, giving exactly two choices. For nonzero $z$ drop the known first entry. Thus the remaining tuple orbit is a permutation representation induced from this subgroup.

Take the three orbits disjoint. For each one can distinguish its ordered basis by the radical of the pulled-back form on six coordinates. Choose the two plane generators as basis entries then add arbitrary combinations of the complementary entries to them, excluding the fixed $z$. This gives distinct graph subspaces, at least 64 choices for $z\ne0$ and 256 otherwise. [Explicit selections](check.py) give three disjoint orbits for each nonzero representative and 48 for zero.

Each triple contains a regular representation. Within $K$ the three two-point actions collectively contain all four characters, as each nontrivial character kills exactly one involution. Choose one trivial line and the three difference lines and induce by a transversal to the whole group in question. This is an explicit isometric embedding by permutations and four-point Fourier transforms. Six permutation factors thus contain 16 copies of the regular module of $O$. Five factors restricted to either nonzero stabilizer contain a regular module.

For twelve calls select one nonzero total $z$. Read $Fz$, undo a chosen transporter on the remaining factors and read the stabilizer element from its regular orbit. The sign at $z$ is now immaterial. For thirteen use six permutation factors to read $F$ and entangle the last sixteen-level register maximally with the copy index. Undo a known representative of $F$ and distinguish the orthogonal $J_b$ by vectorization. These probes need **no spectator system** beyond the 48 or 52 queried qubits. The decoding operations and the classical record still cost resources. The preceding lower proof and [odd/even reduction](Frontier.md) establish exact costs 12 and 13 even with adaptive assistance.
