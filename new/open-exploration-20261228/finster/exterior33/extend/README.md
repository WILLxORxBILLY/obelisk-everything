# 227 · Twenty simultaneous rows are necessary, even on a positive definite carrier

[Finite response 223](../response/README.md) · [Row separation 141](../../contact22/force/README.md) · [Six signs 32](../../descent/observer/README.md) · [Polar method 34](../../boundary/probe/README.md) · [Split moments 35](../../boundary/coupling/README.md) · [Design comparison 225](../active/README.md) · [Interactive plate](Rows.html)

## 1. The row threshold and its physical consequence

Let E be **all twenty** six-sign vectors s of sum zero. Use an isometry of their hyperplane into a real five-dimensional Clifford space and any Hermitian Clifford representation on four complex coordinates. Use trace-four sites
$$
 X_s=I+\lambda\Gamma(s)/\sqrt2,\qquad .999\le\lambda\le1.001.
$$
The common squared radius is $a=3\lambda^2$. This is an adversarial use of the sign dictionary, with a supplied spectrum. We obtain the following insertion bound for **every** admissible trace-four Y, without restriction on its unitary orientation, spectrum, multiplicities or splitting.
$$
 \boxed{\quad \frac1{20}\sum_s C(X_s,Y)>.95+10^{-6}\tau(Y^2).\quad} \tag{1}
$$
Consequently no minimizing support for the normalized kernel k of 223 at value $c\le0$ can contain the entire set. The same holds for K. Indeed compactify $x_s=X_s/\sqrt{1+a}$, let $|y|^2=\tau(y^2)=1,\ t=\tau y\ge0$ and subtract the target. By homogeneity and closure,
$$
 \frac1{20}\sum_s K(x_s,y)\ge (.01 t^2+10^{-6})/(1+a)>2\cdot10^{-7}.
$$
At zero trace use the positive-trace limit in 222. For k the diagonal normalization of the twenty sites is common and positive. Integrating the display against a single population contradicts simultaneous stationarity on the twenty rows. This works even if some of those points would have zero individual mass on an infinite support. Any finite positive amount of the uniform packet can also be removed from a putative nonpositive K law, leaving a strictly negative residual by (1) and the quadratic expansion. Its self price is strictly positive in excess units.

**Sharpness.** Fix $1\le\lambda\le1.001$. The off-diagonal cosines are among $-1,\pm1/3$. The actual common-star hinge is $[(1+a m)^2-(a-1)^2]_+$ at cosine m. Thus with $b=.14(a-1)^2\in[.56,.57)$ the price and excess tables are exactly
$$
 C=4aI+bJ,\qquad C-.94J=4a(I-pJ),\qquad p=(.94-b)/(4a)\in(0,1/20).
$$
Here J is all ones. The complete table is positive definite in excess units. With n specified rows, $1\le n<20$, give **each** specified site mass p, and each other site $(1-np)/(20-n)>p$. One full-support probability matches all n stationarity equations at $c=0$. All remaining potentials on the twenty are positive. This witness even has joint PSD support. All n-site uniform subsets are optimal among at most n sites on this carrier, including all changes of positions within the carrier and weights. So the smaller tests are feasible despite exact simultaneous optimization at every smaller size. A single omitted site is already a strictly negative excess probe for every convex combination of the retained sites.

For $\lambda=1$, nineteen rows require $19/600$ per site and allow $239/600$ at the twentieth. Different omissions use **different** probabilities. None is a minimizing law. The minimum number of rows needed by the [141](../../contact22/force/README.md) common-mean test is exactly twenty for either signed or nonnegative separating coefficients, also when all compatible partner points are required to pass the one-point PSD test. This is a lower bound for that method on actual shapes, not on every possible proof. The uniform distribution has actual $L=1.16$ here. The positive branch in 223 with the additional common-mean test still cannot terminate at a level from 17 through 19. This gives no upper bound on the first successful level.

## 2. An open obstruction including arbitrary splitting

Each of the twenty compact sites may independently move in operator norm by $10^{-48}$ while remaining admissible and compact. The same lower and upper row counts hold on $1\le\lambda\le1.001$. To see this, one changed slot in K costs at most
$$
 177(8192\cdot10^{-48})^{1/4}+1.88\cdot10^{-48}<10^{-8}.
$$
Indeed both factors have operator norm at most 2, the product changes by at most twice the perturbation, and the disk argument of [15](../../support/mixed/README.md) with root separation scale $16^3$ gives the displayed estimate. This preserves strict separation in (1) after compactification. For k use the **positive** coefficients proportional to $\sqrt{h_{x_s}}$ on the new sites.

Rescale the perturbed compact K table by the old $(1+a)^2/(4a)<2$, obtaining $I-pJ+D$ with entries of D bounded by $4\cdot10^{-8}$. The least eigenvalue still exceeds $.36$ since $p\le19/600$ and the operator error is at most $8\cdot10^{-7}$. To restore n rows exactly at zero, start from the sharpness witness and add $u_i$ at each specified site, subtracting their sum equally from the omitted sites. Call the linear adjustment H. Its maximum absolute column sum is 2. On the specified rows the adjustment acts by $I+(DH)_{\rm rows}$ with maximum absolute row sum of the perturbation below $2\cdot10^{-6}$. The initial error is at most $4\cdot10^{-8}$ per row. The inverse series gives $\max |u_i|<5\cdot10^{-8}$. Every new probability stays positive since $p>.03$. For k multiply masses by the positive diagonal square roots and normalize. In particular the row lower bound survives independently perturbed orientations, radii and split spectra. Exact uniform subset optimality was only used as an additional control on the unperturbed carrier.

## 3. A rational proof for all probes

Write $Y=I+\sqrt2\Gamma(w)+Z$, with w in the sum-zero hyperplane and Z the Clifford bivector associated with a two-form z. Use the notation
$$
 S=|z|^2,\quad A=2|w|^2+S-1,\quad g=\sqrt{\det Y},\quad
 r=3\lambda^2-1,\quad H_s=1+\lambda s\cdot w .
$$
Here S denotes the bivector square only. We use $0\le g\le A$. Put $v=\lambda s/\sqrt2$ and
$$
 B_s=|v|^2 S-|\iota_v z|^2+\sigma\langle *(z\wedge z),v\rangle .
$$
Both choices of orientation sign $\sigma$ will be checked. The trace expansion in [34 §2](../../boundary/probe/README.md) holds verbatim since it uses only $|v|^2=1+r$. In particular $\tau((X_sY)^2)=2H_s^2-rA+2B_s$. The product pairing there also only uses the balanced spectrum of the first slot. Hence five lower bounds on each actual cost, in the coordinates $(H_s^2,A,g,B_s)$, are
$$
 \frac1{300}
 \begin{pmatrix}
 0&0&42r&0\\42&0&0&0\\300&-258r&0&300\\
 192&-96r&-54r&192\\128&0&-86r&0
 \end{pmatrix}.
$$
These inequalities include singular and defective products. In particular the last row uses $4M^2-3Q\le rg$ and $H_s^2\le M^2$.

At a leaf of [cover.json](cover.json), form a convex mixture of these rows per sign, dividing the stored weights by $10^8$. Divide by twenty and add. Denote the resulting coefficients by $\alpha_s,b',c',f_s$ with $b',c'$ already summed over signs, all evaluated at $\lambda=1$. Only the middle two coefficients scale, by $r/2$. Put $\theta=\min(b',b'+c',T/10^8)$ using the leaf integer T. We may replace the two middle terms by $(r/2)\theta A$ for every probe. With $d=10^{-6}$ it remains to check the two forms
$$
 \sum_s\alpha_s(t+\lambda s\cdot w)^2+
 (r/2)\theta(2|w|^2-t^2)-.95t^2-d(t^2+2|w|^2),\qquad
 \sum_s f_s B_s+((r/2)\theta-d)S .
$$
Here t is a homogenizing variable, set to one on trace-four probes. The first form is strictly positive on the nonzero closed leaf cone. The second is positive definite on two-forms.

To reproduce the calculation, sort w in decreasing order. Permutations preserve the full sign set and both orientation signs are included. The rays are $(1,0)$ and $(0,6\,1_{\{i\le j\}}-j)$ for $1\le j\le5$ where the second slot is a vector indexed by i from one to six. Consecutive gaps divided by six are the nonnegative coordinates. A node $(i,j,k,L,R)$ inserts the primitive integer ray proportional to $2^kR_i+R_j$ in zero-based indexing. Its children replace i and j respectively. Subtracting the largest possible multiple from a nonnegative combination proves coverage with all faces. At a leaf $(T,W)$ the rows of W are in lexicographic order, plus first.

Use the basis $u_i=e_i-e_6$ of the sum-zero space. Its Gram matrix has entries $1+\delta_{ij}$. The ten ordered pairs $i<j$ have the induced exterior Gram. Contraction with s uses components $s_i-s_6$. In the alternating term the coefficient on two pairs is the determinant of their four basis columns followed by s in this basis, times $\sigma\lambda\sqrt3$, since the basis volume is $\sqrt6$. Enclose the signed radical by $\pm1732051/10^6$. The two-form matrix is affine in that parameter.

All forms are quadratic in $\lambda$. Test the three Bernstein coefficients on the stated interval. Equivalently polarize the quadratic in two copies of $\lambda$ at the two endpoints and the mixed pair. Nonnegativity follows by expanding in the convex interpolation parameter. For the first form test all 21 ray polarizations, which suffice by expansion. For the second test both signs and each leading principal minor. [check.py](check.py) does this with integers. [replay.py](replay.py) uses six-coordinate alternating determinants, endpoint and midpoint evaluation and characteristic polynomials of the negative matrices. A symmetric matrix is positive definite if the coefficients of this latter polynomial are all positive since its roots are real and none is nonnegative.

The exact counts are 127 leaves at depth at most 17, 8,001 strictly positive scalar tests and 7,620 positive leading minors. The smallest first-reader scaled polar is $8146605689943/282031250000000000$ after division by $(1+\|R_i\|_1)(1+\|R_j\|_1)$ on primitive stored rays. [discover.py](discover.py) records the optional 253-node floating discovery run using CVXPY and Clarabel at the **central** radius only. At each node it optimizes 100 mixing coefficients, a common slope and a slack subject to two ten-dimensional PSD tests and scalar constraints. Tentative larger target runs at .96 and .9762 did not furnish certificates. They give no upper bounds. Replaying the rational certificate needs no optimizer. A negative control replaces a full leaf by determinant floors.

## 4. Two consequences for unrestricted candidates

* The positive branch of 223 may require the **joint** row test of 141 on every subset. For one common c in $[-1/(N-1),0]$ a compatible P must satisfy $k(X,P)=c\mathbf1$ on all rows and have $k-cJ$ PSD on its joint support with X. The lower endpoint follows from the empirical expectation in 223. Carathéodory in N dimensions keeps at most $N+1$ extra sites for these N linear means, preserving compatibility by restriction. One can impose that every at-most-N selection on this union has price at least e, with weights optimized. Necessity follows because the sites are all in the original S. The finite stopping proof is unchanged. This extra condition rejects the twenty-site table. A compressed law need not satisfy stationarity on the new rows.
* In [225](../active/README.md) the two kinds of nearly interleaved probes may be used **together**. Indeed for the probe self law split into mass $1-u^2$ in $t^2\ge.98$ and remaining mass $u^2$ in $d\le1/500$, using the spectral notation there. If self price is at most 1.03 then [35 §4](../../boundary/coupling/README.md) gives $E a<9$. By Cauchy on the second portion, $1-Ej\le(1-u^2)/50+\sqrt{72}\,u/500\le.0236$. Thus $L>.38+2(.9764)/3>1.03$, a contradiction. Consequently the full strict mixture bound of 225 applies on the union and so does the active-row mass test. This extension uses one common second moment across both strata.

Neither result forces a generic minimizing support to contain the twenty sites or have the design moments. The unrestricted sign remains undecided.
