# 34 · The demicube repels every split probe

[Original D problem](../../joint/dplus/README.md) · [Word insertion](../../joint/split/README.md) · [Balanced probes](../../support/codes/README.md) · [Small-cap theorem](../../descent/interleaved/README.md) · [Cone verifier](check.py) · [Independent Pauli reader](replay.py) · [Lean controls](Probe.lean)

## 1. Results

At the supplied crossing $\kappa=7/172$ write $C$ for the cost in trace-four coordinates, $L(\mu)=\iint C\,d\mu\,d\mu=64(S+\kappa T)/(1+4\kappa)$ for normalized shapes, $c_*=47/50$. Let P be **either** the uniform demicube D **or** the uniform words W, in arbitrary unitary orientation, and $\Phi_P(Y)=\int C(X,Y)dP(X)$. Use $\tau=\operatorname{tr}/4$ and $\|Y\|^2=\tau(Y^2)$ for Hermitian matrices.

**Unrestricted insertion theorem.** For every trace-four Hermitian Y with at most two eigenvalues of each strict sign, including rank defects,
$$
 \boxed{\Phi_P(Y)\ \ge\ c_*+\tfrac1{200}\min_{X\in\operatorname{supp}P}\|Y-X\|^2 .}\tag{1}
$$
The only contacts at $c_*$ are the points of P. This resolves the split insertion question for D and gives a quantitative bound for W by the same method. The constant is sufficient. No optimality is claimed for it.

**Stronger cross bounds.** With positive magnitudes $\alpha_1\ge\alpha_2$ and negative magnitudes $\gamma_1\ge\gamma_2$, padded with zeros as needed, set $d=(\alpha_2-\gamma_1)_+/(\alpha_2+\gamma_1)$ with $0/0=0$. We prove
$$
 d\le1/5600\quad\Longrightarrow\quad
 \boxed{\Phi_D(Y)>24/25,\qquad\Phi_W(Y)>51/50.}\tag{2}
$$
This includes **all** interleaving $\alpha_2\le\gamma_1$.

**Mixed theorem.** Take any convex combination of the following three population types, with independent draws from the resulting measure.

* Any law supported on $d\le1/5600$.
* Any mixture of rotated D configurations, each with mass at least $47/(48\cdot16)$ per point in its own conditional law.
* Any mixture of rotated W configurations, each with mass at least $47/(51\cdot10)$ per point in its own conditional law.

Then $L\ge c_*$. Equality forces D or W as a law up to unitary conjugation. The decomposition used to state the sufficient condition need not be sampled or retained by a device. It is enough for it to exist. For physical measures of mean trace one impose the condition on the normalized positive part weighted by squared trace. The same bound follows by homogeneity and nonnegativity as in [Report 15](../../support/mixed/README.md), with trace one required at equality. This still leaves the global crossing open.

## 2. Spectral inequalities and the common bivector

Put $r=3/2$ for D and $r=1$ for W. Choose anticommuting Hermitian Clifford generators $\Gamma_i$ in five real directions. In the notation $\Gamma(w)=\sum_i w_i\Gamma_i$ the points of P are
$$
 X_e=I+\Gamma(e)/\sqrt2,\qquad
 e\in\mathcal E_D=\{\pm1\}^5_{\rm even}\quad\text{or}\quad e\in\mathcal E_W=\{\pm 2e_i\}_{i=1}^5 .
$$
The first set has an even number of minuses. Thus $|e|^2/2=1+r$. Write
$$
 Y=I+\sqrt2\,\Gamma(w)+Z,\quad
 Z=i\sum_{i<j}z_{ij}\Gamma_i\Gamma_j,\quad
 s=\sum z_{ij}^2,\quad A=\tau(Y^2)-2=\tau((Y-I)^2)-1=2|w|^2+s-1,\quad g=\sqrt{\det Y}.
$$
This expansion is complete by the trace-orthogonal basis of [Report 07](../../structure/planes/README.md).

For one product let R be the mean square of its four root moduli and M their mean. Put $H_e=\tau(X_eY)$, $L_e=\tau((X_eY)^2)$. The actual pair cost is $.86R-.72M^2$. The scalar tests are
$$
 R\ge M^2\ge\max(rg,H_e^2),\quad R\ge L_e,\qquad
 4M^2-3R\le rg,\qquad 2M^2-R\le rA .
$$
The first two are Cauchy, AM–GM and triangle bounds. The third is the [four-root inequality](../../support/rank/README.md). For the last, write the sign groups of Y as $1+R_0\pm p,1-R_0\pm q$ with $R_0\ge1$, $0\le p\le R_0+1,\ 0\le q\le R_0-1$. The [indefinite product lemma](../../geometry/README.md#products-in-indefinite-signature) pairs the moduli with both pair products in $[r\alpha_2\gamma_2,r\alpha_1\gamma_1]$, and the product of the two pair products equals the product of these endpoints. Their mean is therefore at most
$$
 r(\alpha_1\gamma_1+\alpha_2\gamma_2)/2
 =r(A-(p-q)^2/2).
$$
This follows by multiplying the two nonnegative differences from the upper endpoint, handling a zero upper endpoint directly. The mean of the products minus one eighth of the squared difference of the two pair sums is $2M^2-R$. The same bound on the geometric mean gives $0\le g\le A$.

Now $H_e=1+e\cdot w$ and $L_e=2H_e^2-rA+2B_e(z)$, where $B_e$ is a quadratic form on the **same ten coordinates z** for every e. To write it explicitly let K be the skew matrix with upper entries $z_{ij}$. For edge indices $a=(i,j)$ and $b=(k,l)$ define $D_e(a,b)=0$ if they meet, otherwise
$$
 D_e(a,b)=\operatorname{sgn}(i,j,k,l,h)\,e_h
$$
with h the remaining coordinate and sign relative to increasing order. Then
$$
 B_e(z)=\frac{|e|^2s-|K e|^2}2+\frac{\sigma}{\sqrt2}z^t D_e z,\qquad
 \sigma I=-\Gamma_1\cdots\Gamma_5.
$$
Indeed $Z^2$ has scalar part s and only a vector part besides, from disjoint edge products. Its vector contraction with $\Gamma(e)$ is $\sigma z^tD_e z$. For $v=e/\sqrt2$, the commuting component of Z along the direction v has squared norm $s-|Kv|^2/|v|^2$ by rotating v to the first coordinate. Expanding $\tau((X_eY)^2)$ gives $2H_e^2-rA$ from the scalar, vector and scalar-square terms including $-rs$. The remaining terms are twice the commuting norm times $|v|^2$ and twice the vector contraction with $\Gamma(v)$. This also follows by direct Pauli multiplication in the independent check. We certify both signs of $\sigma$.

The five lower bounds for C are represented by the rows of the following matrix, acting on $(H_e^2,A,g,B_e)$:
$$
 \frac1{300}
 \begin{pmatrix}
 0&0&42r&0\\42&0&0&0\\300&-258r&0&300\\
 192&-96r&-54r&192\\128&0&-86r&0
 \end{pmatrix}. \tag{3}
$$
The third row follows by $C=R/2-.36(2M^2-R)$ and $R\ge L_e$. Use $4M^2-3R\le rg$ to eliminate $M^2$ for row four and R for row five. Thus the known scalar estimates suffice when used on a common coordinate system. Replacing the sixteen $B_e$ by independent nonnegative scalars would lose the matrix constraint.

## 3. The certificate inequality

Choose convex weights on the five rows separately for each e. Average over the uniform frame. This gives a lower bound
$$
 \sum_e a_e H_e^2 + b A+c g+\sum_e f_e B_e(z),
$$
where the frame normalization is already included. Put $u=\min(b,b+c)$ and choose $\theta\le u$. Whenever $s\ge v$ and $A-g\ge2v$ for $v\ge0$,
$$
 bA+cg\ge \theta A+2(u-\theta)v.
$$
In fact the difference is $(b-u)(A-g)+(b+c-u)g+(u-\theta)(A-2v)$. Subtract any $\eta(s-v)$ with $\eta\ge0$ for a further lower bound.

Use $v=0,\eta=0$ for (1). For (2) first suppose $((p+q)/2)^2\ge399/400$. Use $v=399/400$. Indeed $A=R_0^2-1+(p^2+q^2)/2$ and
$$
 g\le(R_0+1)(R_0-1)-pq,\qquad
 A-g\ge2((p+q)/2)^2,\qquad s\ge(p^2+q^2)/2 .
$$
The first follows by squaring, with difference $((R_0+1)q-(R_0-1)p)^2$. The last follows from $s=\|Y-(I+\sqrt2\Gamma(w))\|^2$. For any matrix with two repeated eigenvalue pairs the squared distance to Y is at least the cost of replacing the top two and the bottom two eigenvalues by their respective means. To see this, the trace against a rank-two projection is at most the sum of the two largest eigenvalues by the diagonal weights in an eigenbasis. Thus aligned eigenvalues minimize the distance, and then the means minimize the sum of squares. This gives the claimed residual even at zero or repeated eigenvalues.

Otherwise $p,q<2$ and $2-p-q>1/400$. As in [Report 30](../../descent/interleaved/README.md), $R_0<6$ gives $\alpha_2+\gamma_1<14$ and thus $d>1/5600$. When $R_0\ge6$ we have $g^2>(49-4)(25-4)>144$ and the first row of (3) alone gives (2). This finishes the spectral reduction.

Permuting coordinates and flipping even signs for D, arbitrary signs for W, we may assume $w_1\ge\cdots\ge w_4\ge |w_5|$, with $w_5\ge0$ for W. This reindexes the generators and transforms the edges, possibly reversing $\sigma$. Let $e_*$ be the first e, all plus for D and $2e_1$ for W. It maximizes $e\cdot w$ on its frame. In D a negative final coordinate cannot outweigh a second sign change. Thus distance squared to the closest point equals $s+|2w-e_*|^2/2$.

For (1) put $\lambda=1/200,\ h=47/50$. For (2) put $\lambda=0$ and $h=24/25$ on D, $51/50$ on W. The remaining tests are positivity of the following real quadratic forms on their respective domains. The homogenization variable t is set to one at evaluation.
$$
 \begin{aligned}
 K(z)&=\sum_e f_e B_e(z)+(\theta-\eta-\lambda)|z|^2 ,\\
 F(t,w)&=\sum_e a_e(t+e\cdot w)^2+\theta(2|w|^2-t^2)
 +[v(2(u-\theta)+\eta)-h]t^2-\tfrac\lambda2|2w-te_*|^2 .
 \end{aligned}\tag{4}
$$
Their sum at $t=1$ bounds $\Phi_P(Y)-h-\lambda\min_X\|Y-X\|^2$ from below. Crucially, on a whole cone in $(t,w)$ the weights are fixed. We need only one ten-dimensional positive matrix for all possible splittings, without a net on unitary orientations.

## 4. Complete cone proof

The closed ordered chambers have rays $r_0=(1,0)$ and $r_j=(0,1^j,0^{5-j})$ for $1\le j\le5$, changing the last entry of $r_5$ to $-1$ in the negative D chamber. Differences of ordered absolute coordinates express any point with $t\ge0$ as a nonnegative combination. In the positive chamber replace $r_0$ for root zero, or $r_j$ for root one, by the contact ray. Here $j=5$ and the contact is $2r_0+r_5$ for D, $j=1$ and it is $r_0+r_1$ for W. The unsplit negative chamber is root two for D.

The ledger tree at each root is a nested JSON list. An internal node $[i,j,k,L,R]$ inserts a ray proportional to $2^k r_i+r_j$ in the current list, normalized to relatively prime integer entries. L replaces i by this ray, R replaces j. For any nonnegative coefficients of $r_i,r_j$, subtract the largest possible multiple of the inserted ray. At least one coefficient becomes zero, proving exact coverage including the separating face. This argument also verifies the initial contact splits.

A leaf $[T,U]$ supplies a row of five nonnegative integers in U per probe, summing to $10^8$. D orders the signs lexicographically plus first. W takes successive coordinates, plus before minus. Apply each normalized row to (3) and average as in §3. Write $D_0=300\cdot10^8|\mathcal E|$. For unrestricted tests T is either null, meaning $\theta=u$, or an integer with $\theta=\min(u,T/D_0)$. In the small-cap tests T is a pair of integers, first interpreted the same way and second equal to $D_0\eta$. These are rational witnesses. Numerical semidefinite programming proposed them by maximizing a common lower margin on the ray pairs and the smallest eigenvalue of K, subdividing a failing cone and rounding each feasible row. No solver verdict enters the proof.

On a leaf with rays $R_i$ we certify:

1. All 21 polar values $F[R_i,R_j]$ for $i\le j$ are strictly positive, except for contact diagonals in (1) which vanish exactly. Thus on the nonnegative span $F\ge0$, strictly so in (2) at nonzero arguments, by expanding the quadratic form. In (1) equality is possible only on a contact ray.
2. In K replace $\sigma/\sqrt2$ by each endpoint $\pm70711/100000$ and subtract the positive identity multiple in the ledger. Both matrices are positive definite. This covers both signs and the intervening segment by affine interpolation since $2\cdot70711^2>100000^2$.

| Test | Cones | Polar tests | Contact zeros | Positive leading minors | Matrix reserve at least |
|---|---:|---:|---:|---:|---:|
| [D](cones.json) · [ledger](ledger.csv) | 132 | 2,772 | 59 | 2,640 | $1/10000$ |
| [W](word.json) · [ledger](word.csv) | 43 | 903 | 37 | 860 | $1/1000$ |
| [D, small caps](dmix.json) · [ledger](dmix.csv) | 113 | 2,373 | 0 | 2,260 | $1/10000$ |
| [W, small caps](wmix.json) · [ledger](wmix.csv) | 76 | 1,596 | 0 | 1,520 | $1/1000$ |

[check.py](check.py) uses integer polarizations, directed rational bounds on the Pfaffian coefficient, and fraction-free elimination with positive leading minors. Each CSV records the minimum strictly positive polar divided by the product of the two ray sup norms, the matrix reserve, and the number of zero entries on that leaf. The smallest strictly positive normalized polar over the four tests is $72104267/270000000000$.

[replay.py](replay.py) uses a different basis computation. It builds realified Pauli matrices with integer entries, evaluates all trace coefficients for each probe and recovers B directly from $L_e$, checking the scalar and vector coefficients and all mixed zeros. It computes polars as half the residual at the sum of rays minus half the two diagonal values. It checks the characteristic polynomial of each negative residual matrix for strictly positive coefficients. This suffices since a real symmetric matrix has real eigenvalues and $\det(tI+K)$ with positive coefficients has no nonnegative root. It reconstructs the leaf addresses and checks disjoint prefix coverage of unit total binary weight per root. Both readers agree. This proves (1) and (2). Substituting the frame points gives diagonal and off-diagonal prices $10+.315,.315$ for D, $8+.14,.14$ for W, verifying the claimed contacts.

## 5. Mixed supports at the lower crossing

First, at arbitrary relative orientation,
$$
 C(D,W):=\iint C(X,Y)dD(X)dW(Y)\ge c_*+3/800.
$$
Assign each of the sixteen D points to its nearest W point. A cluster of k points contributes a sum of squared distances to the assigned point at least its sum about the centroid, equal to $1/k$ times the sum over unordered pairs. Distinct D points have squared distance at least four. Thus each nonempty cluster contributes at least $2(k-1)$, and at most ten are nonempty. The average over sixteen is at least $3/4$. Apply (1) to W and average. No common star was required.

Write $\gamma_D=47/48,\ \gamma_W=47/51$. Each reweighted frame in §1 contains its uniform law with coefficient $\gamma_P$, leaving an arbitrary residual on the frame. By (2) and nonnegativity the cross price against any small-cap law exceeds $c_*$ since $\gamma_D\cdot24/25=\gamma_W\cdot51/50=c_*$. For one reweighted frame of each kind, apply the last display to the two uniform parts and (1) to each uniform part against the opposite residual. Drop the residual-residual term. This gives strict cross excess at least
$$
 \gamma_D\gamma_W(3/800)-(1-\gamma_D)(1-\gamma_W)c_*>0 .
$$
These bounds survive arbitrary mixtures of orientations by averaging. The D population as a whole has one balanced radius, and the W population as a whole has another. Each self price is at least $c_*$ by the [common-radius theorem](../../support/triples/README.md) with the corresponding equality rigidity. The small-cap self price exceeds $471/500$ by [Report 30](../../descent/interleaved/README.md). Expanding the three-population quadratic gives the mixed theorem. For example a small-cap fraction m contributes a premium exceeding $m^2/500$ when positive, regardless of the other two fractions.

## 6. Removing D and varying the trace

For a normalized law $\mu=(1-p)P+pQ$ with P any mixture of complete uniform D or W frames with distribution $\rho$ on frames, (1) gives
$$
 L(\mu)-c_*\ \ge\ p^2(L(Q)-c_*)+
 \frac{p(1-p)}{100}\iint\operatorname{dist}(Y,F)^2\,dQ(Y)d\rho(F).
$$
Here $L(P)\ge c_*$ follows from the same insertion test. Thus **D can now be removed on arbitrary split supports** in [Report 31](../../descent/flags/README.md). No stationary support of price below $c_*$ contains a complete frame of either kind, since averaging its constant potentials over the frame contradicts (1). If its price equals $c_*$ and it contains that frame, (1) forces support on the frame itself, and the diagonal/off-diagonal prices force uniformity.

For physical insertion with positive trace t and normalized shape Y, allowing common trace restoration as in [Report 16](../../support/codes/README.md), half the derivative is
$$
 t^2\Phi_P(Y)+(1-2t)c_*\ \ge\ c_*(t-1)^2+t^2\operatorname{dist}(Y,P)^2/200 .
$$
For nonpositive t nonnegativity already gives strict excess. This also upgrades D to a strict weak local minimum modulo conjugation by the argument of [Report 22 §4](../../joint/split/README.md#4-what-this-excludes-for-one-common-law). For precision, suppose physical laws with costs at most $c_*$ tend weakly to D. Keep the unnormalized squared-positive-trace measure on normalized shapes. Its total mass is finite by the self-cost bound $.14$ on normalized probability laws and at least one by Jensen. In fixed sufficiently small shape balls about D, the mass m has $\liminf m\ge1$ by weak convergence. The complementary mass f costs at least $.14 f^2$ and the near self cost is at least $c_*m^2$ by [Report 17](../../support/split/README.md). Thus $m\to1$ and $f\to0$. The normalized near measures converge to D by applying weak convergence of the original laws on physical balls of arbitrarily small radius and using the new upper bound on m.

The near potentials converge uniformly to $\Phi_D$ on bounded closed probe sets by uniform continuity on compact products. At infinity, the elementary bound $C\ge.14(L_e+4H_e^2)/5$ applies for any normalized first factor, by $R\ge L_e$ and $M^2\ge H_e^2$. Its D average grows uniformly since $\mathbb E H_e^2=1+|w|^2$, $\mathbb E B_e=3s/2$ and hence $\mathbb E(L_e+4H_e^2)=15/2+3|w|^2+3s/2$. Near-law averages of this quadratic form converge coefficientwise to that one. Together with (1) this gives a fixed margin $\xi>0$ above $c_*$ against all remote shapes for large indices. The cost then exceeds $c_*$ if $f>0$, since $c_*m^2+2mf(c_*+\xi)=c_*(m+f)^2+f(2m\xi-c_* f)$. With $f=0$ equality requires trace one and the local D rigidity of Report 17. This proves the weak assertion and does not rule out disconnected improving supports.

## Replay

Run in this folder with Python 3.12, python-flint 0.9 and Lean 4.36.0 with matching Mathlib on LEAN_PATH.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Probe.lean
~~~

The optional flag --write to the primary checker rebuilds the four CSV files from the four exact JSON certificates. [Primary log](check.log) · [Independent log](replay.log) · [Lean](Probe.lean) · [Axiom log](lean.log). Lean covers scalar reductions, distance, cluster algebra, mixing and trace identities. The matrix geometry and measure arguments are written proofs, the cone step is computer-assisted. Neither the supplied spectrum nor these cost probes follow from the native binary comparison operations alone.
