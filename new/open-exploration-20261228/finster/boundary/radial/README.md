# 33 · The full interval between the two radii on any two stars

[Angular formula and transport](../../support/codes/README.md) · [Common-shell theorem](../../support/triples/README.md) · [Earlier conditional triple](../../joint/conditional/README.md) · [Interval proof](check.py) · [Cell ledger](mesh.csv) · [Independent fixed-point replay](replay.py) · [Lean controls](Radial.lean)

**Theorem.** At $\kappa=7/172$ take any admissible law whose positive trace points have balanced normalized form
$$
 (I+\sqrt a\,H(\alpha))/4,\qquad 2\le a\le5/2 ,
$$
where the simple unit bivectors $\alpha$ are oriented two-planes in six dimensions. Suppose every such plane meets one fixed two-plane, up to null sets. Allow arbitrary dependence of radius, trace and orientation. Then
$$
 L=64(S+\kappa T)/(1+4\kappa)\ \ge\ 47/50 .
$$
Only W or D attains equality, up to one common unitary. The hypothesis includes **any union of two Clifford stars**, since one can take a plane through both centers. The result proved here is the crossing, with W also optimal through $1/6$ by interpolation with the [balanced upper switch](../../structure/bridge/README.md). No upper endpoint is claimed for the restricted band.

There is no hypothesis on individual shell moments, reversal symmetry or the number of distinct radii. The key is to rescale each negative-neighbor row by a ratio depending on **both** radii. A cubic power in the root weight then makes the rerooted term fit the same ratio. One remaining negative square is paid by an angular covariance estimate for the common law. Arbitrary orientations and the radii outside this band remain open in general.

## 1. One common five-space

First take trace one. Use the [simultaneous map of Report 16](../../support/codes/README.md#2-exact-simultaneous-transport-and-two-finite-obstructions) with the **same** choice of orthogonal complex structure for all points. Averaging the common-star price does not increase the actual price. Indeed the image product has mean m in the interval $[m-d,m+d]$ with $d=|\alpha\wedge\beta|$, so convexity bounds the expectation by the mean at the endpoints and the actual variance term is nonnegative. It suffices to work on the unit sphere in $\mathbb R^5$ with arbitrary joint law of direction X and mark $i=1-2/a\in[0,1/5]$. Use the probability $\nu=a\mu/\mathbb E_\mu a$. For an independent second draw $(Y,j)$ set
$$
 m=X\cdot Y,\quad q_i=\sqrt{(1+i)/2},\quad t_i=\sqrt{(1-i)/2},
 \quad l=q_i q_j-t_i t_j,\quad b=q_i q_j+t_i t_j .
$$
Set $p=(m-l)_+$, $n=(l-m)_+$,
$$
 G=(20+20ij-27(i+j))/100,\qquad g=(m+b)p,\qquad w=(2-b-m)p .
$$
The normalized excess divided by $(\mathbb E_\mu a)^2$ is at least $\mathbb E_{\nu^2}(g-G)$ because the angular cost is $[(m-l)(m+b)]_+\ge g$. Equality between angular terms holds at each common radius since then $b=1$. Also $2p=g+w$ and $0\le w\le g$ because $b\le1$, $l+b=2q_i q_j\ge1$.

Suppose some law has $\mathbb E(g-G)\le0$. Minimize this surrogate on the compact product sphere and mark interval. The functional is continuous under weak convergence, so there is a minimizer. Its row expectation of $g-G$ is constant on its support by first variation toward each point and averaging. In particular it is nonpositive. A bar will mean averaging the second draw with the first draw **fixed**.

We first prove
$$
 \mathbb E_\nu h^2\le(2/5)\mathbb E_{\nu^2}m,\qquad h=\bar m . \tag{1}
$$
Use the following scalar inequality on the whole mark square, with exact terminating decimals,
$$
 g-G+.04\ge .552m+.833(m^2-.2)+.556(m^3-3m/7).
$$
For negative m the polynomial $.552m+.556(m^3-3m/7)+.833m^2$ is nonpositive by completing the square, and $G\le.2$. On $0\le m\le l$ the right side is increasing. On $l\le m\le1$ the gap is a cubic with negative leading coefficient whose derivative at l from the right is positive. Its minimum is at an endpoint because the derivative is concave. The values at l and 1 and this derivative are certified in §4.

The first and third angular kernels have nonnegative expectations. For the third, project $X^{\otimes3}$ off its traces by subtracting $(X_a\delta_{bc}+X_b\delta_{ac}+X_c\delta_{ab})/7$ in coordinates. The resulting Gram is $m^3-3m/7$. Thus $M=\mathbb E XX^t$ satisfies $\operatorname{tr} M^2\le .2+40/833$. It has trace one. Its top eigenvalue $\lambda$ satisfies $\lambda^2+(1-\lambda)^2/4\le .2+40/833$, so $\lambda<2/5$. Evaluate the quadratic form on $\mathbb E X$ to obtain (1).

## 2. A weighted rooted inequality

Use
$$
 s_i=(q_i+t_i)/\sqrt2,\quad d_i=(q_i-t_i)/\sqrt2,\quad
 f_i=s_i+9d_i/2,\quad U_i=f_i^{-3},\quad \alpha_{ij}=f_i/f_j .
$$
Here $\alpha_{ij}$ denotes a scalar. We have $f_i\ge1$ by monotonicity, $l=s_i d_j+d_i s_j$, $2s_i d_i=i$. Form the rows
$$
 T=\overline{\alpha_{ij}mn},\quad M_s=\overline{\alpha_{ij}s_j n},\quad
 M_d=\overline{\alpha_{ij}d_j n},\quad N=\overline{\alpha_{ij}n^2}=s_i M_d+d_i M_s-T.
$$
For three independent draws, the squared norm of $\mathbb E_{Y,j}\alpha_{ij}n_{XY}Y$ dominates $T^2$. Expand using a second independent leaf $(Z,k)$ and bound $Y\cdot Z\le s_jd_k+d_js_k+p_{YZ}$. All leaf weights are nonnegative. The first two terms give $2M_s M_d$. On the last use $2uv\le u^2+v^2$ on the two weights. Average with root weight $U_i$ and swap root and first leaf. Since $U_i\alpha_{ij}^2=U_j\alpha_{ji}$ the result is
$$
 \mathbb E U_i R\le0,\quad
 R=T^2-2M_sM_d-\bar p N
 =(T+\bar p/2)^2-2(M_s+s_i\bar p/2)(M_d+d_i\bar p/2)-(1-i)\bar p^2/4 .
 \tag{2}
$$

Write, as functions of i only,
$$
 P_i=(10+10i^2-27i)/100,\quad
 A_i=.2-3P_i/2,\quad H_i=i+3P_i/2,\quad
 K_i=A_i+iH_i+(1-i)P_i/2,\quad
 D_i=A_i^2-iH_i^2-(1-i)P_i^2/4.
$$
Expand (2) at $(T+\bar p/2,M_s+s_i\bar p/2,M_d+d_i\bar p/2,\bar p)=(-A_i,s_iH_i,d_iH_i,P_i)$. The affine part is $\overline{L_{ij}}/U_i$ with
$$
 L_{ij}=U_i[-D_i-2\alpha_{ij}(A_i m+H_i l)n-K_i p].
$$
Drop the first positive squared increment. Bound minus twice the product of the next increments u,v below by $-(u+9v/2)^2/9$. Their weighted sum is exactly
$$
 u+9v/2=f_i(\bar l-i+3(\bar p-P_i)/2-h),
$$
since $\bar n=\bar l-h+\bar p$. Completing a square gives
$$
 \frac{(a-h)^2}{9 f_i}\le \frac{a^2}{9f_i-5}+\frac{h^2}5 .
$$
Set $r=(G-2P_i)/2$, $y=l-i+3r/2$, $B_i=1/(9f_i-5)$, $J_i=U_i(1-i)/4$, $e=\overline{G-g}\ge0$. Then $\bar p-P_i=\bar r+(\bar w-e)/2$. Consequently
$$
 U_i R\ge\overline{L_{ij}}-h^2/5
 -B_i(\bar y+3(\bar w-e)/4)^2-J_i(\bar r+(\bar w-e)/2)^2.
$$

## 3. Removing the row errors

The two negative squares can be charged against pair functions. Put
$$
 O_{ij}=B_i y^2+J_i r^2,\quad
 X_{ij}=3 B_i y/2+J_i r,\quad Y_{ij}=G(9 B_i/16+J_i/4).
$$
The radius functions $c_i,h_i,z_i,k_i$ in §4 satisfy, in either order,
$$
 X_{ij}+Y_{ij}<.046,\qquad -X_{ij}+Y_{ij}<k_i .
$$
Since $\bar w+e\le\bar G$, the number $\bar w-e$ is the average of $0,G,-G$ with respective probabilities $1-(\bar w+e)/\bar G,\bar w/\bar G,e/\bar G$ using these probabilities independently of the leaf. By joint convexity in both linear arguments, the sum of the two squares with coefficients $B_i,J_i$ is at most
$$
 \bar O_{ij}+.046\bar w+k_i e .
$$
This accounts for all radial drift and uses only the constant-potential sign condition. Equations (1) and (2) now imply
$$
 0\ge\mathbb E_{\nu^2}
 \left[L_{ij}-O_{ij}-.046w+k_i(g-G)-.08m\right]. \tag{3}
$$

Let $\operatorname{sym}$ average an expression with its swap of both draws. The key finite certificate is
$$
 \operatorname{sym}[L_{ij}-O_{ij}-.046w+k_i(g-G)-.08m]
 \ge c_i c_j m+h_i h_j(m^2-.2)+z_i z_j(m^3-3m/7). \tag{4}
$$
It is strict unless $i=j=0$ or $i=j=1/5$. Each right-hand kernel is Gram, by §1 and the centered tensor $XX^t-I/5$. Taking expectations in (4) contradicts (3) unless the mark is constant at a contact, by independence. At those contacts the surrogate equals actual cost, so [Report 14](../../support/triples/README.md) gives minimum zero excess and only W or D. Any other equality law also minimizes, so the same proof applies to it. In the original meeting-plane class the common projection preserves the radius distribution. Equality requires almost every projected law to attain the bound, forcing a single contact radius. Apply the unrestricted common-shell theorem to the original law at that radius.

**A second class, with no meeting assumption.** The same conclusion holds whenever the bivectors span at most five dimensions. More generally let there be one measurable assignment of unit vectors $v_X$ in five dimensions such that $v_X\cdot v_Y\le\max(m,l)$ almost surely for two independent draws, where m is the actual bivector cosine. On a finite list this is a rank-at-most-five positive semidefinite matrix with unit diagonal and the stated entry bounds. Indeed $g$ is nondecreasing and zero below l, so the cost of the surrogate on the assigned vectors is bounded above by $g(m)$. The latter is at most the actual angular cost by convexity on the two cosines. Equality at the target therefore forces a common contact radius, and Report 14 applies to the original planes. The span condition uses any isometry. It covers, for instance, arbitrary weights, signs and radii on the three orthogonal coordinate planes $12,34,56$ which cannot all meet one two-plane.

For general traces restrict to positive traces, normalize each to one, and weight by the squared trace. The price is at least the normalized price times the square of the total such weight by nonnegativity and homogeneity. That weight is at least one by the mean trace assumption, strictly unless trace one almost surely. For an infinite second moment truncate the positive traces and let their squared weight diverge. This proves the stated theorem.

## 4. Replaying the closed square

The coefficients below are exact. Use $x=5i$ and interpolate each row as
$$
 (1-x)a+x b+x(1-x)(c+d x+e x^2)/100000 .
$$
Put $w_0=.21651,\ Z_0=.05775,\ u=U_{1/5}$ and
$$
 Z_1=(8-6u)7/384,\quad H_1=u/4+Z_1,\quad
 k_1^*=(16H_1-8/5+(60/7-4/5)Z_1)/10 .
$$

| Function | a | b | c | d | e |
|---|---:|---:|---:|---:|---:|
| $c_i$ | $\sqrt{w_0-.18-4Z_0/7}$ | 0 | −1000 | 0 | 0 |
| $h_i$ | $\sqrt{w_0}$ | $\sqrt{H_1}$ | 2230 | −957 | 455 |
| $z_i$ | $\sqrt{Z_0}$ | $\sqrt{Z_1}$ | 1453 | −1342 | 662 |
| $k_i$ | $w_0$ | $k_1^*$ | −775 | −787 | 604 |

Write $V(m)$ for left minus right of (4) at fixed marks. Set $Z=z_i z_j>0$. On $m\ge l$ this is a cubic with leading coefficient $-Z$. Its right derivative at l is positive and the two endpoints $V_0=V(l)$ and $V(1)$ are nonnegative. These suffice by the same concave derivative test as in §1.

On $m\le l$ put $\rho=l-m\in[0,T_0]$ with $T_0=1+l$. Then
$$
 V(l-\rho)=V_0+\rho(V_1+V_2\rho+Z\rho^2).
$$
To show nonnegativity use $V_0\ge0$ and test the quadratic $V_1+V_0/T_0+V_2\rho+Z\rho^2$. Branch 3 verifies $4Z(V_1+V_0/T_0)-V_2^2\ge0$. Branch 4 verifies $-V_2-2ZT_0>0$, so the quadratic decreases and its value at the right end is $V(-1)/T_0\ge0$. All three endpoint tests, the chosen branch and the other tests are strict away from the two diagonal contacts.

At $(0,0)$ only $V_0,V(1),V(-1)$ need an exact zero check. They vanish directly using $h_0^2=k_0=w_0$ and $c_0^2+4z_0^2/7=w_0-.18$. At $(1/5,1/5)$ the right endpoint $V(1)$ vanishes and the entire lower cubic is $Z_1\rho(\rho-4/5)^2$, so $V_0$ and the branch 3 discriminant vanish. [Lean](Radial.lean) checks this factorization for arbitrary u as well as the quadratic and covariance estimates. The measure argument and interval verification are separate.

[check.py](check.py) recursively quarters the normalized square $(x,5j)$, computing 96-bit Arb balls for each test at the center and derivative enclosures in both variables on the closed box. For half-width r use the center lower bound less $r(\sup|\partial_1|+\sup|\partial_2|)$. At either corner with an exact zero one may instead certify both inward derivatives strictly positive throughout the cell. The [ledger](mesh.csv) records the original mark bounds, branch and minimum lower enclosure among the tests (including inward derivatives when used), rounded down to multiples of $10^{-13}$. It does not assert positive slack at a contact. There are 4,399 leaves and zero open cases.

[replay.py](replay.py) uses integer intervals scaled by $10^{24}$, with outward division and integer square roots. It rebuilds the inequalities, evaluating $V(\pm1)$ directly and using alternate expressions for the half angles. It checks the closed domain by recursively matching the supplied dyadic tiles. It verifies signs independently without relying on the saved margin numbers. Both readers reject disabled assertions. Run the following here with python-flint 0.9 for the first program and Lean 4.36 with matching Mathlib for the last.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Radial.lean
~~~

[Primary log](check.log) · [Independent log](replay.log) · [Lean axiom report](lean.log). Use --write on the first program to regenerate the ledger. No optimizer is needed to verify the tabulated functions.
