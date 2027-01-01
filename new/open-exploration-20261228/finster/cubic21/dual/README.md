# 130 · All conditional cubics can pass. A mixed quartic and a sharp contact graph separate the same seven cuts

[Units and the six levels, 62](../../bridge/wall/README.md) · [Actual pairs, 62a](../../bridge/wall/Trees.md) · [Previous cubic correction, 122](../../closure20/lower/README.md) · [Inverse partners, 114](../../partners/cavity/README.md)

**Theorem.** At $7/172$ seven genuine matrix-pair cuts defeat the entire lower-bound family of 122 even after replacing its conditional quadratics by **all conditional cubics**. In fact we can allow arbitrary continuous trace functions on the mixed and type-1 blocks of those corrections. On type 0, degree **four** is necessary and sufficient to detect this witness using the common sphere-law tests below. The quartic bound has a sharp universal constant. A separate contact test excludes the same table even as distinct-slot marginals of 17 exchangeable sphere sites. Its angular tolerance is sharp.

The witness is a false joint law with genuine pairs. It does **not** supply a cheaper independent population. Neither degree claim concerns all possible geometric readings or proves that all degree-four tests suffice globally.

## 1. Actual pairs

Use 122's trace-two conventions. Label masses are $2/3,1/3$, squared centered radii $a=2.52,d=4.65$, splitting marks $.75999999,.08$. Write $z=\operatorname{tr}((X-I/2)(Y-I/2))$. All decimal inputs are rational. In [dual.json](dual.json) use twice the mixed row, once in each order. The resulting label table is the product of the masses. Symmetrize within each diagonal block. Common Haar conjugation may be applied to equate orbit marginals.

The first five and last product rows have the same product polynomials as 122 with new weights. The signed square-mark column R again uses a common convex combination of bracketing realizations within each row, with the required aggregate lying strictly between the weighted ends on each label pair. The readers check the original real rotations.

**New sixth cut.** For this row only, the last entry is the trace l of the first two-dimensional product. Split X into cells with spectra the roots of $x^2-x-m$ and $x^2-x-n$, where $m=(d-1+2\cdot.08)/4$, $n=(d-1-2\cdot.08)/4$. Rotate each cell independently to obtain Y, prescribing product traces $.9$ and $1.642983-.9$. For cell parameter m the trace is $-2m+(1+4m)\cos^2\theta$, with determinant $m^2$. Both traces lie strictly within their conjugate-root regions. Thus the moduli are $m,m,n,n$, the normalized R is one and the **signed** polynomial is
$$
 (x^2-lx+m^2)(x^2-(1.642983-l)x+n^2).
$$
Every column uses this same realization. In particular the old real-pole substitution cannot be used for this cut.

The weighted eight columns admit the dual decomposition of 62 §3 with positive definite blocks 15, 20, 84, 265, 300 and the prescribed rank-one level zero. The actual weighted excess over $(1+9\kappa)/5$ in these units is affine with positive slope and root strictly between $.047819534643$ and $.047819534644$. At $7/172$ the deficit exceeds $77/10000$ in trace-two units or $77/160000$ physically. Thus at least one pair must violate any claimed minorant by this much if its other corrections have nonnegative weighted average.

The witness still passes every continuous PSD kernel invariant on the two labeled trace spheres under simultaneous $O(15)$ rotations. The [first 16 harmonic blocks](angles.csv) are PSD by direct Gegenbauer recurrence. For higher degrees, the absolute bound $2/1000$ at normalized arguments of magnitude at most $.61$ from 122 §2 applies to every non-diagonal angle. Both same-label laws have mass above $.004$ at 1, giving strict diagonal dominance. As in 122, positivity follows by the zonal expansion and matrix contraction.

## 2. A common iid surrogate through cubic order

Use $c_i=E z_{ii}$, conditional on the displayed label pair. The mixed trace is identically $k=-.8363451$. Choose two mean vectors with squared lengths $c_0,c_1$ and dot product k. Their Gram is strictly positive. In the perpendicular space use disjoint orthogonal dimensions four and nine for centered unit vectors $V_0,V_1$. Draw a point as its mean plus $\sqrt{a_i-c_i}\,V_i$ with $a_0=a,a_1=d$. The dimensions sum to fifteen. This is a relaxed law on spheres, with no Hermitian orbit claim.

Take $V_1$ uniform on the eighteen signed orthogonal axes. The trace values $c_1=2.6464915$, $2c_1-d$, d have masses $8/9,1/18,1/18$. This matches that block exactly, as well as every mixed trace.

For type 0 let $v,h$ be the second and third moments of $(z_{00}-c_0)/(a-c_0)$ from the cuts. The checks give $1/4<v<.26$, $0<h<3/64$. With probability $r=\sqrt{16h/3}$ draw a uniform vertex of a regular unit simplex in dimension four. Otherwise choose a fair signed orthogonal axis with probabilities p and $(1-p)/3$ three times. Both pieces are centered. The simplex second moment matrix is $I/4$ and its iid third dot moment is $3/16$ by its five equal diagonal and twenty off-diagonal pairs. The signed-axis third tensor vanishes. Thus the resulting iid third moment is h, and the second moment is v upon choosing
$$
 p^2+(1-p)^2/3=1/4+(v-1/4)/(1-r)^2.
$$
The right side lies strictly between $1/4$ and one. This proves the claimed match.

Consequently **any** correction of degree at most three in $z_{00}$, with arbitrary functions on the other blocks, valid in expectation for iid laws of those masses on the two spheres, has nonnegative contraction. The same holds if coefficients were selected from these matched data. This includes all the cubic tangents of 122, even in combination with the six positive levels and all the orthogonally invariant positive kernels. This conclusion uses a common law for the trace tests only. It does not require the same surrogate to match the additional matrix columns.

## 3. A sharp mixed quartic

Take any two conditional distributions of vectors U,V in real dimension 15 with constant squared lengths $a,d>0$. Use independent draws in every pair. Choose any $c<d$ and real k. Write
$$
 F=E[(z_{00}/a)^4-\lambda(z_{00}/a)^2],\quad
 G=E[(z_{11}-c)^2]/(d-c)^2,\quad
 W=E[(z_{01}-k)^2]/[a(d-c)],
 \qquad\lambda=23/50.
$$
Then
$$
 \boxed{F+\tfrac35 G+64W\ \ge\ 11/240.}
$$
For §1 choose $c=c_1$, k as above. Then $W=0,G=1/9$ and the violation exceeds $.0099$. Multiplication by the inverse label-pair probabilities converts the conditional inequality to an ordinary linear pair test when those probabilities are fixed.

**Proof.** Put $A=E UU^T/a$ and $C=\operatorname{Cov}(V)/(d-c)$. By expanding independent products,
$$
 W\ge\operatorname{tr}(AC),\qquad
 G\ge\operatorname{tr}(C^2)+(1-\operatorname{tr}C)^2.
$$
For the first inequality condition on U. The second discards a nonnegative mean–covariance term. In an eigenbasis of A let $b_j$ be its eigenvalues and $x_j$ the diagonal of C. Set $y=3/5$, $\theta=1/320$, r the number of $b_j\ge\theta$, $s=\min(r,10)$, $t=1/(16-s)$. Then $1\le s\le10$ and $2yt\le64\theta$. Use $(1-\sum x_j)^2\ge2t(1-\sum x_j)-t^2$ and
$$
 yx_j^2+(64b_j-2yt)x_j\ge -yt^2(1-b_j/\theta)_+
$$
by completing the square on $x_j\ge0$. Thus $yG+64W\ge yt$, and when $r<10$ we can retain the additional $yt^2 e/\theta$ with $e=\sum_{b_j<\theta}b_j$.

For $r\ge10$, $F\ge-\lambda^2/4$ suffices. Otherwise project $U/\sqrt a$ onto the first r eigenvectors, calling the result u. Its fourth moment tensor is the orthogonal projection of the original one. Its squared norm thus lower bounds the original iid fourth dot moment. In dimension r the harmonic quartic gives
$$
 E(u\cdot u')^4\ge D\|E\|u\|^2 uu^T\|_F^2-B(E\|u\|^4)^2,
 \qquad D=6/(r+4),\quad B=3/[(r+4)(r+2)] .
$$
Indeed the kernel $(u\cdot v)^4-D\|u\|^2\|v\|^2(u\cdot v)^2+B\|u\|^4\|v\|^4$ is the inner product of trace-free projections of the fourth powers. Its Laplacian vanishes in u and it differs from the raw kernel by a multiple of $\|u\|^2$, the adjoint trace image. This also covers dimension one.

Replacing $E uu^T$ by $E\|u\|^2 uu^T$ removes a PSD matrix of trace at most e, costing at most $2e$ in squared norm. The projected-out eigenvalues cost at most $\theta e$ in $\operatorname{tr} A^2$. As $D>\lambda$ and $\operatorname{tr} A^2\ge(1-2e)/r$, the combined charge is at least
$$
 (D-\lambda)/r-B+yt+
 [yt^2/\theta-D(2+\theta)-2(D-\lambda)/r]e.
$$
Both endpoints of $0\le e\le (15-r)\theta$ pass for each r. The [ten exact branches](rank.csv) reach the bound only at $r=6,e=0$.

The constant is sharp. Take orthogonal spaces of dimensions six and nine with uniform spheres therein, $k=0,c=-d/9$. The normalized moments in the first space are $1/6$ and $3/48$, while $G=1/10$. In fact equality requires isotropic second and spherical fourth moments on the first space, by trace Cauchy and equality in the harmonic inequality. Equality in the square completion forces C equal to $I/10$ on the second space and zero elsewhere. The discarded term forces $EV$ into the first space. Since $W=0$, U has constant projection onto this mean, impossible for a nonzero mean by the two spherical moments. Thus $EV=0,k=0,c=-d/9$. These moment conditions suffice.

## 4. A contact test that applies to every reweighting

Use the two-label sphere experiment above without prescribing the masses. In the three blocks call a pair good if z lies within tolerance $\tau$ of one of
$$
 00:\quad X=-.7416514,\quad B=1.5188991,\qquad
 11:\quad C=2.6464915,\qquad 01:\quad Y=-.8363451 .
$$
The squared radii are $A=2.52,D=4.65$. Reuse of the letters in this section is local. For arbitrary traceless directions normalize the length first, then apply this test. Labels may be determined by spectral regions or any other fixed measurable partition.

For all $0\le\tau<\tau_*$ the good graph has clique number at most 15, with
$$
 .000443179<\tau_*<.000443180.
$$
At the threshold a 16-clique exists on the spheres. In particular independent draws of **any** common law below that threshold put at least $1/15$ mass on bad pairs. This constant is attained on fifteen type-1 vectors with equal positive mutual trace C, which exist by the positive Gram matrix. On finite support, merging the weights of any two nonadjacent vertices into one of them can only improve the good probability for at least one choice, since it is affine in this transfer. On a clique use the sum of squared weights. For arbitrary laws apply the result to empirical measures and take expectations as their size grows.

In §1 the bad mass is exactly $5881458558119/405000000000000$. Among 17 exchangeable sites this gives expected bad count below two. But every such list has at least two, since deleting one vertex of a unique bad pair would give a 16-clique. Thus **no 17-slot extension** exists. No assertion of attainment at 16 is made.

**Exact-angle proof.** In the Gram matrix of a proposed 16-clique scale all entries by $10^7$ and reduce modulo 13. The constants $A,X,B,D,C,Y$ reduce to $7,12,12,1,9,8$. If u sites have type 0, both diagonal blocks are scalar plus constant matrices and the cross block is constant. The scalar parts are 8 and 5. After factoring these, the remaining two-by-two determinant is proportional to
$$
 (8+12u)(5+9(16-u))-8^2 u(16-u)
 \equiv -5u^2+3u-4 \pmod {13}.
$$
This follows by a rank-two determinant update even if a block is empty. Its discriminant 7 is nonsquare, so the integer determinant is nonzero, contradicting real rank at most fifteen.

**Sharp width.** Write $L=.000443179$, $H=.000443180$. For tolerances through H, being a B pair on type 0, with equality included reflexively, is an equivalence relation. Two consecutive B pairs and a closing X pair contradict Cauchy applied to their middle vector and the sum of the endpoints since $2(B-H)^2>A(A+X+H)$. At most four classes are possible by squaring the sum of five representatives, as $A+4(X+H)<0$.

For a sorted tuple of group sizes m let $n=16-\sum m_i$ be the type-1 size and $G_m$ the exact central matrix from these labels. There are 359 multiplicity choices. Perturbations have zero diagonal and spectral norm at most $15H$. Hence $G_m-15H I$ positive definite or $G_m+15H I$ having a negative direction rules out the clique. The two tests can be performed by the sign of
$$
 1-\left(-X+Y^2 n/(D-C+Cn+t)\right)
   \sum_i m_i/(A-B+(B-X)m_i+t)
$$
at $t=\mp15H$, respectively. Indeed complete the square on type 1 in $G_m+t I$ and use a negative rank-one update on the remaining positive block diagonal matrix. The only cases left are $(1,1,1,13),(1,1,10),(1,1,4)$, with type-1 count implicit. All three central matrices are positive definite.

For any of these G the exact first loss of positivity in a zero-diagonal entrywise box of width t occurs when
$$
 \max_{s\in\{\pm1\}^{16}} t\,s^T(G+tI)^{-1}s=1.
$$
For each test vector v, its least perturbed quadratic equals the minimum over s of $v^T(G+tI-tss^T)v$, by choosing the opposite sign of each off-diagonal product. Use the rank-one update criterion. At the first loss the minimizing matrix is PSD of rank fifteen and hence realized. Each score is strictly increasing by diagonalizing G. Permutations within each class allow enumeration by the sums of signs. At L every score is below one. At H only the two constant signs on the case $(1,1,10)$ exceed one. Thus $\tau_*$ is the unique root in that interval for the all-positive sign on that case. These are finite rational tests. The second reader uses quotient matrices on group sums and exact determinants independently of the first reader's rank-one calculations.

## 5. Use in the inverse problem

For nonnegative finite q write $J(q)$ for its bad quadratic minus $(\int dq)^2/15$. For the compressed or uncompressed inverse law of 114, one can require $J(q+l\delta_i)\ge0$ for all $l\ge0$. In particular
$$
 \Pr_{Z\sim q}(i,Z\text{ bad})\ge
 1/15-\sqrt{(14/15)J(q)}
$$
for probability q by minimizing the quadratic. More generally J is nonnegative after restriction and arbitrary nonnegative tilting, including by a determinant weight. The mixed quartic also applies to every such law after renormalizing its nonempty label groups. The data must come from independent resampling of that law. These inequalities alone give no lower bound on the actual full price and are not required of selected partners drawn by an auxiliary coupling.

[Witness](dual.json) · [First reader](check.py) · [First output](check.log) · [Independent reader](replay.py) · [Independent output](replay.log). From this directory run both readers with Python 3 and SymPy, assertions enabled. The first rewrites the two CSV tables deterministically. Both adapt the earlier readers in 122. The new mixed-root cut is evaluated by rational coefficients and separately by direct symbolic rotations. Numerical conic optimization was used to discover the proposal. Only the exact file, proofs and checks enter the result.
