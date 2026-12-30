# 51, addendum · Fourteen nearly full caps suffice by overlap moments

[Explicit spectral width](README.md) · [Cap definition and deficit, 44](../../cross/stability/README.md) · [Symmetric square and self cost, 42](../../triple/caps/README.md) · [Qualitative version, 48](../../cross/isolation/README.md)

Use exactly the fourteen anchors J of [44 §3](../../cross/stability/README.md#3-fourteen-caps-force-completion), in any common orientation, and the caps $E_U$ of [44 §1](../../cross/stability/README.md#1-a-cap-that-accepts-split-matrices), with the same law-dependent $G=\int g\,d\mu$. Let $L$ be finite and $\Phi_\mu$ the potential in [48 §1](../../cross/isolation/README.md#1-statement).

**Theorem.** In the trace-four shape problem,
$$
 \max_{U\in J}|\mu(E_U)-5/16|+\int|\Phi_\mu-L|d\mu\le10^{-100000}
 \quad\Longrightarrow\quad
 L\ge47/50+10^{-100005}d_2(\mu)^4 .
$$
The numerical threshold is very small. The main structural point is that a second-moment bound gives the **exact** limiting intersection fraction $2/5$ for adjacent caps. An integer incidence count then covers almost the whole measure. This route to the crossing needs neither a classification of approximate conditional simplexes nor a numerical rank tolerance.

## 1. Conditional deficits

Write $\epsilon=10^{-100000}$. If $L>c_*+\epsilon$, the global transport estimate of [51 §5](README.md#5-explicit-control-of-unbounded-outliers) proves the conclusion directly. Otherwise $\int|X|^2d\mu\le12$ as there. Fix one cap E with mass h and conditional law $\nu$. Use the notation P, N, K, F, d, $\delta$, g and e of [42 §1](../../triple/caps/README.md#1-a-support-test-on-arbitrary-spectra). Here $\delta=(R-1)p+(R+1)q_0$ is a spectral scalar. In particular
$$
 P_X=\operatorname{Sym}^2 X/\sqrt{12},\qquad
 F-K=C-\langle P_X,P_Y\rangle+\tfrac{52}{75}(d_Xd_Y+\delta_X\delta_Y)\ge0 .
$$
With $z^*=c_*-.14gG$ the cap identity of 44 yields
$$
 \|\mathbb E_\nu P-B_U\|^2+\operatorname{Var}_\nu N+
 \mathbb E_{\nu^2}(F-K)
 \le(1/h-16/5)\mathbb E_\nu z^*+(L-c_*)/h+\epsilon/h^2
 \le 10^4\epsilon . \tag{9}
$$
Indeed replace the constant row price in that identity by $\Phi_\mu$ before averaging. Its extra error divided by h is at most $\epsilon/h^2$. The dropped terms are the cap excess and the nonnegative outside interaction. Here $h>.3$, $|1/h-16/5|\le 12\epsilon$, $|\mathbb E_\nu z^*|\le100$ by $0\le g\le|X|^2$ and the moment bound. The variances exist since the defining inequality of the cap bounds $\|N\|^2$ there by a constant times $1+|X|^2$.

Taking the trace on symmetric tensors in (9) gives
$$
 |2\mathbb E_\nu d+\mathbb E_\nu(p-q_0)^2-3|\le10^{-49990},\qquad
 \operatorname{Var}_\nu d\le10^{-99990}.
$$
Use $\operatorname{tr}(\sqrt{12}P_X)=12+2d+(p-q_0)^2$ and $\operatorname{tr}(\sqrt{12}B_U)=15$. Thus $\bar d=\mathbb E_\nu d\le 2$. On the body $|d-\bar d|\le10^{-3000}$ one has $d\le3$ and $|X|^2\le4+2d\le10$ by the spectral bounds. Outside this body both the probability and the integral of $1+|X|^2$ under $\nu$ are at most $10^{-93980}$ by Chebyshev and the variance bound, using $|d-\bar d|\le10^{3000}|d-\bar d|^2$ there.

## 2. From a diagonal payment to diffuse mass

For X and Y in this body with $|X-Y|\le s\le1$,
$$
 (F-K)(X,Y)\ge e_X-10^6 s,\qquad
 e_X=\tfrac{104}{75}((R+1)p+(R-1)q_0)^2. \tag{10}
$$
Here is a one-sided proof including singular spectra. The operator norms of both matrices are at most 8. The eigenvalues of $XY$ are within $16s$ of the nonnegative spectrum of $X^2$ by the normal resolvent bound. Each root z therefore satisfies $|z|-\Re z\le32s$. Their mean modulus differs from $\tau(X^2)$ by at most $48s$ and is at most 64. The mean squared modulus is bounded below by $\tau((XY)^2)$, which changes from $\tau(X^4)$ by at most $2\cdot64\cdot16s$. These give a loss below $10^4s$ for C. Also $\|P_X\|\le64$ and $\|P_X-P_Y\|\le32s$ by restricting the tensor products. The parameters R, p and $q_0$ change by at most $2s$ by Weyl, each bounded by 4. Thus d and $\delta$ change by less than $100s$ with values in $[0,3]$. Together with the exact identity $(F-K)(X,X)=e_X$ from 42 this proves (10).

Take $s=10^{-4810}$ and retain the bad part of this body where $e_X>10^{-4800}$. Partition the Euclidean ball by cubes of side $s/4$ in sixteen orthonormal Hermitian coordinates. At most $(40/s)^{16}\le10^{77100}$ cubes meet the ball of radius four. Within each such bad piece (10) gives $F-K\ge10^{-4800}/2$. By Cauchy the square of their total probability is at most
$$
 10^{77100}\cdot 2\cdot10^{4800}\cdot10^4\epsilon<10^{-18000}.
$$
Independence is essential here. This analytical cover requires no enumeration.

On the remaining body $p\le10^{-2400}$ and $q_0\le10^{-1200}$ since $R-1\ge q_0$. Thus $\mathbb E_\nu(p-q_0)^2\le10^{-2398}$ including the discarded mass by its preceding moment bounds. The trace identity forces $|R^2-5/2|\le10^{-2397}$ on the remaining body since $R^2=1+d-pq_0$. In particular $R-1\ge1/2$, improving $q_0\le2\cdot10^{-2400}$. For the balanced projection $X_0=I+\sqrt{5/2}V$ using any **one** measurable choice of the sign groups for all caps, this gives $|X-X_0|\le10^{-2396}$ there. Consequently
$$
 \mathbb E_\nu\min(1,|X-X_0|^2)\le10^{-4700},\qquad
 \|\mathbb E_\nu P_{X_0}-B_U\|\le10^{-2390}. \tag{11}
$$
The second estimate uses the tensor difference bound above, and $\|P_X\|\le4|X|^2$ outside the retained body.

## 3. Sharp overlap and almost full coverage

For any anchor W put $m_W=\tau(VW)$ and $u=\tau(UW)$. By (11),
$$
 |\mathbb E_\nu m_W+.6u|\le10^{-2385},\qquad
 \mathbb E_\nu m_W^2\le.16+.2u^2+10^{-2385}. \tag{12}
$$
To check this, use the tensors $L_V,S_V$ of [44 §2](../../cross/stability/README.md#2-limit-of-a-nearly-full-cap). Multiply (11) by $\sqrt{12}$ to compare
$$
 \sqrt{5/2}\,L_{\mathbb E_\nu V+.6U}+
 (5/2)(\mathbb E_\nu S_V-.16I-.2S_U)
$$
to zero. These terms are orthogonal by the symmetric tensor trace identity. Pair with $L_W$ and $S_W$ respectively, using $\operatorname{tr}(L_W L_V)=24m_W$, $\operatorname{tr}(S_W S_V)\ge12m_W^2-2$, $\operatorname{tr}S_W=2$. W and U lie in one star, so their last inequality is an equality. This proves (12). At $W=U$ it gives $\mathbb E_\nu(m_U+.6)^2\le10^{-2380}$.

For opposite anchors $u=-.6$, $m_U+m_W\ge-\sqrt{.8}$, so the intersection mass is at most $10^{-2370}$ by the two conditional square errors. For adjacent anchors $u=.2$, (12) gives
$$
 \int_{E_U}(m_W-.2)^2d\mu \le h(.256+10^{-2380}).
$$
But on the intersection $(m_W-.2)^2\ge .64-2|m_W+.6|$. The integral of the absolute error over $E_W$ is at most $10^{-1190}$ by Cauchy. Thus
$$
 \mu(E_U\cap E_W)\le(2/5)h+10^{-1185}\le1/8+10^{-1180}.
$$
This bound becomes sharp at D. Its center $.2$ is the other possible value of $m_W$ inside the limiting cap.

Let n count how many of the fourteen caps contain X. Since $(n-4)(n-5)\ge0$ for integers, with value 20 at zero,
$$
 20\mu(n=0)\le\mathbb E[n(n-1)]-8\mathbb E n+20
 \le120(1/8+10^{-1180})+62\cdot10^{-2370}
 -8\cdot14(5/16-\epsilon)+20 .
$$
There are 60 unordered adjacent pairs and 31 opposites in J, removing an opposite pair from the original sixteen. Constant terms cancel exactly. The uncovered probability is below $10^{-1170}$. Summing (11) over the caps gives $b_{I_-},b_{I_+}\le10^{-1170}+14\cdot10^{-4700}<10^{-1024}$. Apply the [spectral theorem of Report 51](README.md#1-uniform-isolation-with-numbers).

The overlap estimate is sharp only in its leading constant. This proof gives explicit widths in both alternatives of Report 48. It gives no reason that an arbitrary stationary contender must nearly fill fourteen caps. The finite sign counts and scalar margins are checked in [check.py](check.py) and [replay.py](replay.py), with selected scalar implications in [Width.lean](Width.lean).
