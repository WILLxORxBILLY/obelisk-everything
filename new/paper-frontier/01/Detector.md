# J3 · Which signed comparison tables carry the five-dimensional response?

**Main transfer.** The [Jia et al. response (B24), p. 55](https://arxiv.org/pdf/2612.48683v1#page=55) pulls back exactly to [C28](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md#L611-L620). Its *evaluation on allowed twisted backgrounds* depends on information the ordinary cohomology class forgets. We give a uniform detector and a necessary and sufficient criterion. This is a written deduction using standard characteristic classes and quadratic-form theory, without a priority claim.

## The map

Use smooth closed oriented five-manifolds. Let $V$ be an elementary Abelian two-group, with a central sign extension classified by $q\in H^2(BV;\mathbb F_2)$. This group is the space of homogeneous degree-two polynomials on degree-one variables. Evaluation on vectors gives a quadratic function $Q(v)$, the square bit of a lift. Its polar form $B(v,w)$ is the commutation bit. A $V$ background $f:M\to BV$ gives the two-form background

$$a=f^*q,\qquad BV\xrightarrow{q}K(\mathbb Z_2,2).$$

Keep exactly a choice of trivialization of $w_2(TM)+a$ as in [Eq. 130](https://arxiv.org/pdf/2612.48683v1#page=37). The pullback on background spaces sends induced bordisms to the paper's twisted bordisms, including the zero-field spin image. On ordinary cohomology the phase pulls back by naturality to

$$C(q)=\tfrac12 q\,Sq^1q,\qquad Z_q(M,f)=(-1)^{\int_M a\,Sq^1a}=(-1)^{\int_M w_2w_3}.$$

Here $Sq^1w_2=w_3$ on oriented manifolds. The half denotes the coefficient map into additive phases. For Obelisk $V=\langle X,Z\rangle$, the actual signed-word cocycle $a_1 b_2$ represents $xy$. Its lifted coboundary divided by two is the Bockstein in [LadderFive](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LadderFive.lean#L6-L26), giving exactly $C(xy)$. We pull back a one-form background along a classifying map. This does **not** identify the two symmetry types, all their fields, or their defect categories. See [LadderSurface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LadderSurface.lean#L19-L26).

## Criterion

**The map onto the binary twisted degree-five response detector is surjective iff there are $v,w$ with $Q(v)=Q(w)=0$ and $B(v,w)=1$.** More precisely, the image on reduced twisted bordism in degree five is the whole $\mathbb Z_2$ in [F29](https://arxiv.org/pdf/2612.48683v1#page=76) in this case and zero otherwise. Existence of such a pair means that $q$ restricts to the hyperbolic polynomial $xy$. Surjectivity is equivalent to finding one negative phase because (B19,B24,F29) give a single nontrivial character. The sign criterion also follows below independently of the group's order.

**A common detector.** Let $L$ be the tautological line on $\mathbb{RP}^2$ and let

$$M=\mathbb P_{\mathbb R}(L\oplus\mathbf 1^3)\xrightarrow{\pi}\mathbb{RP}^2.$$

Put $x=\pi^*w_1(L)$, $y=w_1(S)$ for the tautological line $S$ upstairs. By the real projective bundle formula (or Leray–Hirsch on $1,y,y^2,y^3$ and the zero Euler class from the tautological inclusion),

$$H^*(M;\mathbb F_2)=\mathbb F_2[x,y]/(x^3,y^4+xy^3),\qquad \int_M x^2y^3=1.$$

Indeed the last equality integrates the fibre generator over $\mathbb{RP}^3$ and then the base generator. Stably the base tangent plus a line is $3L$, and the vertical tangent plus a line is $S^*\otimes\pi^*(L\oplus\mathbf1^3)$ by the description of the tangent to a line. Thus

$$w(TM)=(1+x)^3(1+x+y)(1+y)^3.$$

The linear term cancels. The degree-two part is $x^2+x^2+xy=xy$. Map the two degree-one labels into $V$ by $xv+yw$. Then $a=x^2 Q(v)+xyB(v,w)+y^2 Q(w)$. These three monomials are independent. Exactly the specified pairs are admissible, and any gives

$$\int_M a\,Sq^1a=\int_M (x^3y^2+x^2y^3)=1.$$

This supplies a decomposable background for the paper's sign, alternative to the Wu manifold. The two labels see the projective pair of Obelisk. A lift to actual signed words would kill $xy$ and is impossible here, consistent with [dihedral_pullback_trivial](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LadderBoundaries.lean#L24-L35). Every cyclic restriction is blind.

**Why no other manifold repairs a missing pair.** If $B=0$, $q$ is a square and $Sq^1q=0$. Otherwise any isotropic vector outside the radical supplies a hyperbolic pair. Pick a partner pairing to one and add the first vector to it if necessary. If the radical has a charge-one vector, adding it toggles the charge of any nonradical vector. If the polar rank is at least four, two perpendicular nonradical vectors from different symplectic blocks have nonradical sum. Either one has charge zero or both have charge one and the sum has charge zero. Consequently the only remaining obstruction is rank two with neutral radical and anisotropic quotient. In suitable degree-one coordinates $q=x^2+xy+y^2$.

For this last case abbreviate the pulled-back labels by $x,y$. On *every* allowed manifold, Wu's formula for degree three on an oriented five-manifold and the Cartan formula give

$$\int_M q\,x^2y=\int_M Sq^2(x^2y)=\int_M x^4y.$$

After cancellation $\int(x^3y^2+x^2y^3)=0$. Replacing $xy$ by $q$ in the phase adds only $Sq^1((x^2+y^2)xy)$ to its mod-two integrand. Its integral vanishes by orientation. This proves necessity. In fact $q\,Sq^1q$ is $(Sq^2+q\cup)(x^2y)$ plus this $Sq^1$ term, directly exhibiting the twisted cancellation.

## What is lost by passing to a class

Two refinements with the same polar table differ by $\ell^2$. Their half-valued classes agree even before imposing tangential conditions. The difference is $\frac12 Sq^1(\ell^2 q)$, the coboundary of an integral lift of $\ell^2 q$ divided by four, modulo one. Conversely different polar tables restrict differently on a two-generator subgroup where their polar bits differ, by the detector and the square case. Thus **the ordinary class records exactly the polar table**. At rank two $xy$ and $x^2+xy+y^2$ are the dihedral and quaternion extension choices. They have the very same nonzero ordinary class. The corresponding twisted evaluations differ because the admissible backgrounds differ. The zero result concerns this response alone and does not annul a general anomaly of the quaternion group.

This sharpens the distinction in [C27–30](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md#L600-L618) and [triality](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md#L764-L778). The three-cycle preserves the ordinary class but need not preserve a fixed twisted background problem. For example changing a variable from $x$ to $x+y$ adds $y^2$ to $xy$, inadmissible on the fixed detector with labels unchanged. Relabelling the problem can restore equivalence. For the full direct sum of any two charged planes a detector always exists, even when each plane in isolation is anisotropic. For example take the vectors $(10,10)$ and $(01,10)$ in two anisotropic planes. Both have zero charge and they pair to one. This composes the two quadratic forms by orthogonal sum before imposing a single twist constraint. It does not stack two independently twisted systems on the same manifold. Compare the [framework's Arf calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/23b5ffb7f6a0e506d8f1a93d2b42b8c1a8831c59/framework-20261223/CHAIN.md#L461-L466).

### J4 · What must a register retain?

Apply the criterion to the formal charge of [Origin 28](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d4e68c4104893a2702fe5285cd47796649f0fc/new/relational-origin/REPORT-28.md#L9-L31). Over the full binary span its polynomial is $\sum x_i^2+\sum_{i<j}A_{ij}x_i x_j$. Thus all positive tags carry phase bit one in the relative [J2](Jia.md#j2--what-survives-as-a-binary-cell) realization with this refinement. The following conclusions require arbitrary formal additions and charge tests. Restricting to positive tags alone would change the problem.

Two labels agree on **every** translated charge iff their difference lies in $R_0=\{r\in\mathrm{rad}(A):Q(r)=0\}$. Indeed the change is $Q(r)+B(x,r)$ at each translated argument $x$. So at rank $r$ the least record takes $r$ bits for neutral radical, $r+1$ otherwise. It factors through comparison profiles exactly in the former case. The quotient is additive, and preserving $Q$ also preserves $B$ and therefore all turns. To store by a linear map into a *nondegenerate* comparison space with a freely chosen quadratic refinement requires dimensions $r$ and $r+2$, respectively. The latter lower bound follows by evenness, and is attained by adjoining one partner to the surviving charged radical line and extending the refinement arbitrarily on that partner. We do not impose a fixed Arf type or supply this new partner as a free physical operation.

A minimal connected counterexample to descent is the five-vertex path. The sum of vertices 1,3,5 has zero row and charge one. On two to four connected vertices a radical support of size one is isolated. Two must be nonadjacent and are neutral. Three span a triangle (neutral) or an independent triple which the sole remaining vertex cannot connect with even degree. Four would be the whole connected even-degree simple graph on four vertices, hence a four-cycle, also neutral. Use at least two starts for this connected claim.

[Finite enumeration and ring arithmetic](detector.py) · [Lean reduction](Small.lean) · [Index](README.md)
