# 56 · Quantitative closure of the eighty contacts and a price estimate

[Exact completion, 54](../../hinge/orbit/README.md) · [Balanced product, 16](../../support/codes/README.md) · [Common shell, 14](../../support/triples/README.md) · [Local quantitative estimates, 51](../../hinge/width/README.md) · [Sign fixture, 53](../../hinge/wide/README.md) · [Normalization, 15](../../support/mixed/README.md)

## 1. A graph theorem without an initial frame

Use sixteen labels indexed by the even signs in five coordinates. Hamming distance two means adjacent, four means opposite. At each label i let $X_i$ be an arbitrary oriented unit simple plane bivector in $\mathbb R^6$. Write
$$
 z_i=\sqrt{a_i-1},\qquad V_i=\sqrt{a_i}X_i,\qquad
 G_{ij}=V_i\cdot V_j-z_i z_j,\qquad
 e_{ij}=1+G_{ij},\qquad d_{ij}=|V_i\wedge V_j|.
$$
In the balanced problem the trace-four shape is $I+\sqrt{a_i}\,U(X_i)$ using the [plane representation](../../structure/planes/README.md), and on edges $e_{ij}$ is the signed, scaled displacement from the upper hinge. No star, frame, or proximity to a fixed orientation is prescribed.

**Theorem.** Suppose $2.4\le a_i\le2.6$ and
$$
 |e_{ij}|,\ d_{ij}\le10^{-4}\quad(i\sim j),\qquad
 G_{ij}\le-1/2\quad(i,j\text{ opposite}). \tag{1}
$$
Let $h=\max_{i\sim j}|e_{ij}|,\ b=\max_{i\sim j} d_{ij},\ \eta=h+50b^2$.
Then **every opposite pair** satisfies
$$
 |G_{ij}+3|\le101\eta . \tag{2}
$$
At $\kappa=7/172$ for every probability vector, including zero masses,
$$
 \boxed{L\ge47/50+.015\operatorname{Var}_{16}z+
 .0008\sum_{i\sim j}(|e_{ij}|+d_{ij}).}\tag{3}
$$
The variance uses the uniform law on labels. Edge sums count each of the eighty pairs once. Price L uses independent draws at the *actual* weights. Equality at $47/50$ is exactly uniform D up to a common unitary. If $a_i\ge2.486$ for all i, **no opposite-pair hypothesis** is needed for the atomic crossing and its equality classification.

This gives a quantitative route from approximate contacts to price without assuming that the signed cubic diagnostic is small. In particular exact closure here has a new proof independent of [54 §2](../../hinge/orbit/README.md#2-a-global-rigidity-theorem). The latter retains its unrestricted radius range. The use of (1) as input still leaves open whether an arbitrary cheap support must exhibit these contacts.

## 2. From local incidence to rank six

The unit cosines on edges lie in $[.15,.25]$, by (1) and $1.4\le z_i^2\le1.6$. Put $\omega=b/2.4$. Their wedge norms are at most $\omega$. We first show that there is one star, with orthogonal projection $\Pi$, such that the positive semidefinite Gram T of $(I-\Pi)V_i$ has
$$
 \max T_{ii}\le25b^2,\qquad \operatorname{tr}T\le160b^2 . \tag{4}
$$

Fix a root with plane E and unit bivector X. For each of its ten neighbors write
$$
 X_i=c_i X+s_i A_i\wedge B_i+t_i A'_i\wedge B'_i+Z_i
$$
using singular value decomposition on $E\wedge E^\perp$. The two A directions are orthonormal in E, the two B directions orthonormal in $E^\perp$, $s_i\ge t_i\ge0$, $c_i\in[.15,.25]$, $Z_i\in\Lambda^2 E^\perp$, $|Z_i|\le\omega$. Simplicity gives $s_i t_i=c_i|Z_i|$. Indeed the component of $X_i\wedge X_i$ in $\Lambda^2 E\wedge\Lambda^2 E^\perp$ vanishes. Thus $s_i^2+t_i^2\ge15/16-\omega^2$ first gives $s_i>.68$, then $t_i\le.37\omega$, then $s_i>.968$, $t_i\le.26\omega$.

For two adjacent neighbors let $\alpha,\gamma$ be the acute or right angles between their A lines and their B lines, including zero. Project the wedge to $\Lambda^2 E\wedge\Lambda^2 E^\perp$. Also take the inner product of the bivectors. These give
$$
 .968^2\sin\alpha\sin\gamma\le(1+.5+.52)\omega+.26^2\omega^2,\quad
 .968^2|\cos\alpha\cos\gamma|\le .25-.15^2+.52\omega+1.07\omega^2 .
$$
Thus the sine product is at most $2.16\omega$ and the cosine product below $.245$. One sine exceeds $.866$, so the other is at most $2.5\omega$. Returning to the cosine bound the larger sine exceeds $.968$, so the smaller is at most $2.24\omega$.

All these edges have the same small-sine type. Indeed on any triangle two edges have the same type. The third must agree by the triangle inequality for the sine of the line angle (operator distance of orthogonal projections). The neighbor graph consists of the two-subsets of five coordinates, adjacent on sharing one coordinate. Each coordinate gives a four-clique, and triangles of subsets $ij,jk,ki$ connect all five cliques. If the B lines were close, one four-clique together with the root would lie within $3.4\omega$ of the bivectors of a common three-space. Use E plus the B line of one clique member. The squared total error would be at most $5(3.4\omega)^2$. But the Gram of those five planes has minimum eigenvalue at least $.8-4(.05)=.6$ by comparison to $.8I+.2\mathbf1\mathbf1^\top$. Their projections into a three-dimensional bivector space are dependent, contradicting this lower bound by testing any unit dependence.

Consequently the A lines are close. Their pairwise angles are at most $2\arcsin(2.24\omega)$ by diameter two of the neighbor graph. Since the lines are in E, choose a midpoint line in the projective circle containing them within angle $\arcsin(2.24\omega)$. To see the arc exists, lift the angles about any one of them to the interval of twice the diameter, which has length below $\pi/2$, and take the midpoint of the extreme angles. Project onto the star through this line. The root is exact and each neighbor has residual at most $\sqrt{2.24^2+.26^2+1}\,\omega\le2.5\omega$ by orthogonality of the two B directions and the Z component.

Each of the five remaining rows Y is adjacent to a triangle of root neighbors. Take three intersecting two-subsets of its four changed coordinates. Their star projections have Gram at least $(.8-2(.05)-3(2.5\omega)^2)I>.69I$. In the star identify them with vectors $u_1,u_2,u_3$ perpendicular to the star line. For the residual bivector Z of Y, $|u_j\wedge Z|\le(1+2.5)\omega$ by wedging Y with each projected row, since wedging by a unit simple bivector is a contraction. On their three-dimensional span $\sum u_j u_j^\top\ge.69 I$, hence $\sum|u_j\wedge Z|^2\ge.69|Z|^2$. In an orthonormal triple each basis term of the bivector avoids at least one of the three directions. Thus $|Z|\le7.4\omega$. Multiplying by $\sqrt{2.6}$ and squaring and summing proves (4). In particular $G'=G-T$ is a Gram in signature $(5,1)$.

## 3. Closing all opposite pairs

Write $\delta_{ij}=G_{ij}+3$ on opposite pairs. We have $\eta\le.00011$ and $\delta_{ij}\le2.5$. All diagonal entries of $G'$ differ from 1 by at most $\eta$, all adjacent entries from $-1$ by at most $\eta$, all opposite entries from $-3+\delta_{ij}$ by at most $\eta$.

### Three good pairs in every octet

Fix one coordinate and one value of its sign. The eight labels there form four opposite pairs with every cross pair adjacent. Use the half-differences and half-sums of these pairs in the projected Gram. The four half-differences have Gram with diagonal at least $.75-\eta$ and off-diagonals bounded in absolute value by $\eta$. The mixed block between half-sums and half-differences has each entry at most $\eta$ in absolute value. Taking the Schur complement leaves the four projected centers in signature $(1,1)$. Their Gram differs from
$$
 \operatorname{diag}(\delta_i/2)-\mathbf1\mathbf1^\top
$$
in operator norm by at most $3.5\eta+16\eta^2/(.75-4\eta)\le3.51\eta$, since the half-sum Gram diagonal errors before the Schur complement are at most $25b^2\le\eta/2$ by (4) and the norm of each mean residual.

That Gram has at most one positive eigenvalue. By interlacing for the negative rank-one update, the second smallest $\delta_i/2$ is at most the third smallest eigenvalue of the displayed matrix and thus at most $3.51\eta$. In the original indefinite space the centers of the two smallest pairs have exact squares $-1+\delta_i/2$. Both are timelike. Their mutual product has magnitude at most $1+\eta$, and its square is at least the product of the two negative squares by index one. Thus
$$
 \delta_{\min}\ge2\left(1-\frac{(1+\eta)^2}{1-3.51\eta}\right)\ge-12\eta .
$$
It remains to control the **third** smallest entry. Interlacing alone above gave only two. Order the four coordinates by increasing $\delta$ and restrict to
$$
 t=(-(u+v)/2,-(u+v)/2,u,v).
$$
Here $\|t\|^2\le2(u^2+v^2)$ and the rank-one term vanishes. The actual Schur complement on this two-space is bounded below by
$$
 \big(\delta_3/2-6\eta-2\cdot3.51\eta\big)(u^2+v^2).
$$
It cannot be positive definite. Thus $\delta_3\le26.04\eta$. Every opposite belongs to exactly one of ten octets, so at most ten opposite pairs can have $|\delta|>27\eta$.

### A maximum has twelve possible companions

Let $D=\max\delta>12\eta$ and choose an attaining opposite pair $v,B$. Choose an opposite A of v other than B. Then A and B are adjacent and belong to a clique $C$ of the five opposites of a label o. Relabel o as the all-positive row, and label the members of C by the unique coordinate at which they agree with o. Write A and B as a and b. Then v has minus signs at $a,b$, since it is a common opposite of A and B other than o. For each $c\ne a,b$, the row w with minus signs at $a,c$ is adjacent to v and opposite to A. These give at least twelve distinct pairs $(w,A)$, three for each of the four choices of A. There are no reversals since w is adjacent to v and A is opposite. Choose one such pair with $|\delta_{w,A}|\le27\eta$.

Put $\alpha=\delta_{v,A}$, $\gamma=\delta_{w,A}$, $\theta=\delta_{w,C_c}$. The projected Gram on C differs by at most $5\eta$ in operator norm from $K=2I-\mathbf1\mathbf1^\top$. Its signature is $(4,1)$. The remaining dimension in the projected space is positive. Project v and w onto the orthogonal line to the span of C in that space, obtaining signed scalars r and s. The unperturbed cross columns to use in this computation are
$$
 x=-\mathbf1-2(e_a+e_b)+\alpha e_a+D e_b,\quad
 y=-\mathbf1-2(e_a+e_c)+\gamma e_a+\theta e_c .
$$
Here $e_j$ denotes a coordinate vector. With $Q(u,v)=(u^2+v^2-uv)/3$, using $K^{-1}=I/2-\mathbf1\mathbf1^\top/6$ gives
$$
 \begin{aligned}
 r^2&=4-Q(\alpha,D)+E_1,\qquad s^2=4-Q(\gamma,\theta)+E_2,\\
 D+\theta&=4-rs-\alpha\gamma/2+(\alpha+D)(\gamma+\theta)/6+E_3,\qquad |E_k|\le24\eta.
 \end{aligned} \tag{5}
$$
For the error bound, each cross column has error at most $\sqrt5\eta$. The squared norm of $K^{-1}x$ is $3-(\alpha+D)+(\alpha^2+D^2)/4-(\alpha+D)^2/36$, and similarly for y. Both norms are below 1.74. Changing the columns costs at most $(2\sqrt5\,1.74+2.5\eta)\eta$ in each product with $K^{-1}$. Changing the inverse costs at most $5\eta(1.74+\sqrt5\eta/2)^2/(1-2.5\eta)$. Together with the direct entry error this is at most $24\eta$.

Over $[-12\eta,D]^2$, Q is bounded above by $Q_0=(D^2+12\eta D+144\eta^2)/3$. Thus $r^2,s^2\ge4-Q_0-24\eta\ge1.9$. If rs were negative, the right side of (5) would exceed 5, since $|\alpha\gamma|\le67.5\eta$ and $(\alpha+D)(\gamma+\theta)\ge-120\eta$. This contradicts $D+\theta\le5$. Hence $rs\ge4-Q_0-24\eta$. Keep the two mixed contributions together. Since $\alpha+D>0$, they satisfy
$$
 -\alpha\gamma/2+(\alpha+D)(\gamma+\theta)/6
 =[(D-2\alpha)\gamma+(\alpha+D)\theta]/6
 \le 4.5(D+24\eta)\eta+D\theta_+/3 .
$$
Substitution gives
$$
 D\le D^2/3+(4D+48+4.5D+12+156\eta)\eta
 \le D^2/3+96\eta,
$$
using $-\theta+D\theta_+/3\le12\eta$. First $D\le576\eta$ by $D\le2.5$, then $D\le101\eta$ by substitution. This proves (2), including $\eta=0$.

## 4. A quadratic bound on the mean displacement

Let $G_0$ have diagonal 1, adjacent entries $-1$, opposite entries $-3$. It is the Gram of $(\sigma/\sqrt2,\sqrt{3/2})$ in signature $(5,1)$. Let P be the orthogonal projection in label space onto its kernel, spanned by the ten two-sign functions. The other eigenvalues are 8 on the five single signs and $-24$ on constants. Write
$$
 S_2=\sum_{i\sim j}(e_{ij}^2+d_{ij}^2),\quad G-G_0=B+E,\qquad
 \Delta=B+E-T ,
$$
where B is supported on opposites and E on edges. Both $G-G_0$ and $\Delta$ have operator norms at most $.06$ by the maximum absolute row sum, (2) and (4).

**Compression lemma.** For any symmetric B supported on opposites, $\|PBP\|_F^2\ge\|B\|_F^2/8$. Indeed, designate the five opposite masks by the coordinate j that they preserve. The row weight $f_j$ in direction j is invariant under mask j. Expand these five functions in the orthonormal Walsh basis for uniform labels. For one Fourier index I (empty, singleton or pair) write the five coefficients as $u_j$, with sum U. Acting on a two-sign character J contributes $U-2\sum_{j\in J}u_j$ to the product character IJ. Keep only terms for which IJ is another pair. For empty I the sum of their squares is $12\|u\|^2-2U^2$. For a singleton only the matching $u_j$ can be nonzero by invariance, and the sum is $6\|u\|^2$. For a pair I only the three outside entries can be nonzero and the sum is $8\|u\|^2-2U^2$. Each is at least $2\|u\|^2$. Now sum over I, using $\|B\|_F^2=16\sum_I\|u\|^2$.

Since $G'=G_0+\Delta$ has rank at most six, the Schur complement on P vanishes. The inverse on the complementary block has norm at most $1/7.94$. Consequently
$$
 \|P\Delta P\|_F\le .008\|\Delta\|_F,\qquad
 |\operatorname{tr}(P\Delta)|\le\|\Delta\|_F^2/7.94 .
$$
With $q=\|E\|_F$, $u=\|T\|_F\le160 b^2$, the compression lemma yields
$$
 \|B\|_F/\sqrt8\le q+u+.008(\|B\|_F+q+u),\qquad
 \|B\|_F\le3(q+u).
$$
Disjoint supports and $u\le.016\sqrt{S_2}$ imply
$$
 \|G-G_0\|_F,\|\Delta\|_F\le4.6\sqrt{S_2},\qquad
 \operatorname{tr}(PG)\le163 S_2 . \tag{6}
$$

Use bars for uniform averages, $K_0=|\bar V|^2,\ \sigma^2=\operatorname{Var}_{16}z$, and $t=\sum_{i\sim j} e_{ij}/80$. The adjacency matrix is $2I+8\mathbf1\mathbf1^\top/16-4P$, by its action on the three Walsh grades. Taking the trace against G gives exactly
$$
 \overline{z^2}-1.5=\sigma^2+K_0-1.25t-\operatorname{tr}(PG)/32 .
$$
The covariance of V has largest eigenvalue at most $.5+.06/16+\sigma^2\le.51$ by centering $VV^\top=G+zz^\top$ on both sides, since $\sigma^2\le(\sqrt{1.6}-\sqrt{1.4})^2/4<.0018$. Here V is the row matrix. The centered row averages of $G-G_0$ have uniform root mean square at most $\|G-G_0\|_F/16$. Thus the variance of $\bar V\cdot V_i$ gives
$$
 .51K_0\ge .95(\bar z)^2\sigma^2-19(4.6/16)^2 S_2 .
$$
Indeed $\bar V\cdot(V_i-\bar V)=\bar z(z_i-\bar z)$ plus the centered row error. Combining these bounds yields
$$
 \boxed{\overline{z^2}-1.5\ge3.607\sigma^2-1.25 t-8.2 S_2.} \tag{7}
$$
The negative linear term in the signed hinge displacement is essential. A common inward move can decrease the diagonal price to first order.

## 5. Paying the displacement at arbitrary probabilities

By the [balanced two-angle formula](../../support/codes/README.md) the excess above $.14 z_i^2 z_j^2$ is at least
$$
 z_i z_j\{(e_{ij}+d_{ij})_+ +(e_{ij}-d_{ij})_+\}.
$$
This follows by retaining the upper clipping hinge in each block, using $(u^2-v^2)_+\ge2v(u-v)_+$ for $v\ge0$, and dropping the nonnegative variance. On the diagonal the excess is exactly $4a_i$. Use the lower matrix M consisting of the determinant floor plus that exact diagonal and the displayed edge bound only. Write $g_i=z_i^2$, and $p_i=1/16+w_i$.

For every p the diagonal plus determinant contribution is at least
$$
 .94+.67(\bar g-1.5)
 +4\sum a_i w_i^2+(.5+.28\bar g)\sum w_i(g_i-\bar g)
 \ge .94+.67(\bar g-1.5)-2.397\sigma^2 .
$$
Indeed complete the square using $a_i\ge2.4$, $\bar g\le1.6$ and $\operatorname{Var}g\le6.4\sigma^2$. Hence (7) gives
$$
 .94+.015\sigma^2-.8375t-5.5S_2
$$
as a lower bound.

Minimize the whole M form over the simplex. Its value is at least $4(2.4)/16+.14(1.4)^2=.8744$ by Cauchy. At an inactive coordinate its potential would be at most $.14(1.6)^2+3.2\cdot10^{-4}$, contradicting the first variation. At every coordinate the same bound on the off-diagonal excess and determinant forces
$$
 p_i\ge(.8744-.14(1.6)^2-.00032)/10.4>.049.
$$
The edge charge counting both orders is therefore at least $.0067\{(e+d)_++(e-d)_+\}$ on each undirected edge. For all real e and nonnegative d,
$$
 .0067\{(e+d)_++(e-d)_+\}-.8375 e/80\ \ge\ .0014(|e|+d).
$$
It suffices to test $e=0,\pm d$ and $d=0$. Since $5.5(e^2+d^2)\le.00055(|e|+d)$, (3) follows first at the minimizing p, and hence at all p. At price .94 all e and d on edges must vanish and z must be constant. By (2) the full Gram G then equals $G_0$. Equation (7) forces $a\ge5/2$. The diagonal and determinant test at a common radius gives $a=5/2$ with uniform weights. [Report 14](../../support/triples/README.md) gives the stated uniqueness.

If $a_i\ge2.486$ and some opposite has $G_{ij}>-1/2$, its excess above the determinant floor is at least $1.486$ by the same clipping estimate. The price is then at least
$$
 2.486/4+.14(1.486)^2+9.944(w_i^2+w_j^2)+2(1.486)p_i p_j>.94 .
$$
For the last step minimize the last two terms at $p_i=p_j=9.944/(16(9.944+1.486))$. This proves the extra assertion in §1.

## 6. Arbitrary clouds on the labeled support

**Cloud theorem.** Supply one conditional probability law of balanced shapes per label. Assume $2.4\le a\le2.6$ and (1) almost surely on each independent pair of distinct labels. No within-label restriction is needed. For any label masses,
$$
 L\ge .94+.015\,\mathbb E\operatorname{Var}_{16}z
       +.0003\sum_{i\sim j}\mathbb E(|e_{ij}|+d_{ij}) . \tag{8}
$$
Here the expectations use independent draws from each label. Equality at .94 requires the uniform point masses of D up to one unitary. In particular the assertion applies to laws with arbitrary internal dependence and to randomized label assignments, provided the same coupling defines both independent slots. A label used with zero probability still requires a supplied conditional law satisfying the interlabel tests.

The proof controls the loss when an atomic diagonal is replaced by independent draws in a cloud. Write $V'_i,z'_i,g'_i$ for a second draw at label i, $\delta V=V'_i-V_i$ and $\delta z=z'_i-z_i$. In this section primes on individual vectors mean second draws. Keep the other fifteen draws unchanged. Use the star of §2 with root i on the original tuple. Write $Y=(I-\Pi)\delta V$, and let $b_*$ be the larger of b and the ten $d'_{ij}$ at the new edges.

**Transverse estimate.** The star coordinates $u_j$ of $\Pi V_j$ on the ten neighbors have frame operator with at least four eigenvalues $\ge5.94$. Indeed their Gram is the restriction of $G_0+\Delta+zz^\top$. On the neighbor graph $G_0=4I+2A-3\mathbf1\mathbf1^\top$ where A is adjacency of intersecting two-subsets of five coordinates. This block has eigenvalue 6 on four centered coordinate modes. To see this, the incidence matrix M of these subsets against coordinates satisfies $MM^\top=2I+A$ and $M^\top M=3I+\mathbf1\mathbf1^\top$. Apply the $.06$ operator bound of §4. Consequently
$$
 11.88\,|Y|^2\le\sum_{j\sim i}|u_j\wedge Y|^2\le 10(3.72 b_*)^2,\qquad |Y|^2\le12 b_*^2 . \tag{9}
$$
In the left inequality every bivector coordinate avoids at least two of the four high axes. On the right the wedge equals in norm that of $\Pi V_j$ with $V'_i$, since $V_i$ is in the star. Its norm is bounded by $d'_{ij}+\sqrt{2.6}\,|(I-\Pi)V_j|$. Each neighbor residual is at most $1.68b$ by §2.

**Coarse displacement.** Center the other fifteen rows of $\Pi V$ by their own mean. The Gram of the centered rows has fifth eigenvalue at least $8-(16/15)2.5-.06>5.25$ by comparison to centered $G_0$ on those rows. Indeed deleting the root from the canonical sixteen spatial vectors and centering subtracts exactly $(16/15)V_i^0(V_i^0)^\top$ from $8I$ in the frame operator. The time component of the canonical model is constant, and centering the actual time term only adds a positive semidefinite matrix. Both the original and the replaced tuple obey (2). Therefore
$$
 \sqrt{5.25}\,|\Pi\delta V|
 \le \sqrt{10(.0002)^2+5(.023)^2}
     +.082\sqrt{15}\,(.082/2)+\sqrt{160}\, b |Y|.
$$
Here the right side bounds the centered list of scalar products of $\Pi\delta V$ against the other rows. Its three terms come from differences of G, the change in time times the centered time column, and the transverse error via (4). Together with (9) this gives $|\delta V|\le.04$.

**Linear recovery from the edges.** The frame of $\Pi(V_j-V_i)$ on neighbors has minimum eigenvalue at least 5.34 on the star. At the canonical model the spatial difference vectors have frame $2(3I+\mathbf1\mathbf1^\top)$ up to coordinate signs. The time difference at the model is zero. Forming ten differences from eleven rows costs a squared operator norm of 11, so the error from $\Delta$ costs at most $.66$ and the actual time contribution is positive semidefinite. The identity $|V_i|^2-z_i^2=1$ gives
$$
 \delta V\cdot(V_j-V_i)=(e'_{ij}-e_{ij})+
 \delta z(z_j-z_i)+(|\delta V|^2-(\delta z)^2)/2.
$$
Using $|\delta z|\le\sqrt{2.6/1.4}\,|\delta V|$ we obtain
$$
 \sqrt{5.34}\,|\Pi\delta V|\le \|\delta e\|_2+.43|\delta V|
$$
where $\delta e$ is the vector of ten edge differences. Indeed $\sqrt{10}(.082\cdot1.37+.04/2+.000169)<.43$, including the neighbor residuals. Square and use $(u+v)^2\le2(u^2+v^2)$ and (9) to conclude
$$
 |\delta V|^2\le.41\|\delta e\|_2^2+13 b_*^2. \tag{10}
$$

**Independent diagonal replacement.** For a within-label draw write $F=C-.14g_i g'_i$. The balanced product formula, by retaining the average of the two squared half-sums minus the determinant floor inside the clipping, gives
$$
 F\ge(1+V_i\cdot V'_i)^2-g_i g'_i\ge
 2(a_i+a'_i)-3.6|\delta V|^2.
$$
Indeed substitute $V_i\cdot V'_i=(a_i+a'_i-|\delta V|^2)/2$ and discard $(a_i-a'_i)^2/4$ and $|\delta V|^4/4$. In particular $F\ge9.59$. The expected loss from replacing a self pair by independent draws is at most
$$
 3.6\mathbb E|\delta V|^2+.07\mathbb E(g_i-g'_i)^2\le4.33\mathbb E|\delta V|^2 .
$$

Minimize the actual cloud price over all label masses. It suffices to handle a minimum at most .941 since the right side of (8) is below that threshold. Each active label has potential equal to the minimum and at least $.14(1.4)^2+9.59 p_i$, giving $p_i\le.07$. Put $S_e=\sum_{i\sim j}\mathbb E e_{ij}^2$ and $S_d=\sum_{i\sim j}\mathbb E d_{ij}^2$. In (10) each edge difference has second moment at most twice the original second moment by conditional independence given the neighbor. Also $\mathbb E b_*^2\le S_d+\sum_{j\sim i}\mathbb E d_{ij}^2$. Thus
$$
 \sum p_i^2\mathbb E|\delta V|^2
 \le .41\cdot4(.07)^2 S_e +13(.07+2(.07)^2)S_d .
$$
Apply (3) to the independent transversal at these fixed masses. After multiplying the last display by 4.33, the loss is below $4.5(S_e+S_d)$ whenever these are nonzero. This consumes at most $.00045$ of the $.0008$ coefficient in (3), proving (8). At equality all edge errors vanish almost surely. Then (10) forces point masses within labels and §5 applies. No argument samples two slots with a shared random rotation.
