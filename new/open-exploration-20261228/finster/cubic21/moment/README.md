# 128 · A cubic cost of spectral splitting and the exact fifteen-slot threshold

[Trace witness, 122](../../closure20/lower/README.md) · [Bivector isometry, 07](../../structure/planes/README.md) · [Inverse column, 114](../../partners/cavity/README.md) · [Size restrictions, 120](../../closure20/extend/README.md)

**Result.** The centered Hermitian sphere has a sharper third-moment bound once the splitting of the operators is recorded. The bound here is universal in orientation and sharp through mean length $4/7$ for balanced spectra. On the seven-row witness in 122 the cubic shortfall exceeds **1.480443** in its unnormalized trace units. A different, combinatorial test gives the **exact** finite exchangeable extension length of those label and angle statistics on the 15-dimensional sphere. It is **15**. Even with angular uncertainty $1/15000$ about each of the four nontrivial pair angles, at least $1/15$ of every iid law escapes those four windows. This last bound is sharp in the angular relaxation.

These tests constrain genuine independent pair averages. They neither imply that a compatible angular law realizes prescribed products nor prove the unrestricted price bound at $7/172$.

## 1. A simultaneous projection for every spectral label

Use the isometry of 07 from real bivectors on six vertices to traceless Hermitian operators, with $\tau=\operatorname{tr}/4$. For any nonzero traceless part use its normalized direction $H(x)$, $\|x\|=1$. Its inner product against another such direction is the normalized centered trace. Define
$$
 \delta(x)=\iota_x(x\wedge x/2),\qquad
 H(\delta(x))=\big(H(x)^3-H(x)\big)_0/2 ,
$$
where $\iota$ is adjoint to exterior multiplication and the subscript removes the scalar trace. Indeed rotate into three disjoint blocks of signed sizes $x_i$. Their lifts are commuting involutions with scalar triple product. The coefficient after cubing and removing the trace is $x_i(3-2x_i^2)$, giving $\delta_i=x_i(1-x_i^2)$. In particular $\langle x,\delta(x)\rangle\ge0$, and $\delta=0$ exactly for a simple bivector, the balanced spectrum. The polynomial extension uses $H(x)^3-\|x\|^2 H(x)$ before removing the trace.

Given any finite signed law on these directions put $T=\int x^{\otimes3},\ m=\int x,\ d=\int\delta(x)$. With independent product integration and $z=x\cdot y$,
$$
 \iint z^3=\|T\|^2\ \ge\
 q\|m-d/2\|^2+\|d\|^2/4
 =\tfrac3{17}\|m\|^2+\tfrac{17}{56}\|d-6m/17\|^2,\qquad q=3/14. \tag{1}
$$
Because the signed weights are arbitrary this is a PSD subtraction on the full table. In particular it holds as a **matrix inequality** on all conditional label means, with the left entries given by the conditional cubic average between labels and the squares on the right replaced by their corresponding Gram matrices.

**Proof.** Fix an edge e, relabel its endpoints 1 and 2, and write
$x=p e+e_1\wedge r+e_2\wedge v+R$, with $r,v,R$ on the other four vertices. Let A,B,C,D denote the integrals of
$$
 p^3,\quad p(\|r\|^2+\|v\|^2),\quad p\|R\|^2,\quad
 \langle R,r\wedge v\rangle .
$$
Then $m_e=A+B+C$ and $d_e=C-D$. The ordered tensor entries involved in the four integrals are disjoint, including across all choices of e. A repeated edge in a degree-three monomial leaves e as the singleton, except the pure cube which already specifies e. For D the three edges form a path of length three and e joins its endpoints. Each such path fixes e uniquely. Thus summing over e and applying Cauchy separately gives
$$
 \|T\|^2\ge\sum_e \left(A^2+3B^2/8+C^2/2+D^2/2\right).
$$
There are eight and six repeated-edge terms with multiplicity three, and twelve path terms with multiplicity six. Minimize at fixed $m_e,d_e$ by taking $A=q(m_e-d_e/2)$, $B=8A/3$, $C=A+d_e/2$, $D=A-d_e/2$. This proves (1).

## 2. A sharp strengthening for actual positive masses

For a probability law set $s=\|m\|$. Let $\nu\ge\|d\|$, for instance the average of the computed splitting norms, and
$$
 L(s)=\begin{cases}(3s-1)/4&s\le1/2,\\s^3&s\ge1/2.\end{cases}
$$
For every $0\le u\le s$,
$$
 \boxed{\quad E z^3\ge 2u L(s)-u^2+q(s-u-\nu/2)_+^2 .\quad} \tag{2}
$$
Take $n=m/s$ when $s>0$. Apply (1) to $T-u n^{\otimes3}$ and retain just the first square projected on n. Its unsquared coordinate is $s-u-\langle n,d\rangle/2+u\langle n,\delta(n)\rangle/2\ge s-u-\nu/2$. In expanding the left use $E(n\cdot x)^3\ge L(s)$ by the convex minorant from 122. At zero mean use $u=0$. No simple direction hypothesis is imposed on n. This permits arbitrary spectral splitting, orientation dependence, atoms and weights.

When $d=0$ the optimized bound is
$$
 F(s)=q s^2+\frac{(L(s)-qs)_+^2}{1-q}.
$$
On $s\ge1/2$ this equals $s^6+3s^2(1-s^2)^2/11$, improving the denominator 14 in 122. **For simple bivectors the bound is attained for every $s\le4/7$.** If the mean is required to be parallel to a simple axis, the sharp answer above $4/7$ is instead
$$
 G(s)=s^6+\tfrac32s^4(1-s)^2+s^2(1-s)^4. \tag{3}
$$
For general means above $4/7$ we prove the sandwich F to G for the minimum at a given length. We do not claim those bounds coincide.

Here is the construction and sharpness proof. Take the mean along e. For simple directions $D=C$ and at each fixed p the possible values of $\|R\|^2$ fill $[0,(1-|p|)^2]$. Indeed use the two principal cosines of the plane against the coordinate plane with absolute product $|p|$. The squared complementary area is the product of the two squared sines. Its endpoints are achieved when one cosine is one and when both are equal. Varying the angles interpolates the interval. The sign is supplied by orientation.

Average each such plane over rotations in the first two coordinates and orthogonal changes on the remaining four. This attains $A^2+3B^2/8+C^2$ for the full tensor norm, using just the entries belonging to e. To see this, rotations by a half turn kill odd mixed degree. Reflections in the last four coordinates force even multiplicity at each of those vertices. Permutations equalize the diagonal entries. A triangle in the last four coordinates is killed by swapping two vertices. For two mixed edges and one complementary edge, swapping the last two indices makes the coefficient antisymmetric, leaving exactly the signed twelve paths with equal absolute coefficient. A quarter turn equalizes the two mixed rows and kills the symmetric off-diagonal terms. These finite operations suffice.

To obtain F, choose $A=\max(qs,L(s))$ and $C=3(s-A)/11$. For $1/2\le s\le4/7$ take constant $p=s$, for which $C\le s(1-s)^2$. Between $7/15$ and $1/2$ use $p=-1,1/2$ in the proportions giving mean s. Then $A=L(s)$ and C can be anywhere from zero to $(s+1)/12$, containing the desired $3(s+1)/44$. For smaller s mix the $7/15$ law with a zero-mean antipodally symmetric law in the required ratio. This proves sharpness.

For $s\ge4/7$ take constant $p=s$ and maximal complementary area. At $A=s^3,C=s(1-s)^2$ the gradient of $A^2+3(s-A-C)^2/8+C^2$ in $(A,C)$ is $(a,-b)$ with $a=s^2(7s-3)/2,\ b=s(1-s)(7s-4)/2$. Both are nonnegative, $a-b=s(7s^2-7s+2)>0$. For $p\ge0$ the directional score $ap^3-bp\|R\|^2$ is bounded below by $g(p)=ap^3-bp(1-p)^2$, convex there. For $p<0$ it is at least $ap^3$. The tangent to g at s stays below this concave negative branch by the endpoint checks at 0 and $-1$. At the latter endpoint the gap is $2s(7s^5-10s^3+12s^2-6s+1)$, with all coefficients positive after shifting $s=4/7+x$. Integrate the tangent and invoke convexity of the norm quadratic to obtain (3).

## 3. Unequal cells and a linear test on the same measure

On the type-1 square of 122 normalize the centered trace by $a_1=93/20$ to obtain z. There $H=2(X-I/2)/\sqrt{a_1}$ and $H^2-I$ has eigenvalues $\pm2f_1/a_1$, so $\|\delta\|=f_1/a_1=8/465$, using the traceless cube. Write $M=Ez,\ U=Ez^3$ under the reported conditional pair data. For any $J\in[1/4,1]$ with $\nu^2\le4h^2J$, $h\ge0$, choose $0\le u\le1$ and $l\ge0$. Equation (2) with parameter $us$ implies
$$
 E z^3\ge B(Ez),\quad
 B(y)=2u(2Jy-J^2)-u^2y+q\{2l(1-u)y-l^2y-lh(y+J)\}. \tag{4}
$$
Indeed $sL(s)$ as a function of $s^2$ is convex, with tangent $2Jy-J^2$ at J. Support the positive-part square by the linear inequality with slope $2ls$, then use $\nu s\le h(s^2+J)$. This is an affine test valid for every law with that splitting bound, including an empirical law resampled independently.

Take $h=1/87,\ l=(1-J-h)/(1-q),\ u=1-h-l$. With $J=M$ the exact conditional shortfall $a_1^3[B(M)-U]$ exceeds 1.480443. For an exchangeable list of 81 actual sites, draw twice independently from its empirical distribution. Averaging the type-1 square, normalized by its expected mass, gives moment pair $((80M+3)/83,(80U+3)/83)$ since the type mass is $1/3$ and self cosines are one. Equation (4) with $J=(80M+3)/83$ excludes that pair. The next test gives a much stronger cutoff using the angle support alone.

On an inverse column or a compressed law from 114 one may select any spectral subpopulation, tilted by any nonnegative function, and use (4) on its normalized self-product. Equivalently the unnormalized integral of $z^3-B(z)$ over the tilted square is nonnegative, including zero mass. In particular for $\rho+t\delta_i$ it is a quadratic nonnegative on the entire positive ray, with the **same coefficients** for all t if the bound on individual splitting is uniform. It cannot be applied to the inverse coupling itself.

## 4. A sharp robust exclusion with no spectral assumptions

Use the two labels 0 and 1, assigned measurably in any manner, and any unit directions in the real 15-space. Call a pair an edge if its cosine is within $\epsilon=1/15000$ of the appropriate value in this table, with closed windows and all decimals exact.

| Labels | Allowed centers |
|---|---|
| 00 | $A=-.7416514/a_0,\ B=1.5188991/a_0$ |
| 01 | $G=-.8363451/\sqrt{a_0a_1}$ |
| 11 | $P=2.6464915/a_1$ |

Here $a_0=63/25,\ a_1=93/20$. **There is no clique of 16.** In particular for two iid draws
$$
 \Pr(\text{outside windows})\ge1/15. \tag{5}
$$
All nontrivial, nonantipodal angles of 122 lie in the windows. Its claimed outside mass is only $584805186563/90000000000000$.

To prove this, among the 0 sites a B edge is transitive in a clique. Indeed two B edges at an A pair give Gram determinant at most $1+2(A+\epsilon)(B-\epsilon)^2-(A+\epsilon)^2-2(B-\epsilon)^2<0$. Thus the 0 sites split into classes of sizes $k_i$ with B within and A between. Five classes are impossible since representatives would have negative squared sum by $1+4(A+\epsilon)<0$.

In a putative clique of 16 let j be the number of 1 sites. Replace each pair by the corresponding central cosine. The Gram matrix changes in operator norm by at most $15\epsilon=1/1000$ by the absolute row sums. For diagonal h equal to $1\pm1/1000$, the central matrix with this diagonal has sign determined by
$$
 W(h)=\left(\frac{G^2j}{h+(j-1)P}-A\right)
 \sum_i\frac{k_i}{h-B+k_i(B-A)} .
$$
Indeed the 1 block is positive definite. Its Schur complement is block diagonal with blocks $(h-B)I+(B-A)J_{k_i}$ minus a rank-one constant matrix with the positive coefficient in parentheses. Here $J_k$ denotes all ones. Hence $W(h)<1$ gives positive definiteness and $W(h)>1$ gives a negative direction. The empty 1 block simply contributes zero.

For every partition of $16-j$ into at most four positive sizes, either $1-W(1-1/1000)>0$ or $W(1+1/1000)-1>0$. There are 359 cases, respectively 113 and 246. The minimum of the larger signed residual is
$$
 5089541235/353682538830337>0
$$
at $(j;k_i)=(0;1,1,1,13)$. The [ledger](cut.csv) records every case. Its positive flag means that even the lower matrix is positive definite. These alternatives require rank sixteen or violate PSD outright. The [second reader](replay.py) instead evaluates rational determinants on the span of class indicators, rescaling by $\sqrt{a_i}$ per type to eliminate the mixed radical. The complementary within-class directions are positive. This verifies the same complete list independently.

On any finite support, transfer the entire mass of one endpoint of a nonedge to the other, choosing the direction that does not decrease total edge weight. This is possible by linearity along that segment since self pairs are outside. Ending on a clique and applying Cauchy proves (5). For arbitrary laws take expectations of the finite statement on independent empirical samples and let their size tend to infinity. The bound is attained on the sphere by fifteen equiangular type-1 sites with Gram $(1-P)I+P J_{15}$ and equal weights.

**Simultaneous partner form.** Let E be the symmetric indicator of being outside the windows, and write $E(q,r)=\iint E\,dq\,dr$. On any two probabilities p and q, apply (5) to every convex mixture. The exact cross condition is
$$
 E(p,q)\ge1/15-\sqrt{(E(p,p)-1/15)(E(q,q)-1/15)} .
$$
More generally the entire matrix $E(\rho_i,\rho_j)-1/15$ is copositive on the family of inverse columns of 114, also after adjoining any compressed 41- or 44-shape laws and individual pivot atoms. This follows because all are nonnegative and the labels and windows are fixed across them. Taking q to be a marked atom forces an outside row of at least $1/15-\sqrt{14(E(p,p)-1/15)/15}$. These constraints use ordinary normalized directions, leaving radii and splits free. They constrain the same draws as the price but do not quantify the price of every escaping pair.

## 5. Exactly fifteen exchangeable slots for the angular data

At 16 slots with the seven-row angle law, every realization must contain a duplicate. If an antipodal type-1 pair occurs then no 0 can occur, since all mixed angles equal G, which is nonzero. Every other type-1 direction must be one of the antipodes since P is positive and $-P$ is absent. Otherwise, without antipodes and without duplicates all pairs would be in the windows. A duplicate contributes two ordered pairs with cosine 1. The asserted expectation from 122 at 16 slots is only $521066018093/375000000000<2$. This excludes 16 and all longer extensions.

Here is an attaining construction at 15. Each letter in a row denotes a type-0 vector. Repeated letters denote duplicates. Separate B classes with spaces. Number j counts the remaining type-1 slots. They are distinct with common cosine P except as stated. Use the exact center angles throughout.

| Type 0 | j | Exception in type 1 |
|---|---:|---|
| a b cd |11| none |
| a bb cdefg |7| none |
| abcde fghij |5| one duplicated site, four distinct |
| abcdd efghi |5| none |
| abcde fghijk |4| none |
| abcde fghii jklmn |0| none |
| empty |15| seven versus eight antipodes |

The first six distinct-site matrices are strictly positive definite by rational principal minors after rescaling. Draw the row using the seven positive rational [weights](mixture.txt) and permute all fifteen positions uniformly. Direct counting gives each same-label row of 122 with its stated mass and the mixed row with twice its mass across the two orders. This proves existence for angular statistics alone. The full orbit, signed marks and product polynomials need not be realized by that construction. In particular it is not an iid law and cannot be used to price a defeating population.

[First reader](check.py) · [First output](check.log) · [Second reader](replay.py) · [Second output](replay.log) · [Sharp and lower curves](curve.csv). Run both scripts here under Python 3 with assertions and SymPy. For the curve, split means the right side of (2) optimized at $\nu=8/465$. One can still take the larger of this and the universal sphere bound of 122. The simpleAxis column uses (3) after its switch.

[Five formal scalar checks](Moment.lean) · [Lean dependency log](lean.log)
