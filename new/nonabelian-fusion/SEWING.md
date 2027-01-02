# Theorem T. Reconstructing every boundary flag

[Theorem S](YANG-AUDIT.md) gives the equivariant primary line and counts its jets. At a stable tree, normal derivatives cost one unit of order for each vacuum edge, even when all the flags at a component have become vacuum. Here is a correction at the level of subspaces. It uses the existence and grading input of O. No positivity of the Yang–Lee state spaces is assumed.

## The sector shift

Work in a parallel frame on a named root chart. Write $P_S$ for the simultaneous projector with vacuum precisely at S, and $k_0(S)$ for the number of vertices incident only to vacuum flags, counting the original marks as active. At a point of this stratum let $W_a$ be the raw osculating span through order a of the **one** normalized primary column. Then
$$
                  F_j=\bigoplus_S P_S W_{j+k_0(S)} .
$$
The sum uses admissible sectors only. The sign of the invariant form on each successive orthogonal difference is $(-1)^j$ in the normalization of R. The formula requires no limit along a chosen smoothing path. Knowing just the unprojected ranks would not specify which direction to restore.

**Proof.** The coefficient calculation in S identifies the projected jets in sector S through order a with the tensor product filtration on active primary columns through total order $a-|S|$. Use zero for negative orders. On each component with at least four active flags this is the Hodge filtration by S on smooth configurations. Components with zero, two or three active flags give a single line. To compare with the restricted ambient Hodge filtration we give the uniqueness argument in detail.

Over the product of open component moduli, topological factorization gives the projective identification between this sector and the tensor product of the active block systems. Indeed cut along the fixed splits in a smoothing, transport on the complementary punctured spheres and reglue. Choices of collars differ by twists acting by scalars in this sector. Generating loops in each factor can be lifted in that factor alone and propagate the vacuum labels by the unit. This uses only flat ribbon gluing. The system is projectively irreducible in the sense of invariant linear subspaces. Each pure action on active labels occurs because a motion can avoid the extra forgotten marks, and the components vary independently. Apply the irreducibility of Polar and the complex matrix algebra theorem of Burnside factor by factor. This includes one-dimensional factors.

In local flat bases compare the two polarized variations using a flat representative T of this projective identification, scaled to determinant of modulus one in flat determinant units. Such units exist since both sides preserve nondegenerate Hermitian forms. Representatives on overlaps differ by constant phases. The squared Hodge norm of T in the Hom variation is therefore single-valued. It is bounded at all additional nodes. Indeed pass to a small sector of a plumbing chart with chosen fifth roots. The ambient restricted metric extends there by O and fixed-node descent. The active metrics extend as well. On forgetting flags, a surviving node parameter is the product of the parameters on its contracted chain times a unit, by composing the affine changes of scale. Thus it lifts after taking roots of the unit locally. Both parallel frames have bounded and boundedly invertible Hodge metrics on the closed smaller chart. T is constant on a chosen branch, with at most finite projective ambiguity at these nodes and phase ambiguity after normalization.

On any coordinate disk write the flat connection on Hom as $D+\Psi$ with D unitary and $\Psi$ self-adjoint in real directions. For a polarized variation the Higgs form is holomorphic for D and its adjoint is antiholomorphic. Thus $D_x\Psi_x+D_y\Psi_y=0$ in Cartesian coordinates. Since $D_i T=-\Psi_i T$, twice differentiating the squared norm gives
$$
           \Delta\|T\|^2=4\big(\|\Psi_x T\|^2+\|\Psi_y T\|^2\big).
$$
The bounded plurisubharmonic function extends across the added divisors by upper limits and is constant by compactness on the connected product of stable component moduli. Consequently T is D-parallel and killed by both Higgs parts. Decompose T by the difference of the two grade indices. D preserves differences and each Higgs part shifts them uniformly, so every component is flat. Each transforms with the same phase as T. Composing with the inverse of T gives a single-valued parallel endomorphism and hence a scalar by irreducibility. Only one difference can occur. The least sector grade is $|S|-k_0(S)$ by O's trivalent rule, whereas the tensor product starts at zero. This fixes the shift and proves the formula.

**Changing the output.** On the whole smooth base compare the original variation with its pullback by any permutation of the equal labels. Use the projective ribbon identification, including capping and exchanging the distinguished output. It extends projectively across the rooted boundary because permutations preserve the independent roots. The same norm argument applies, now with irreducibility of the full pure system and both minimal grades zero. Thus the highest line is carried to the highest line. Together with S this gives equivariance of the primary prescription even with an output change, up to the common marking scalar. For the pure deck action the direct continuation and extension of S already suffice without this metric argument.

**Independent check at a corner.** The last irreducibility argument can also be replaced by direct evaluation. Refine every vertex to trivalent ones as for the count in S. For at least two active flags, insert each vacuum flag on an active arm. These new labels are forced by the unit. For no active flags the unique refinement is all vacuum. In the limit both splittings therefore use the same active trivalent kets with the prescribed shift, by O. The flat comparison identifies these kets by the cut projectors. In a common frame and after subtracting the minimal sector grade, write the two systems of grading projections as $A_i,B_i$. The grade-difference-zero part of the comparison is $\sum_i A_i B_i$. It is parallel by the preceding calculation. It tends to the identity along this refinement and hence equals the identity everywhere. Applying $A_j$ on the left and $B_j$ on the right separately shows $A_j=B_j$. This gives the input and conclusion of [Rectify.align](Rectify.lean). In that file the base point can be the limiting trivalent splitting in the chosen frame. The constancy across the limit uses continuity on uniformizing charts.

For an unmarked center with three three-leaf tails the missing direction at order two is exactly the all-vacuum central sector. Its leading tensor comes from the three first normal derivatives together. They recover it even though no combination of derivatives through order two can do so.

## The complete nine-point census

[strata.py](strata.py) generates all stable trees rooted at the output by unordered collections of at least two incoming branches. A branch is a leaf or a smaller such tree. Equal subtrees contribute factorials to the automorphism order, so the label weight is $8!/|\operatorname{Aut}|$. Every internal edge is independently tested in both colors. The following entries are successive dimensions, before the sector shift. The corrected sequence is always $1,6,10,4$.

| Jet increments | Named stable trees |
|---|---:|
| 1, 6, 10, 4 | 434779 |
| 1, 6, 10, 3, 1 | 5040 |
| 1, 6, 9, 5 | 17920 |
| 1, 6, 9, 4, 1 | 115920 |
| 1, 6, 9, 3, 2 | 68418 |
| 1, 6, 8, 4, 1, 1 | 15120 |
| 1, 6, 8, 2, 4 | 2835 |

This weights named combinatorial types, with no probability measure on curves. The [interactive tree](roots.html#primary) resolves individual sectors. The enumeration checks the two formulas against one another and the comb dimensions. The proof in arbitrary arity uses the Ward bound in S.

## Computing the line and the first nonlinear term

There is a constructive answer to the failed quadric in R. Write the finite insertions as $0,x_1,\ldots,x_d,1$, put $x_{d+1}=1$, $t_i=x_i/x_{i+1}=s_i^5$ and take the output at infinity. Fix the branch on the increasing positive real chamber. Normalize every allowed primary three-point coefficient to one. In this normalization the two four-point solutions with the common primary scale included are
$$
\begin{aligned}
 y_\tau &= [x(1-x)]^{1/5} {}_2F_1(1/5,2/5;4/5;x),\\
 y_1 &= x^{2/5}(1-x)^{1/5} {}_2F_1(2/5,3/5;6/5;x).
\end{aligned}
$$
Indeed translation and dilation in the first null equation of S eliminate the derivatives at zero and one. The resulting equation is
$$
 (5/2)y''=\frac{2x-1}{x(1-x)}y'
       +\frac{h}{x^2(1-x)^2}y,\qquad h=-1/5 .
$$
Substitution gives Gauss's equation. The two distinct exponents and leading coefficients fix the solutions. Under $x\mapsto1-x$ the first row of the connection matrix is $(\varphi,D)$ by the [Gauss connection formula](https://dlmf.nist.gov/15.8) and reflection, with
$$
 D=\frac{\Gamma(4/5)\Gamma(-1/5)}{\Gamma(1/5)\Gamma(2/5)},\qquad
 g=\frac{D}{i\sqrt\varphi}.
$$
The reflection preserves the equation and squares to one. Rescale the vacuum coordinate by g to obtain exactly the symmetric F of Polar. The reflected basis diagonalizes the other pair by its two exponents. In the comb this change multiplies the coordinate with vacuum set A by $g^{|A|}$. Only the vertex fusing two active inputs to vacuum has been rescaled.

After removing the common factor $\prod_i s_i^i$, the resulting column is
$$
          v_A(s)=g^{|A|}\left(\prod_{i\in A}s_i\right)
               \sum_{m\in\mathbb N^d} C_A(m)t^m,\qquad C_A(0)=1 .
$$
Here is a finite algorithm for **every** coefficient. Assign the irreducible highest weights 0 and h to vacuum and active edges respectively. At each level $m_i$ use the words of negative Virasoro modes ordered by integer partitions and take the Gram matrix of the contravariant bilinear form with highest norm one. Form the irreducible quotient by its radical. Use the inverse Gram on independent columns, including the empty matrix for a missing level. With incoming word A of highest weight r and outgoing B of highest weight l, write $|A|$ for total mode degree in the following recursion only. The matrix elements of a primary at one obey
$$
\begin{aligned}
 C(L_{-k}B,A)&=(l+|B|-r-|A|+kh) C(B,A)+C(B,L_k A),\\
 C(\varnothing,L_{-k}A)&=(r+|A|-l+kh)C(\varnothing,A).
\end{aligned}
$$
These follow by commuting the mode past the field and using homogeneity. Evaluate positive modes by the Virasoro bracket at $c=-22/5$. Starting at the incoming highest state, multiply each successive matrix by the propagated column, then apply the outgoing inverse Gram. End on the highest covector. This is precisely radial grade extraction from S. The [implementation](primary.py) checks both radicals on every matrix used and independently checks the hypergeometric solutions through level eight.

**Connected coefficient theorem.** Suppose $i<j$ are absent from a background B and $B\cup\{i,j\}$ is separated. Set $m=j-i-1$ and $q=|B\cap(i,j)|$. Abbreviate adjoining endpoints by subscripts. In the above normalization,
$$
\begin{aligned}
 v_Bv_{Bij}-v_{Bi}v_{Bj}
 &= g^{2|B|+2}s_i s_j\prod_{b\in B}s_b^2
     \prod_{i<k<j}t_k^{1+\mathbf1_{k\in B}}\,U(t),\\
 U(0)&=-\frac{1}{10\cdot2^{m-1}}\left(\frac8{11}\right)^q .
\end{aligned}
$$
In particular $|U(t)|\ge |U(0)|/2$ sufficiently near the origin. This is a local analytic bound on a period minor. It gives no lower bound on circuit leakage.

**Proof.** Strip the indicated common powers of g and s from the two products. Setting any intermediate level to zero separates the two endpoint choices through a one-dimensional propagator, so the determinant vanishes modulo the first excited power on that edge. This means divisibility by $t_k$ on an active tube and $t_k^2$ on a vacuum tube, whose level one vanishes. These divisibilities multiply by the convergent Taylor expansion. To find the first surviving coefficient set all other tube variables to zero. At intervening tubes retain only the highest and the first excited states. No larger level can contribute. Their propagator is $\operatorname{diag}(1,u/G)$ with $(u,G)=(t_k,2h)$ or $(t_k^2,c/2)$ respectively. At the ends the two choices of channel give the matrix and its transpose
$$
 \begin{pmatrix}1&h\\1&2h\end{pmatrix}.
$$
Between active tubes the vertex is $\left(\begin{smallmatrix}1&h\\h&-4/25\end{smallmatrix}\right)$. Between an outgoing vacuum tube and incoming active tube it is $\left(\begin{smallmatrix}1&2h\\h&12/25\end{smallmatrix}\right)$, with transpose in the opposite case. These follow from the two commutations above. The determinants are h except for the mixed vertex with determinant $-2h$. Vacuum tubes are isolated and away from the ends, so each changes two vertices and one inverse Gram by a net factor $4(2h)/(c/2)=8/11$. Multiplying determinants gives the formula, also for a single intervening tube. [Interaction](Interaction.lean) proves this product for arbitrary legal chains over the rationals.

Thus the relation of R breaks already at $-g^2 s_1s_2^5s_3/10$ in the actual analytic line. At nine points the separate Ward computation checks all 22 choices of endpoints and background and 122 lower coefficients. [Primary.obl](Primary.obl) retains the four-bit support of the initial term for endpoints one and four and empty background. After removing $-g^2/20$ the Boolean restriction is the product of four bits. The two endpoint readings and the two inner readings each compress by one product, yet their translated responses distinguish all sixteen states. This is a native test of the support record. Complex conformal blocks, Hermitian metrics and differential operators belong to the mathematical realization.

## A second reconstruction from linear equations

On a good moving sphere in S one may avoid any choice of conformal series. Use the prescribed source line and flat matrices there. Cover the sphere by finitely many coordinate disks whose closures lie inside larger trivializations, including uniformizers at the marked points. Scale to unit disks and use square summable Taylor coefficients in each local frame of the Hom bundle. Every actual section belongs to this auxiliary Hilbert space by extension to the larger disks. Interior evaluations are continuous by the geometric series inequality. Impose the inertia and transition equations by evaluations on countable dense sets on each overlap branch. Continuity gives the full equations, so their common kernel consists exactly of the global sections.

Take Riesz rows for these equations. Subtract the projection to the first N rows' span from arbitrary seeds and evaluate. [Recover](Recover.lean) proves strong convergence to projection onto the solution space and identifies the image over all seeds. By S and [Seams](Seams.lean) this image at any point is precisely the primary line in the given source frame. The specialization injection in that formal implication can be chosen by the dimension inequality on the kernel and extended linearly to the ambient space. It has no canonical evaluation interpretation. The limit is independent of the auxiliary norms. No finite truncation rate or matched runtime comparison is claimed.
