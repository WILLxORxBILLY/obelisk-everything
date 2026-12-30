# 16 · When a reduction to one star works

[Plane representation](../../structure/planes/README.md) · [Pair formula](../../structure/higher/README.md) · [D and W](../../structure/probes/README.md) · [Pair obstruction](../../structure/shell/README.md) · [Proof checks](#6-replay)

At $\kappa=7/172$, W and D both score $47/50$ in the units below. Here are three new restrictions on possible improvements, followed by an obstruction to the method.

* A simultaneous reduction to a single star works whenever every plane meets one fixed two-plane. This includes the union of any two stars, with no requirement that their centers be orthogonal. Every mixed-radius, mixed-trace law on this class can be replaced by one star law of no higher cost. The unrestricted single-star problem is still open.
* **Every law of balanced spectra whose planes lie in a common five-dimensional hyperplane loses strictly**, with arbitrary radii and trace. A rank-four spherical certificate gives a quantitative lower bound on how heavily every sixth direction must be used by any balanced contender. This includes all orientations of a complement from Report 07. The proof uses a lift of harmonic kernels in every degree.
* **D passes every balanced first-variation test exactly on** $q\in[(\sqrt6-1)/12,47/144]$. At the W–D crossing the only contacts are D's own sixteen points. Thus insertion of a new balanced point cannot defeat D to first order.
* Three stars can defeat simultaneous reduction. Six coordinate planes obstruct the exact angular distribution. Fourteen planes obstruct even preservation of the inner products of meeting planes. This breaks an approach to proving optimality, without producing a lower variational score.

The thresholds in this report concern the supplied objective. The incidence algebra provides the star geometry. The comparison does not identify a clock, a sampler or an execution rule.

## 1. Units and the actual pair

Use $q=4\kappa/(1+4\kappa)$ and $L=64(S+\kappa T)/(1+4\kappa)$. The crossing has $q=7/50$. A normalized balanced point is $X=(I+\sqrt a H(\alpha))/4$, $a\ge1$, with $\alpha$ a simple oriented unit bivector in $\mathbb R^6$ and H the isometry in [Report 07](../../structure/planes/README.md). We allow arbitrary scalar trace factors subject to mean trace one. Nothing here extends the balanced hypothesis to genuine eigenvalue splitting.

For a pair put $m=\langle\alpha,\beta\rangle$, $d=|\alpha\wedge\beta|$, $u=(a-1)(b-1)$ and
$$
 f(c)=[(1+\sqrt{ab}\,c)^2-u]_+,\qquad r(c)=\max(\sqrt u,|1+\sqrt{ab}\,c|).
$$
Averaging over the two cosines $c=m\pm d$, the pair cost is
$$
 L_{\rm pair}=qu+\operatorname{mean} f(c)+(1-2q)\operatorname{Var}r(c).
$$
Indeed each two-dimensional block before the factors of four has product trace $2(1+\sqrt{ab}\,c)$ and determinant $u$. The mean root modulus is r and the mean squared modulus is $2r^2-u$. Substitution gives the formula even at zero or repeated roots. For $0\le q\le1/2$, convexity bounds the pair cost below by $qu+\mathbb E f(m+d Z)$ for **any** mean-zero $Z\in[-1,1]$. All our reductions use this inequality. In a star $d=0$ and the pair cost is exactly $qu+f(m)$.

Scaling X by t and Y by s multiplies every pair term by $t^2s^2$. Thus statements with positive constant lower bounds extend by reweighting the trace-one normals by $t^2/M$, $M=\mathbb E t^2$, taking account of the factor $M^2\ge1$. For divergent moments truncate to bounded traces and radii, apply the unnormalized inequality, then increase the truncation using nonnegativity. The same lower bounds hold if only positive-trace points obey the support condition and all other terms are discarded, using $M=\mathbb E (t_+)^2\ge1$. We apply the probability-law formulas after this reweighting. Statements about replacing an entire law with traces unchanged assume all its nonzero points are scalar multiples of the indicated normals.

## 2. Exact simultaneous transport and two finite obstructions

Say a plane meets another if they intersect in a line or coincide. A star consists of all oriented planes through one line.

**Theorem.** Suppose all planes meet $A=\operatorname{span}(e_0,e_1)$. There is a common random map to a single star such that the inner product of each image pair has the uniform law on $[m-d,m+d]$, including a point mass when $d=0$.

Write $\alpha=a_0 e_{01}+e_0\wedge p_0+e_1\wedge p_1$ with $p_i\in A^\perp=\mathbb R^4$. The two p's are proportional, so write $p_i=u_i p$ with u unit. This follows by choosing the first basis vector of the plane in A. Choose one common random orthogonal complex structure $J=xI_1+yI_2+zI_3$ by left quaternion multiplication, $(x,y,z)$ uniform on $S^2$. Here $I_1,I_2,I_3$ multiply by the imaginary units. Use the unit direction
$$
 D_J(\alpha)=(a_0,p_0+Jp_1)\in\mathbb R^5.
$$
For the second plane use $b_0,v,w$ instead of $a_0,u,p$. The image product is
$$
 m+\det(u,v)\langle p,Jw\rangle,\qquad d=|\det(u,v)|\,|p\wedge w|.
$$
The three vectors $I_iw$ are orthogonal of norm $|w|$ and perpendicular to w. Hence the random term is d times the first coordinate of a uniform $S^2$ point, proving the theorem. This is a linear map on the indicated bivectors, independent of the choice of factorizations. It fixes the $e_0$ star under the natural identification.

Push the whole measure forward by this same map, preserving radii and traces. Conditional on J, two independent draws remain independent. Integrating the bound from §1 and using Tonelli gives an average image cost at most the original cost. Thus at least one fixed J does as well. Redrawing J independently at the two endpoints would invalidate this argument. Any two stars are covered by taking A through both centers.

**Six-plane obstruction.** Use the six edges of the coordinate $K_4$, contained in three stars. Meeting edges have inner product zero. Ordered by the three disjoint pairs, the Gram determinant of any proposed image in $\mathbb R^5$ is $\prod_{j=1}^3(1-z_j^2)$ where $z_j$ are the disjoint inner products. It must vanish, impossible when every $z_j$ has the uniform law on $[-1,1]$. No independence between these three variables is required.

**Fourteen-plane obstruction.** Even the deterministic constraints on meeting pairs alone need not be simultaneously realizable. Use the twelve edges of $K_6$ incident with $0,1,2$, plus $e_i\wedge v$ for $i=0,1$, with $v=(e_3+2e_4+4e_5)/\sqrt{21}$. Suppose unit images in $\mathbb R^5$ exist. The triangle $01,02,12$ forms an orthonormal basis of a three-space E. For each $i\in\{0,1,2\}$ the images of $ij$, $j=3,4,5$, form an orthonormal basis of $E^\perp$ plus the line along the opposite triangle edge. Denote the projections of these nine vectors into $E^\perp$ by $Q_{ij}$.

In each column the three projections are pairwise orthogonal, since the removed components are on distinct lines. At least one is zero. In each row at most one can vanish, since the removed space has dimension one. The three zeros therefore form a permutation. In every row the remaining two vectors are orthonormal because the zero projection consumes the entire removed line. The six unit projections form a six-cycle with successive orthogonality, alternating between the same two perpendicular directions up to signs. Name the missing columns in rows $0,1,2$ respectively $a,b,c$, and let $w_j$ be the corresponding unnormalized coordinate of v. The two added images are forced by their inner products against their five star basis vectors. Their product is
$$
 \frac{w_c(\pm w_a\pm w_b)}{21}.
$$
Indeed the entries at the common column c are orthogonal, so each pairs with the other row's remaining entry. The removed lines contribute zero. The absolute value is at least $2/21$, contradicting the required zero since the two added planes share v. The [finite check](stars.py) enumerates all 384 assignments. Equal weights on the three columns could cancel, which explains the asymmetry.

Thus two is the sharp universal number of stars for either reduction. There is no assertion that six or fourteen is the minimum possible number of planes.

## 3. Harmonic lift in every degree

An entire class of pair certificates does transfer without a common random map. Work in $\mathbb R^n$, $n\ge4$. Let $P_j$ be the normalized zonal polynomial on the unit sphere of $\mathbb R^{n-1}$, with $P_j(1)=1$. Take Z to be the first coordinate on a uniform unit sphere in $\mathbb R^{n-3}$. Then
$$
 \boxed{K_j(\alpha,\beta)=\mathbb E P_j(m+d Z)\quad\text{is positive semidefinite on all oriented two-planes.}}
$$
For $n=6$, Z is uniform on $[-1,1]$. For $n=5$ it has the arcsine law.

**Proof.** In the Euclidean span of the tensors $\alpha^{\otimes j}$ on unit simple bivectors, consider the subspace of T such that
$$
 w\longmapsto \langle T,(y\wedge w)^{\otimes j}\rangle
$$
is harmonic on $y^\perp$ for every unit y. This subspace is invariant under the orthogonal group and nonzero. Indeed take the real part of the j-th power of pairing with $(e_1+i e_3)\wedge(e_2+i e_4)$, projecting the representing tensor to the span if needed. Contraction with y gives a complex vector perpendicular to y whose bilinear square vanishes, since the two factors are null and mutually orthogonal. Thus each restricted power has zero Laplacian. Evaluation at $e_1\wedge e_2$ gives one.

Orthogonally project each tensor onto this subspace and normalize its Gram kernel G to diagonal one. The constant diagonal before normalization is strictly positive by transitivity and the nonzero witness. If $\alpha,\beta$ meet, choose their common y. In this star, G is a normalized zonal harmonic by orthogonal invariance and the subspace definition, hence $P_j(m)$. Uniqueness follows by writing an invariant homogeneous polynomial in the axial coordinate and the squared transverse norm and solving the Laplace recurrence.

Now fix $\beta$ and $y$ outside its plane, and set $\alpha=y\wedge w$ for unit $w\perp y$. Write $p=\iota_y\beta$ and $D=(\mathbb R y+\operatorname{plane}(\beta))^\perp$. Then
$$
 m=\langle p,w\rangle,\qquad d=\sqrt{1-|p|^2}\,|\operatorname{proj}_D w|.
$$
The proposed kernel here averages zonal harmonics with unit poles $p+\sqrt{1-|p|^2}\,z$, z uniform on the unit sphere in D. Its homogeneous extension in w is harmonic, as is G. Both are invariant under $O(D)$ and agree at $\operatorname{proj}_D w=0$, because then the two planes are in a three-space and meet. Their difference has form $\sum_{k\ge0}|w_D|^{2k}h_k(w_{D^\perp})$ with $h_0=0$. In the Laplace recurrence the coefficient of $h_{k+1}$ is $2(k+1)(2k+\dim D)$, strictly positive. Every coefficient vanishes. This proves the identity with the projected Gram kernel. The case $y$ in the plane already follows from the meeting case. ∎

In particular, a star lower bound formed from constants and sums $F_j(a,b)P_j(c)$ with positive semidefinite radial coefficients transfers to all planes by applying §1 and this theorem. Products of positive kernels use tensor features. For any continuous rotationally invariant positive kernel on a compact radial interval this covers the full expansion. To see it, project its Hilbert feature map in the spherical variable onto each harmonic degree. The cross-degree Gram terms vanish by the orthogonality of the degree spaces and the zonal averaging identity, proved by averaging a harmonic about its pole as in [Report 11](../../structure/shell/README.md). Each degree gives a positive kernel, zonal in the directions, thus of the displayed form with radial coefficient obtained by fixing equal directions. The squared feature tail after projection is constant in direction for each radius, so tends to zero by spherical polynomial density in mean square. On compact intervals the diagonal tail decreases continuously to zero, hence uniformly. Cauchy–Schwarz then gives uniform kernel convergence. Arbitrary continuous star certificates can first be averaged over rotations, which preserves positivity and a rotationally invariant pointwise bound. Restriction to a star proves the converse for existence of these certificates.

For $n=6$ this explains why the old star obstruction remains decisive for this method. It does not imply feasibility of its artificial pair statistics as a whole-support law.

## 4. Excluding every five-dimensional hyperplane, with stability

At $q=7/50$ put $R=\mathbb E a$. If all planes lie in a fixed five-dimensional hyperplane of $\mathbb R^6$, then
$$
 \boxed{L\ge 1+R^2/400.}
$$
The star dimension inside that hyperplane is four. We first prove a rank-four star inequality with a uniform margin in compactified coordinates. Set $x=a^{-1/2}$, $y=b^{-1/2}$, $P_j=U_j/(j+1)$ on $S^3$, with $U_j$ the Chebyshev polynomial of the second kind. On the entire closed box $[0,1]^2\times[-1,1]$,
$$
 [H]_+ + \tfrac7{50}(1-x^2)(1-y^2)
 \ge x^2y^2 + \tfrac1{400} + \tfrac1{10000}\sum_{\rm rows} k F(x) F(y) P_j(c),
 \quad H=(xy+c)^2-(1-x^2)(1-y^2).
$$

| j | k | $F(x)$ |
|---:|---:|---|
| 1 | 12085 | $x^2$ |
| 1 | 8164 | $x^2(x-2)$ |
| 2 | 35860 | $x^2(x-3/2)$ |
| 2 | 70177 | $x^2(x-1)$ |
| 3 | 169140 | $x^2(x-1)$ |
| 4 | 1622 | $x^3-3/4$ |
| 4 | 10328 | $x(x^2-3/4)$ |

**Exact proof of the box inequality.** The [ledger](rank.csv) supplies 862 dyadic boxes, each with one rational $\lambda\in[0,1]$. Bits halve x, y and c cyclically, zero for the lower half. Replace $[H]_+$ by $\lambda H$ and take left minus right. This polynomial has multidegree at most $(3,3,4)$. All 68,960 tensor Bernstein coefficients are nonnegative. [rank.py](rank.py) proves coverage recursively and checks the signs by integer de Casteljau subdivision. [independent.py](independent.py) checks prefix-freeness and exact dyadic volume one, recomputes the polynomial algebraically and substitutes each coordinate as $(aA+bB)/(A+B)$ for the two endpoints. After multiplying by the corresponding powers of $A+B$, each monomial coefficient has the sign of its Bernstein coefficient. All domain faces and clipping boundaries are included.

Multiply by $ab$ and apply §3 with $n=5$. The nonconstant terms now integrate to nonnegative numbers under independent sampling, with radial factors $aF(x)$. The constants integrate to $1+R^2/400$. Truncation, or the elementary lower bound $q(R-1)^2$, handles unbounded radii.

**Escape in every direction.** For any unit e and any balanced law in six dimensions put $D_e=\mathbb E(a|P_\alpha e|^2)$, where $P_\alpha$ projects onto the two-plane. Then
$$
 L\ge 1+R^2/400-12R D_e,\qquad
 L\le47/50\ \Longrightarrow\
 12R D_e\ge3/50+R^2/400,\quad R\le1+\sqrt{47/7}.
$$
Here take finite R, automatic for contenders. Indeed write $\alpha=r\alpha'+e\wedge p$ with $\alpha'$ a unit simple bivector in $e^\perp$, $t=|p|=|P_\alpha e|$, $r=\sqrt{1-t^2}$. When $r=0$ use any fixed $\alpha'$. With the analogous parameters $s,v,w$ for the other point, $m=rs m'+p\cdot w$ and $d\ge rs d'$ by projection. Convexity in §1 allows the smaller spread $rs d'$ and the arcsine law. Each test cosine differs from the projected cosine by at most
$$
 (1-rs)+tv\le\tfrac32(t^2+v^2).
$$
Indeed $rs\ge(1-t^2)(1-v^2)$ and $|m'+d' Z|\le1$. The clipped H is 4-Lipschitz in c. Therefore after multiplying by $ab$ the loss is at most $6ab(t^2+v^2)$. Apply the same box certificate to the projected cosines and integrate. The upper bound on R follows from $q(R-1)^2$. Equivalently the weighted incidence matrix $\mathbb E(aP_\alpha)/R$ must have smallest eigenvalue at least $(3/(50R^2)+1/400)/12$. This tests whole-support concentration, including a possible escape from a complement. It leaves both W and D feasible.

## 5. Sharp first variation of the demicube

Let D be uniform on the sixteen star vectors $\varepsilon/\sqrt2$ with even sign parity, scaled as in [Report 10](../../structure/probes/README.md). Its score is $L_D=5/8+9q/4$. A normalized probe Y has cross score $J(Y)=\mathbb E_{X\sim D} L_{\rm pair}(X,Y)$. We prove
$$
 \boxed{J(Y)\ge L_D\text{ for every balanced probe}\ \Longleftrightarrow\
  q_-=\frac{\sqrt6-1}{12}\le q\le q_+=\frac{47}{144}.}
$$
For finite nonnegative multipliers the equivalent interval is
$[(\sqrt6-1)/(4(13-\sqrt6)),47/388]$. Throughout the interior the only contacts are D itself pointwise. We describe all additional contacts at the endpoints below.

For the sufficiency direction, one probe and D always fit §2, choosing A through the star center and a line of the probe. The map fixes D. Thus it suffices to test all star probes. Conversely the star is included in the balanced domain. If the probe lies outside the star, take $e_0$ its center line for D, and $e_1$ in the probe orthogonal to $e_0$. Then the $p_1$ of the probe in §2 is nonzero and $Jp_1$ in that section ranges uniformly on a sphere of positive radius. A finite contact set inside the star implies strict inequality outside it.

For a star probe with vector $\sqrt2\,w$ the difference $J(Y)-L_D$ is $R_q(1,w)$, where
$$
 R_q(t,w)=\frac1{16}\sum_\varepsilon[H_\varepsilon(t,w)]_+
       +3q|w|^2-(5/8+15q/4)t^2,
 \quad H_\varepsilon=(t+\varepsilon\cdot w)^2+\tfrac32 t^2-3|w|^2.
$$
This follows directly by putting $a=5/2$, $b=2|w|^2$ in §1. The two certificates below prove nonnegativity for every $t\ge0$ and every w, even without the admissibility cutoff. At $t=1$ the equality sets are

| multiplier | values of w |
|---|---|
| $q_-$ | $\varepsilon/2$ and $\pm(1+\sqrt6)e_i/2$ |
| $q_+$ | $\varepsilon/2$ and $-5\varepsilon/14$ |

Here $\varepsilon$ always has even parity. At the extra lower contacts $b=7/2+\sqrt6$ and all clips vanish. At the extra upper contacts $b=125/98$. For $w=-x\varepsilon$ the three H values are $10(x-1/2)^2$, $5/2-2x-14x^2$, $5/2+6x-6x^2$, with multiplicities $1,10,5$. The middle one vanishes at $5/14$. The slopes in q at the extra contacts are respectively $3(1+\sqrt6)/2$ and $-90/49$. These give strict improvements just outside the claimed interval and indeed everywhere beyond the corresponding endpoint. The common contacts have slope zero. Affine interpolation proves the interior assertion.

**Exact cone certificates.** Permutations and even sign flips reduce w to $w_1\ge w_2\ge w_3\ge w_4\ge|w_5|$. Split by sign $\sigma$ of $w_5$. In coordinates $(t,w)$ use rays $r_0=(1,0)$ and $r_i=(0,1^i,0^{5-i})$ for $i=1,\ldots,5$, taking the last entry of $r_5$ to be $\sigma$. Differences of successive absolute coordinates give nonnegative ray coefficients. On both positive chambers insert $r_0+r_5/2$, and on the upper negative chamber insert $r_0+5r_5/14$. Each insertion splits the cone by replacing first $r_0$ or else $r_5$ with the inserted ray. On each lower chamber, in the remaining cone containing $r_0$, insert $r_0+(1+\sqrt6)r_1/2$ by the same rule. The resulting roots in this order are numbered from zero. The initial rays, including inserted ones, are multiplied by 14.

The [lower](low.csv) and [upper](high.csv) ledgers encode endpoint, sign, root, binary path and then either a pair of ray indices $i<j$ to split or sixteen integers $k_\varepsilon\in[0,10^9]$ ordered lexicographically with plus before minus, even parity only. Each split inserts the sum of the two current rays, replacing i for bit zero or j for bit one. A split covers exactly its parent, by subtracting the largest possible multiple of the inserted ray while keeping coefficients nonnegative. On a leaf replace each positive part by $k_\varepsilon H_\varepsilon/10^9$. This quadratic lower bound has nonnegative polar form on all 21 ray pairs. Every entry is strictly positive except the diagonals of the stated contact rays, which vanish. Thus a nonzero zero of $R_q$ must lie on a single such ray. Direct substitution above verifies contact.

| Endpoint | Leaves | Zero entries | Strict entries |
|---|---:|---:|---:|
| $q_-$ | 17 | 24 | 333 |
| $q_+$ | 84 | 21 | 1,743 |

[replay.py](replay.py) traverses both full trees by arithmetic in $\mathbb Z[\sqrt6]$ with integer sign comparisons. The [independent checker](independent.py) rebuilds each leaf from its address, verifies exact prefix coverage and evaluates the quadratic at rays and sums of rays. It uses $r=1+\sqrt6$, $r^2=2r+5$, and an integer-square-root rational enclosure to certify strict signs. No unresolved sign passes either checker.

**Trace and mixing.** Insert $tY$ with mass h, keeping mass $1-h$ on D and scaling every point by $(1+h(t-1))^{-1}$ to preserve average trace. The right derivative at zero divided by two is
$$
 t^2 J(Y)-L_D-2(t-1)L_D
 = t^2(J(Y)-L_D)+(t-1)^2L_D .
$$
Thus contacts require trace one. For any nonpositive-trace probe X the same derivative without normalizing X is $J(X)+(1-2\operatorname{tr}X)L_D>0$ from nonnegativity, even for spectra outside the balanced class. Positive-trace probes with split eigenvalues remain unresolved here. Linearity extends the first variation to simultaneous insertion of any law with finite cross score, self score and trace moment.

At $q=7/50$ any distinct W and D, at arbitrary relative orientation, have strictly higher cross score than their common value. Hence every nontrivial convex mixture loses strictly. More generally any putative winning balanced law must overcome the strictly positive first-order charge of all its points outside D by its own pair interactions. First variation alone cannot control that quadratic term.

## 6. Replay

Run from this directory with Python 3.12, SymPy 1.14 and Lean 4.36.0 with matching Mathlib.

    python3 -B stars.py
    python3 -B rank.py
    python3 -B replay.py
    python3 -B independent.py
    lean -j1 Controls.lean

[Stars](stars.log) · [Rank](rank.log) · [Cones](replay.log) · [Independent checks](independent.log) · [Lean](Controls.lean) · [Axioms](lean.log)

The first script checks quaternion identities, Gram and incidence obstructions and endpoint contacts. The next two prove the polynomial inequalities by exact certificates. The fourth uses separate arithmetic and domain reconstruction. The optional command `python3 -B rank.py --generate` reconstructs the rank ledger. Lean verifies the scalar clipping, convexity, trace, radial, exposure and endpoint identities. The geometry, integration, and coverage arguments are written proofs backed by the exact Python checks where indicated. No machine proof of the unrestricted variational claim is asserted.
