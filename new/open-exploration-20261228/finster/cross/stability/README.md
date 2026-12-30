# 44 · Fourteen caps determine a demicube, even in the split domain

[Sharp caps and notation, 42](../../triple/caps/README.md) · [Stationary reduction, 19](../../support/rank/README.md) · [Symmetric squares, 07](../../structure/planes/README.md) · [Weak local rigidity, 34](../../boundary/probe/README.md) · [Checks](check.py) · [Independent replay](replay.py) · [Lean](Stability.lean)

At $\kappa=7/172$ let $c_*=47/50$, $\beta=7/50$. Use [normalized shapes and cost](../../support/mixed/README.md) with $\operatorname{tr}X=4$, at most two eigenvalues of either strict sign, $C=.86Q-.72M^2$, $c=\iint C\,d\mu^2$. All pairs are independent draws from **one** law. Work with stationary laws of cost $c\le c_*$, meaning constant potential on their support. Every strict improvement would give such a law by Report 19.

* A cap defined on **all** spectra satisfies an exact deficit identity controlling the conditional moments, split defects and exterior costs. Near its maximum mass the entire conditional law converges, up to subsequences, to a five-point regular simplex at squared radius $5/2$.
* Test fourteen caps from one demicube, omitting any two at Hamming distance four. Their simultaneous saturation forces the entire demicube. In every strictly improving stationary law at least one of the fourteen masses is at most $5/16-\epsilon$ for an **absolute** $\epsilon>0$. No bounded-radius, unsplit or conditional orientation hypothesis enters. The proof of this uniform gap is non-effective.
* A six-dimensional vector test detects a whole family of mixed-radius and perturbed split laws that pass **every** scalar test of Report 42 with fictitious cheaper stationary rows. This locates an obstruction to a proof by the scalar inequalities alone.

## 1. A cap that accepts split matrices

Use $P,N,F,K,e,g$ from [42 §1](../../triple/caps/README.md), in particular $P_X=\operatorname{Sym}^2 X/\sqrt{12}$, $K_{XY}=\langle P_X,P_Y\rangle-N_X\cdot N_Y$, $F=C-\beta g_X g_Y\ge\max(0,K)$, $F_{XX}-K_{XX}=e_X$. Write $G=\mathbb E_\mu g$. Use an arbitrary traceless Hermitian involution U as anchor. Put $S_U=\operatorname{Sym}^2 U$ and $L_U=U\otimes I+I\otimes U$ restricted to the symmetric square. Define
$$
 \sqrt{12}\,B_U=\tfrac75 I-\sqrt{9/10}\,L_U+\tfrac12 S_U,\qquad
 \sigma_U(X)=2\langle B_U,P_X\rangle-\|B_U\|^2-\|N_X\|^2.
$$
Here $\|B_U\|^2=31/8$. Define $z^*(X)=c_*-\beta g_X G$. Select the closed cap
$$
 E_U=\{X:\sigma_U(X)\ge(16/5)z^*(X)\}.
$$
On the balanced locus $X=I+\sqrt a V$, write m for the cosine against U and w for their squared bivector wedge. One may equivalently evaluate
$$
 \sigma_U(X)=3-\tfrac{11}5 a-4\sqrt{9a/10}\,m
                +a(m^2+w/3)-\tfrac56(a-5/2)^2 .
$$
At $a=5/2$, $G=3/2$, this includes the entire $m\le-3/5$ cap. At D it selects exactly the five Hamming-four neighbors of each anchor. The definition on general matrices uses a spectral measurement and an externally chosen probe.

Let $h=\mu(E_U)>0$, $\nu=\mu|_{E_U}/h$, $\rho=\mu|_{E_U^c}$ unnormalized. Then
$$
\begin{aligned}
 (1/h-16/5)\mathbb E_\nu z^*
 &= (c_*-c)/h+\mathbb E_\nu[\sigma_U-(16/5)z^*]\\
 &\quad+\|\mathbb E_\nu P-B_U\|^2+\operatorname{Var}_\nu N\\
 &\quad+\iint(F-K)\,d\nu^2+\frac1h\iint F\,d\nu\,d\rho . \tag{1}
\end{aligned}
$$
Indeed stationarity gives $\mathbb E_\nu z^*=c_*-c+h\mathbb E_{\nu^2}F+\int F\,d\nu\,d\rho$. Complete the two squares. All terms on the right are nonnegative, and $z^*>0$ on the support. For the latter, $F_{XX}>0$ since zero would require all eigenvalues of X to have equal modulus, impossible by the trace and signature. Use continuity. Thus $h\le5/16$, strictly below for $c<c_*$. Each term is at most $c_*(1/h-16/5)$. In particular this controls $\sum_X\nu(\{X\})^2 e_X$ even for arbitrary mixed supports.

## 2. Limit of a nearly full cap

Consider any sequence with $h\to5/16$. Its costs tend to $c_*$. The laws are tight by $c\ge(\beta/16)(\mathbb E_\mu\operatorname{tr}(X^2)/4)^2$ from Report 19. Pass to joint weak limits of the full laws and both restrictions, retaining the notation $\mu,\nu,\rho$ for the limits. The cap boundary might carry mass. We only use $\mu=(5/16)\nu+\rho$.

There is no loss of the P moment. In the spectral coordinates $1+R\pm p,1-R\pm q$ of Report 42, write $d=R^2-1+pq$. The trace of $\sqrt{12}P$ is $10+2R^2+p^2+q^2\ge12+2d$. Thus the conditional first moments of d are bounded. Its variance tends to zero by (1), so its second moments are bounded. Since $0\le p\le R+1$, $0\le q\le R-1$ and $R^2\le1+d$, the conditional P moments are uniformly integrable. Consequently $\mathbb E_\nu P=B_U$. The limiting N is constant, by lower semicontinuity applied to $\|N_X-N_Y\|^2$. Similarly $F=K$ everywhere on the conditional support squared and F vanishes between that support and $\operatorname{supp}\rho$. These statements use nonnegative continuous functions on product spaces, including at the diagonal.

In particular $e_X=0$ on the conditional support. Since $e=(104/75)((R+1)p+(R-1)q)^2$ and $q=0$ if $R=1$, both splits vanish. The constant d fixes a single $a=R^2$, and taking the trace in $\mathbb E_\nu P=B_U$ gives $a=5/2$. For $X=I+\sqrt a V$, projecting onto $L_H$ for every traceless Hermitian H and subtracting the linear and constant parts gives
$$
 \mathbb E_\nu V=-\tfrac35 U,\qquad
 \mathbb E_\nu S_V=\tfrac4{25} I+\tfrac15 S_U.
$$
Indeed $\operatorname{tr}(L_H L_V)=6\operatorname{tr}(HV)$ and $\operatorname{tr}(L_H S_V)=0$ by the symmetric tensor trace formula. By [07](../../structure/planes/README.md), $\operatorname{tr}(S_U S_V)=12m^2+4w-2$. Hence $\mathbb E_\nu(m^2+w/3)=9/25$, forcing $m=-3/5$ and $w=0$.

For clarity, $F=K$ on this shell forces pair wedge zero and pair cosine at least $1/5$ or equal to $-1$ by [42 §3](../../triple/caps/README.md). The fixed anchor cosine excludes antipodes. Writing $V=-3U/5+4Y/5$ in bivectors yields unit Y with zero mean and pair inner product $t\ge-1/4$. Squaring the displayed mean symmetric square gives $\mathbb E (V\cdot V')^2=(3/5)^4+(4/5)^4/4$ and hence $\mathbb E t^2=1/4$. The mean of $(1-t)(t+1/4)$ vanishes. Distinct support points therefore have $t=-1/4$, forcing conditional mass $1/5$ each by the mean. The five V lie in a common Clifford star by [14](../../support/triples/README.md). Each has mass exactly $1/16$ in the full limit, since its self F is positive and the exterior has zero F against it.

This proves subsequential stability without assuming any fixed spectral cutoff. Equivalently the conditional law approaches the set of these simplexes even in quadratic Wasserstein distance, by the same uniform integrability. The argument applies to a constant sequence in the equality case.

## 3. Fourteen caps force completion

Use the 16 even sign vectors $U_j\in\{\pm1/\sqrt5\}^5$ in one Clifford star. Call pairs at Hamming distance two adjacent and pairs at distance four opposite, with respective cosines $1/5,-3/5$. Write $N(j)$ for the five opposite neighbors and A, B for the adjacency and opposite matrices. Take the fourteen anchors J left by deleting an opposite pair.

Suppose all fourteen masses approach $5/16$. A single subsequence gives fourteen simultaneous limiting simplexes as in §2. A varying orientation is harmless by common conjugation before passage to the limit. Associate to each distinct point V appearing in their union its set of incident anchors, meaning membership in the **limiting simplexes**. Each point has mass $1/16$, so there are at most sixteen. Each anchor j has five points summing to $-3U_j$. No two opposite anchors can be incident at one point, because their sum has norm $\sqrt{4/5}<6/5$.

For adjacent j,k, at most two points belong to both simplexes. Indeed the sum over the five points V at j of $(V\cdot U_k)^2$ is at most
$$
 5( (4/25) + (1/5)(1/5)^2 )=21/25
$$
by the symmetric-square mean and wedge nonnegativity. Three shared points would contribute $27/25$. There are 60 adjacent pairs in J. Pad the list of incidence degrees $n_b$ with zeros to length sixteen. Then
$$
 \sum_b n_b=70,\qquad
 240\ge\sum_b n_b(n_b-1)=240+\sum_b(n_b-4)(n_b-5).
$$
Integrality forces six degrees five and ten degrees four. In particular there is no residual mass. Distinct points cannot share three anchors. Otherwise their sum has squared norm $12/5$ by the common simplex, the three anchors sum to a vector of squared norm $21/5$, and their scalar product is $-18/5$, violating Cauchy.

Here is the small finite step, verified by [enumeration](check.py) and [independent replay](replay.py). Encode directions by the 16 even masks of five bits, where opposite masks differ by four bits. Relabel the omitted pair as 0 and 15. Enumerate subsets of J, retaining only pairwise adjacent sets.

1. The six size-five sets are $N(i)$ where $N(i)\subset J$. For each, equality in $\langle V,\sum_{j\in N(i)}U_j\rangle=-3$ with $\sum U_j=-3U_i$ forces $V=U_i$.
2. Delete every size-four set sharing at least three entries with one of these six sets. The ten survivors are exactly $N(i)\cap J$ on the remaining ten labels i. Each must occur once, by the three-anchor prohibition.
3. The restriction C of B to rows J and those ten columns has rank nine, no zero row, and a null generator with no zero coordinate. In increasing mask order this generator is $(1,-1,-1,-1,-1,1,-1,1,1,1)$. The fourteen anchors span the original five-space.

Write $V_i$ for the point so labeled. Subtract the cap sums for D from the actual sums. Thus $C(V_i-U_i)_i=0$ on the ten unknowns, so $V_i-U_i=s_i Z$ for the null generator s and one common bivector Z. At every incidence the projection of $V_i-U_i$ onto its anchor is zero. Each anchor is used, so Z is orthogonal to the original five-space. Both $V_i$ and $U_i$ are unit, forcing $Z=0$. This proves completion in arbitrary ambient orientations. No common star was assumed for the fourteen simplexes.

Thus the weak limit is D. By [Report 34, final weak local stability argument](../../boundary/probe/README.md), a sequence of strictly cheaper laws cannot converge weakly to D. This proves the asserted uniform deficit at at least one anchor. It also proves a complete equality test if all fourteen caps saturate. No minimality of the number fourteen is asserted.

## 4. Strengthening the scalar test

On any finite law, choose vectors $v_x$ of arbitrary dimension with all pair inner products nonnegative. Put $R_{xy}=v_x\cdot v_y$, $z_x=\mathbb E_y F_{xy}$. Then
$$
 \sum_x \mu_x(z_x-\mu_x e_x)R_{xx}
 \ \ge\ \sum_{xy}\mu_x\mu_y K_{xy}R_{xy}. \tag{2}
$$
The slack is $\tfrac12\mathbb E F_{xy}\|v_x-v_y\|^2$ plus the off-diagonal sum of $\mu_x\mu_y(F-K)_{xy}R_{xy}$. This is a necessary test using arbitrary positive semidefinite entrywise nonnegative matrices. Scalar nonnegative tests and their sums use completely positive matrices. The unit-vector case directly bounds the actual cost after adding $\beta G^2$. Bounded vector fields work also for compact laws, with the diagonal payment integrated against point masses as in Report 42. In particular the vectors can be assigned by arbitrary measurable labels, including to split matrices.

On the 16 directions of D choose
$$
 v_i=(\sqrt{3/8},\sqrt{5/8}\,U_i),\qquad R=I+A/2 .
$$
This is rank six. For a common squared radius $65/28\le a\le5/2$, write $k_0=4a$, $k_2=(24/25)a(5/2-a)$, $k_4=(16/25)a(5/4-a)$ for the entries of K by Hamming distance. For the uniform law the **strongest** scalar bound on putative stationary c is
$$
 c_{\rm scalar}=\beta(a-1)^2+(k_0+4k_2)/16
 =c_*-(2a-5)(5a-16)/100.
$$
Indeed for $u\ge0$, $u^\top Au\le4(\|u\|^2+u^\top Bu)$. Normalize to total mass one, then merge any two nonadjacent positive entries toward the one with larger weighted neighbor sum. This never decreases the edge sum and terminates on a clique, of size at most five, where the edge sum is at most $4/5$. Rearrange. Now $k_4+4k_2\le0$, so the bound follows with equality on a size-five clique indicator. Combining all sixteen clique tests gives the completely positive matrix $B^2/5=I+2A/5$.

The strongest vector bound is
$$
 c_{\rm vector}=\beta(a-1)^2+(k_0+5k_2)/16
 =c_*-2(a-2)(2a-5)/25 .
$$
To see optimality, average any nonzero admissible matrix over permutations and even sign flips, normalizing the diagonal to one. This gives $I+rA+sB$ with $r,s\ge0$ and $1-2r+s\ge0$ on the $(-2,1)$ eigenspace of $(A,B)$. Then $10rk_2+5sk_4\le5k_2$ by $k_2+k_4\le0$. Our R attains it. Thus throughout the half-open interval below $5/2$ the scalar test admits cheaper rows, and the vector test proves strict excess. Both are bounds on the untruncated K system. Replacing K by actual F would of course use more data.

## 5. A mixed family separating the tests

At every direction independently of the direction label, use radii $\sqrt{5/2}(1+\epsilon t)$, where $\epsilon=1,-1$ have probabilities $1/4,3/4$, respectively, and $0<t\le1/1000$. Use uniform label mass. This gives a 32-atom law straddling $a=5/2$. Its actual price exceeds $c_*+.175t$ by (2) alone. Yet **all** Report 42 scalar tests with the same N, P, G and masses admit the rows $\tilde z_\epsilon=c_*-t/100-\beta g_\epsilon G$.

Here is a uniform certificate. For independent marks $\epsilon,\eta$ put $x=1+\epsilon t,y=1+\eta t$, $g_\epsilon=5x^2/2-1$, $G=3/2-5t/2+5t^2/2$. The pair K at cosine m is $(1+5mxy/2)^2-g_\epsilon g_\eta$. Expanding and bounding the tail coefficients in absolute value on the stated interval gives
$$
\begin{gathered}
 |K_0-10-10(\epsilon+\eta)t|\le10t^2,\qquad
 |K_2+6(\epsilon+\eta)t|\le40t^2,\qquad K_4\le-1,\\
 Z_\epsilon=16\tilde z_\epsilon\ge9,\quad
 |Z_\epsilon-\bar Z|\le30t,\qquad |\bar Z-10-16.64t|\le32t^2 .
\end{gathered}
$$
Here subscripts on K denote Hamming distance and bars average marks. All decimals are exact. Using R independent of marks in (2) gives
$$
 16(c-c_*)\ge 16\beta G^2+\bar K_0+5\bar K_2-16c_*
 \ge 3.2t-242t^2>2.8t.
$$

For arbitrary $f_{i\epsilon}\ge0$ write $f_i=u_i+w_i$ with $u_i=\mathbb E f_i$, $U=\|u\|_2$, $V^2=\sum_i\mathbb E w_i^2$. Multiply both sides of the putative scalar inequality by 256. Its left side is at least
$$
 (10+16.64t-32t^2)U^2-60tUV+9V^2.
$$
For the right side, the mark averages of the linear terms use $\mathbb E\epsilon=-1/2$ and $\|(\mathbb E\epsilon w_i)_i\|\le V$. The operator norm of A is 10. Nonnegative f and independent marks give the upper bound
$$
 (10-10t+10t^2)U^2+20tUV
 +(6t+40t^2)u^\top Au+120tUV-u^\top Bu
 \le (10+14t+170t^2)U^2+140tUV
$$
by the clique inequality and $24t+160t^2<1$. Subtracting leaves
$$
 (2.64-1452t)tU^2+V^2+8(V-12.5tU)^2 .
$$
This is strictly positive for every nonzero scalar test. For fixed t both conclusions persist on an open relative neighborhood in the labeled atoms and positive masses by compactness of the nonnegative unit sphere and continuity, including the diagonal payment. It contains genuine split spectra, distinct perturbed directions and correlated weights. The neighborhoods may shrink with t. The fictitious rows fail the vector test and are not actual stationary rows. This example separates relaxations and does not improve the action.

## 6. Verification and scope

Run from this directory with SymPy and the repository Mathlib environment.

~~~sh
python check.py
python replay.py
lean -j1 Stability.lean
~~~

[Primary output](check.log) covers the incidence and rational polynomial checks. [Independent output](replay.log) uses integer sign tuples, exact elimination and rational polynomial reconstruction. [Lean output](lean.log) checks scalar identities, the strict cap implication and margins. The compactness, geometric completion and general vector inequality are written proofs. No new Obelisk rule is invoked. The supplied sign encoding of the five opposite neighbors already has a [native control](../../triple/caps/Caps.obl). P, N and the price are supplied matrix measurements. The unrestricted crossing remains open for laws evading these tests.
