# 61 · Unequal cells and a common exterior plane

[Claude's THIRTEEN at b0e26f1e](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Pairing and sign groups](../../geometry/README.md) · [The earlier plane invariant](../../structure/planes/README.md) · [Report 60](../../closure/sharp/README.md) · [Exact tables](controls.csv) · [Slice audit](Audit.md)

Claude's exterior cube is valid. Its two bounds discard that the ordinary trace and exterior trace see the **same** change of eigenbasis. Even restoring their full joint polygon and all linear conditions on the characteristic coefficients can still leave impossible cheaper pairs. The missing condition below is exact for any pair having one balanced factor. It also yields a sharp common-law test at order three. This result applies to single pairs and conditional laws. It does not prove the global crossing.

## 1. The exact mixed characteristic polynomial

Write $t,e_2,e_3,e_4$ for the elementary coefficients of the actual roots of XY. For a balanced factor $X=(d+b)P-bI$ with d,b nonnegative and P a rank-two orthogonal projector, take any Hermitian Y with eigenvalues $y_1,\ldots,y_4$. Work in its eigenbasis. Write $c=d+b$.

**Theorem.** The characteristic polynomial is attainable at these spectra if and only if it can be written
$$
 \sum_{i<j} z_{ij}\prod_{h\in\{i,j\}}(\lambda-d y_h)
                     \prod_{k\notin\{i,j\}}(\lambda+b y_k),             \tag{1}
$$
where $z_{ij}\ge0,\ \sum z_{ij}=1$ and the three numbers
$$
 \sqrt{z_{12}z_{34}},\quad \sqrt{z_{13}z_{24}},\quad\sqrt{z_{14}z_{23}}
$$
are side lengths of a possibly degenerate triangle. Equivalently, writing their squares as $A,B,C$, require $2(AB+BC+CA)\ge A^2+B^2+C^2$. This condition is polynomial and includes zero products. It applies to all mixed orientations, singular matrices and multiple roots.

**Proof.** Take $P=VV^*$ with V an orthonormal 4 by 2 frame. With $D=\lambda I+bY$ invertible, the determinant lemma gives
$$
 \det(\lambda I-XY)=\det D\ \det[V^*\operatorname{diag}((\lambda-d y_i)/(\lambda+b y_i))V].
$$
Use Cauchy–Binet with $z_{ij}=|\det V_{\{i,j\}}|^2$. The identity extends polynomially. The minors are the coordinates of a unit decomposable complex bivector w. Their single Plücker relation is $w_{12}w_{34}-w_{13}w_{24}+w_{14}w_{23}=0$. Its three products use disjoint phase variables, so such phases exist precisely by the triangle inequalities. Conversely that relation is the Pfaffian of the skew coefficient matrix. Vanishing Pfaffian and unit norm give rank two and thus a simple bivector, whose factors can be orthonormalized and rephased. This constructs P. The normalization also gives $P_{ii}=\sum_{j\ne i} z_{ij}$ using symmetric subscripts on z. ∎

## 2. An explicit interaction lost by additive corrections

Write $y=(A+p,A-p,-B+q,-B-q)$ in sign blocks with $A\ge |p|,B\ge |q|$. Put
$$
 R=z_{12}+z_{34},\quad W=z_{13}-z_{14}-z_{23}+z_{24},\quad
 \Delta=AB+(A^2+B^2-p^2-q^2)/2,\quad h=(A^2-p^2-B^2+q^2)/4 ,
$$
$$
 v=(h-Bp,h+Bp,-h+Aq,-h-Aq),\qquad
 \ell_i=c^2 v_i-bc\, y_i\left(\sum_j y_j-y_i\right).
$$
Then the signed coefficient satisfies the exact identity
$$
 \boxed{e_2=b^2 e_2(Y)+\sum_i\ell_i P_{ii}
                   +c^2(-AB+\Delta R+pqW).}                             \tag{2}
$$
Indeed expanding each column of (1) gives the terms $b^2e_2(Y)$, the two linear terms in $-bc$, and $c^2 y_i y_j$. The last product is $c^2(v_i+v_j-AB+\Delta R_{ij}+pqW_{ij})$ on that column. Also $|W|\le1-R$.

This is an obstruction to recovering R by affine combinations of $t,e_2,e_3$ and arbitrary diagonal overlap corrections. On the four mixed columns the alternating difference with signs $+,-,-,+$ kills every constant and every sum $f_i+f_j$, including t and $e_3$ (for the latter use the adjugate, or continuity at zero). It gives $4c^2pq$ on $e_2$. Thus if $cpq\ne0$, the coefficient of $e_2$ would have to vanish, leaving only additive columns. But the two complementary column sums of an additive table are constant across partitions, unlike R. The product of the two splittings times W supplies precisely the missing term. The obstruction concerns this specific linear description.

If $Y=(a,a',-s,-s)$ and $dbs>0$, the formula simplifies drastically:
$$
 F=e_2+(d-b)s\,t/2-(d-b)e_3/(2dbs)
   = F_{\rm aligned}-c^2(a+s)(a'+s)(1-R)/2.                           \tag{3}
$$
Here $F_{\rm aligned}$ is the value on column 12. Substitution in (1) gives equal values on 12 and 34 and a common lower value on all four mixed columns. The [symbolic check](check.py) verifies (2) and (3) for all six columns. A split positive group is permitted.

## 3. A nonsingular slice solved sharply

Take spectra $X=(3,3,-1,-1), Y=(4,2,-1,-1)$ in trace-four units. Fix Y diagonal, so $X=4P-I$. For this section only write the raw price as
$$
 C_\kappa=\sum r_i^2-(1/4-\kappa)S^2,\qquad S=\sum r_i,\quad r_i=|\lambda_i(XY)|.
$$
To pass to trace-one matrices divide by 256. The normalized price of 60 is $C_\kappa/[4(1+4\kappa)]$.

The compression of P to the first two axes has diagonal $1-\alpha,1-\beta$ and off-diagonal entry of squared modulus $\gamma$. It can be any positive contraction Q by taking a frame with blocks $\sqrt Q$ and $\sqrt{I-Q}$. Thus the **exact** range of the coefficients is
$$
 0\le\alpha,\beta\le1,\quad 0\le\gamma\le\min(\alpha\beta,(1-\alpha)(1-\beta)),
$$
$$
 t=20-20\alpha-12\beta,\quad e_3=162-120\alpha-144\beta,\quad
 e_2=(13-20\alpha)(7-12\beta)+18-240\gamma,\quad e_4=72.              \tag{4}
$$
Indeed $Y=-I+\operatorname{diag}(5,3,0,0)$, $\operatorname{adj}X=12P-9I$, $\operatorname{adj}Y=\operatorname{diag}(2,4,-8,-8)$. Use $2e_2=t^2-\operatorname{tr}((XY)^2)$. Expand that trace as $16\operatorname{tr}((PYP)^2)-8\operatorname{tr}(PY^2)+22$, with the first trace equal to $\operatorname{tr}((Q\operatorname{diag}(5,3)-I_2)^2)$.

**Theorem.** For $19\le t\le20$ the exact minimum at fixed t, for any $\kappa$, is
$$
 \boxed{(t-7)^2+13-(1/4-\kappa)t^2 .}                                  \tag{5}
$$
For all such t all roots are positive real. Indeed let $P_0$ project on the first two axes. The norm of $P-P_0$ is at most $\sqrt{\alpha+\beta}\le1/\sqrt{12}$ by the two principal angles. Along $X_\theta=4P_0-I+4\theta(P-P_0)$, $0\le\theta\le1$, $X_\theta-3Y^{-1}$ is positive definite since the initial lower eigenvalue is $1.5>4/\sqrt{12}$. Thus $X_\theta Y-3I$ is similar to a Hermitian matrix. Moreover $X_\theta$ remains invertible since on the positive and negative coordinate blocks its forms are respectively bounded below by $3-4(\alpha+\beta)$ and above by $-1+4(\alpha+\beta)$. The real roots start positive and cannot pass through zero.

Put $h=20-t$. Substitution of (4) gives
$$
 \sum r_i^2=(13-h+12\beta)^2+(7-12\beta)^2-36+480\gamma .
$$
The minimum requires $\beta=\gamma=0,\ \alpha=h/20$. This forces P to contain the second axis and its other line to have squared overlap $1-h/20$ with the first axis. All such projections attain equality and are equivalent under the stabilizer of Y. In particular an explicit attainer uses that second axis and the line through $\sqrt{1-h/20}\,e_1+\sqrt{h/20}\,e_3$.

### Two different losses of information

The four commuting triples $(t,e_2,e_3)$ are
$$
 (-12,53,-102),\quad (0,-31,42),\quad (8,-47,18),\quad (20,109,162).
$$
All four corners in the $(t,e_3)$ polygon and every intermediate point are realizable. This follows immediately from (4) with $\gamma=0$.

* The false positive-root list $(9,8,1,1)$ gives $(19,107,161)$, with products 9 and 8 in $[6,12]$. It meets the separate trace and exterior bounds including $e_3\le162$. But the joint polygon requires $e_3\le6t+42$, violated by 5. Even $(9/k,8/k,k,k)$ for $k=101/100$ violates the joint line with strict singular-value prefix product tests of orders one through three. The first list underprices (5) by exactly 10.
* At $t=19$ the joint line alone recovers **more than 8** of those 10 units, even in the relaxation allowing $S\ge19$. Write $s=p+u$ for the sum of paired products from the [audit](Audit.md), so $12\sqrt2\le s\le18$. The signed inequality there gives $e_3(r)\le156+12(S-19)$. Completing the square with $P_2=1,P_3=-5/6$ gives
$$
 C_\kappa\ge(.25+\kappa)S^2-\tfrac53(156+12(S-19))
 -2\left[(1-5S/12)s+\tfrac{25}{144}(s^2-288)\right].
$$
At $\kappa=7/172$ this increases with S for each such s, by $2(25/86)19-20+(5/6)16>0$. At 19 maximize the bracket on the two endpoints by convexity, obtaining $-83\sqrt2$. The improvement over the first false list is $166\sqrt2-453/2>8$.
* Even the **entire convex hull** of commuting triples fails. Consider the formal polynomial
$$
 (\lambda^2-239\lambda/20+23/2)(\lambda^2-141\lambda/20+144/23).
$$
Its four positive roots lie in $(1,21/20),(21/20,11/10),(6,61/10),(10,11)$. The prefix products of orders one through three are strictly below $12,72,72$ respectively (for the third use the determinant). Both extreme-size and middle-size products lie in $[6,12]$. The triple is $(19,938477/9200,143421/920)$. It is a strictly positive convex combination of all four triples above with weights $(1067,107353,2233,2097347)/2208000$. Yet (4) forces $\gamma=-13321/32501760$. Its cost is below the true minimum by $77/4600$. This is a sharp distinction between averaging feasible polynomial coefficients and realizing one polynomial. Neither formal list is a cheaper universe.

## 4. Exact extension to one common law

Keep a fixed balanced spectrum for X. Given any list of probes Y of arbitrary spectra, prescribe the expected characteristic coefficients of XY **with the same independent X draw law for every probe**. The following finite test is necessary and sufficient. It concerns averages of the polynomial, which do not in general determine averages of the nonlinear price.

Let $J$ on the six exterior coordinates exchange 12 with 34, 13 with 24, 14 with 23, with signs $+,-,+$ respectively in both directions. Solve for a Hermitian $H\ge0$ with trace one. In (1) use z equal to the diagonal of H in the exterior eigenbasis of each probe. Require those averaged coefficients and, in one fixed frame, require
$$
 \sigma_1\le\sum_{j=2}^6\sigma_j,\qquad
 \sigma_j=\text{decreasing singular values of }(\sqrt H)^\top J\sqrt H .       \tag{6}
$$
Whenever possible, **at most eight** balanced orientations of X suffice simultaneously, even for an infinite list.

To prove this take $H=Eww^*$ for the random unit exterior vector in (1). Then $w^\top J w=0$. Write $B=\sqrt H$ and choose a unitary U giving the complex symmetric factorization $U^\top B^\top J B U=\operatorname{diag}\sigma$. For clarity, a unitary congruence diagonalization follows by maximizing $|v^\top Mv|$ on unit vectors for a symmetric M, phasing the maximum nonnegative, then varying towards each orthogonal direction and its imaginary multiple. The mixed term vanishes, and induction finishes. If the maximum is zero, polarization gives the zero matrix. The nonnegative entries are singular values.

Almost surely w belongs to the range of B by zero mean square on its null space. Thus $w=BUr$ where $r=U^* B^+w$ and $E rr^*$ projects onto the complement of $\ker BU$. For each $\sigma_j>0$ the corresponding diagonal of this projection is one since $\ker BU$ lies in the kernel of the diagonalized form. Apply the triangle inequality to $\sum\sigma_j r_j^2=0$ and integrate. Conversely (6) gives phases with $\sum\sigma_j e^{2i\theta_j}=0$ by polygon closure (successive addition of planar vectors of fixed lengths fills the interval between the usual longest-side lower bound and their sum). Multiply the first six rows of the normalized order-eight Walsh matrix by $e^{i\theta_j}$, yielding a matrix T with $TT^*=I$. Each column of BUT satisfies the Plücker relation and the sum of their outer products is H. Use squared norms as probabilities, omitting zero columns and normalizing the others. This proves both directions without assigning any common random variable to the two independent price slots.

### Two probes suffice to expose the failure

For the spectra of §3, $F=e_2+t-e_3/3=120R-45$. Take $Y_1=\operatorname{diag}(4,2,-1,-1)$ and $Y_2=U Y_1 U^*$ with $U=2^{-1/2}\begin{pmatrix} I&I\\-I&I\end{pmatrix}$ in two by two blocks. Write $a=(e_{12}+e_{34})/\sqrt2$, $b=(e_{12}-e_{34})/\sqrt2$, $b'=(\wedge^2 U)b$. The three vectors are orthonormal and $\wedge^2 U$ fixes a. The two scores use R equal to projection mass on the planes spanned by $(a,b)$ and $(a,b')$. For any unit simple w,
$$
 R_1+R_2\le1+|\langle a,w\rangle|^2\le3/2.
$$
Indeed $2|w_{12}w_{34}|\le2(|w_{13}w_{24}|+|w_{14}w_{23}|)\le1-|w_{12}|^2-|w_{34}|^2$. Thus the maximum of $(F_1+F_2)/2$ is **45**, attained by $w=e_{12}$. All maximizing laws are supported on simple w in the three-vector span with $|\langle a,w\rangle|^2=1/2$, by the two equality requirements. The PSD candidate $H=aa^*$ gives 75 on each, violates (6), yet every single probe can be matched separately by a commuting mixture via (1). Even its two full triples are separately feasible averages. Thus two is the least number of probe contexts needed for such a failure.

More generally choose an orthonormal basis $a,h_1,\ldots,h_5$ fixed by the antiunitary $J$ followed by conjugation. Use the oriented plane whose exterior line is $(a+i h_j)/\sqrt2$ for the positive group of probe j. It is simple and its orthogonal complement has exterior line $(a-i h_j)/\sqrt2$ up to phase, by the complementary-minor identity. The corresponding sign involutions anticommute: any two positive subspaces have squared determinant overlap $1/4$ and squared complementary overlap $1/4$, so the two principal cosine squares are both $1/2$. On each two-dimensional principal block the two reflections then anticommute. For k such probes the sharp uniform mean is
$$
 \boxed{\max E F=15+60/k,\qquad 1\le k\le5 .}
$$
Indeed $\sum R_j\le1+(k-1)|\langle a,w\rangle|^2$, with equality on a probe line. For $k>1$ equality requires exactly the same span and half-mass conditions as above, now with all k axes. At five axes this gives the [ten-word star](../../structure/planes/README.md) as the geometry of a simultaneous diagnostic on **unequal** probes. It does not prescribe the optimizer, sampling mechanism or any occurrence event. To use the inequality on a mixed law one must verify the stated probe distribution and use independent conditioning on the two strata.

[Direct algebra](check.py) · [Independent matrix and Sturm reader](replay.py) · [Lean scalar steps](Slice.lean) · [Logs](check.log) [of replay](replay.log) [and Lean](lean.log). The characteristic range and extension theorem are analytic proofs. The scalar formalizations do not certify Claude's global computation.
