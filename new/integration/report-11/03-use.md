# 03 · A degree-ten test for all four-saving transitions

The general sign formula of Chapter 02 can be very large. The same functional on **four matrices of order ten** resolves an infinite subfamily. This also tests the interpretation of the four-center answer in Chapter 01. The degree here concerns the auxiliary coordinate of the half tree. The breakpoint itself can have higher degree.

## Theorem 3

Write
$$
 q=1-p,\quad r=\lceil1/q\rceil,\quad M=r-2,\quad v=1/q-(r-1)
$$
for $1/2<p<1$, so $M\ge1$ and $0<v\le1$. The minimum number of cases needed to save four dimensions is either $4(r-1)+1$ or $4(r-1)+2$. Use the smaller answer exactly in the following cases.

* $v\le2/3$.
* $2/3<v\le4/5$ and the sign sum (4) below is positive.

Above $4/5$ the answer is always the larger one. At the smaller edge count only a single tree can work. In the difficult interval any hub saving $s\ge2$ would need $d=(r-1)s+1$ and hence $v\le1/s$, impossible. So the four hubs are single savers with degree $r$. The branching three-neighbor obstruction of [Report 10 §05](../report-10/05-stars.md) excludes that diagram above $2/3$ and realizes it below or at $2/3$. The path contains the forbidden triple above $4/5$ by restriction to consecutive hubs. The larger count always works by two copies of Report 10's paired construction.

### The small sign sum

All quantities in this section use the following **rescaled** variables. Let $b=\sqrt p,\ d=1/(1+b),\ U=\sqrt q\,d$. For an indeterminate $x$ set
$$
 w=1-v-x^2,\quad L=M-w,\quad
 A=M+v-d-Ux,\quad C=1+v-d.
$$
Form
$$
\begin{aligned}
 a&=C^2-LU^2,& b_3&=-4((x+U)C+LU),\\
 c&=2AC+4w(x+U)^2-4L(v+w),&
 b_1&=-4A(x+U),\qquad e=A^2,\\
 I&=12ae-3b_3b_1w+c^2,\\
 J&=72ace+9b_3cb_1w-27ab_1^2w-27b_3^2ew-2c^3,\\
 D(x)&=(4I^3-J^2)/(27\cdot256 A^2 L^2).
\end{aligned}
$$
The division is exact as polynomials. Direct expansion in the five indeterminates $x,M,v,d,U$ gives degree ten in $x$ and leading coefficient
$$
 16U^2\left((M+2v-2d+1)^2-2U^2(M+1)\right)>0 .
$$
[The ring check](four.py) verifies the identity before substitution. Positivity follows from $2v-2d+1>1$ and $U^2<1/8$. Take the companion matrix $T$ of $D$ with the usual monic normalization. Define
$$
 H_h=\big(\operatorname{Tr}(T^{i+j}h(T))\big)_{i,j=0}^{9},\qquad
 \boxed{\displaystyle\quad
 \sum_{h\in\{1,x,1-v-x^2,x(1-v-x^2)\}}\mathcal S(H_h)>0 .
 \quad}\tag{4}
$$
Here $\mathcal S$ is (3) of Chapter 02 with constant characteristic coefficients. Equivalently it is the number of positive eigenvalues minus the number of negative ones. At each distinct real root the weight in the sum is $(1+\operatorname{sgn} x)(1+\operatorname{sgn}(1-v-x^2))$. By the trace-form proof even a root of multiplicity greater than one is counted exactly once with this weight. This is precisely a test for a zero in $[0,\sqrt{1-v}]$.

### Proof of the degree-ten test

Compress the private banks as in Report 10 and use Chapter 01's reflection lemma. Each middle hub retains two dimensions and needs squared norm $1-(r-2)q$ on its surviving private leaf. At the end hubs the remaining private demand is $1-(r-1)q=vq$. Thus in $Z$ the two column demands of $F$ are $p,1-Mq$ respectively. Normalize the private row as before. Divide the residual matrix and the private row by $\sqrt q$. Saturating the two available diagonal budgets and bounding the phases now gives
$$
 S_0=\begin{pmatrix}x&\sqrt w\\\sqrt w&z_0\end{pmatrix},\qquad
 g_0=(\sqrt v,h_0),\qquad z_0^2+h_0^2=L,\quad x,z_0,h_0\ge0 .
$$
These are dimensionless. After dividing the central inequality by $q$, feasibility requires that for some $0\le x\le\sqrt{1-v}$ and $\eta\ge0$,
$$
 A-2\eta\sqrt w(x+U)+C\eta^2
 \ \le\ 2\eta\sqrt{L(v+(\sqrt w+U\eta/2)^2)} .
$$
The right hand side used the maximizing $(z_0,h_0)$ proportional to $(\sqrt w+U\eta/2,\sqrt v)$. The direction with first coordinate zero is excluded by $C>U\sqrt L$.

**No relaxation gap.** Conversely use that maximizing pair. Even if $S_0$ is indefinite, $S_0^2+g_0^*g_0$ is positive of trace $M+1<1/q$. Set $F=(I-q(S_0^2+g_0^*g_0))^{1/2}$ and $g=\sqrt q\,g_0$. The actual residual is $\sqrt q\,|S_0|$. Replacing $S_0$ by $|S_0|$ leaves the square unchanged and increases its linear term in the eigenvalue test. The two columns of $F$ attain their respective budgets, so this suffices. This step permits testing the polynomial without a separate sign condition on $\det S_0$.

The left hand side of the inequality is strictly positive. Indeed $d<0.56$, $U<0.344$, $0\le x\le\sqrt{1/3}<0.578$, $0.9M<A\le M+0.3$, $C>v+0.44$, so $AC>w(x+U)^2$. Squaring gives exactly
$$
 f_x(\eta)=a\eta^4+b_3\sqrt w\,\eta^3+c\eta^2+b_1\sqrt w\,\eta+e\le0 .
$$
We need three elementary estimates. First $\sqrt a>v+0.28$ since $LU^2\le d^2<0.314$. Next $c<2A\sqrt a$ since
$$
 2A(C-\sqrt a)+4w(x+U)^2
 \le \frac{2(M+0.3)0.314}{2v+0.72}+\frac43(0.922)^2
 <4(M-1/3)v\le4L(v+w).
$$
Finally at $w=0$, $c>-2A\sqrt a$ follows from $2A(C+\sqrt a)>1.8M(2v+0.72)>4Mv$. At this endpoint the quartic is even with no real or repeated root.

Consequently if a nonpositive value occurs, continuity from the $w=0$ end forces a repeated real root for some $x$ in the interval. The leading coefficient is bounded away from zero and $f_x(0)>0$, so a first zero cannot enter from infinity or from $\eta=0$. Conversely if the discriminant vanishes, the repeated root must be real. A repeated nonreal root and its conjugate would make the quartic a positive multiple of the square of a real irreducible quadratic, implying $c\ge2A\sqrt a$. A negative real root suffices as well because both odd coefficients are nonpositive. The quartic discriminant is $(4I^3-J^2)/27$. Its discarded factors are strictly positive. This proves (4), including equality.

### A high-degree limit

Let $v_r$ be the largest $v$ for which the four-saving count $4(r-1)+1$ works. This is a genuine threshold by monotonicity in bias. Then
$$
 \lim_{r\to\infty} v_r=v_\infty,\qquad
 96v_\infty^3+16v_\infty^2-36v_\infty-27=0,\quad 2/3<v_\infty<4/5 .
$$
In particular the answer does not reduce to a single constant offset for every degree. Put $\eta=\sqrt M\,s$ and divide the unsquared difference by $M$. On compact $s$ sets this converges uniformly for $0\le x\le\sqrt{1-v}$ to
$$
 1+(v+1/2)s^2-2s\sqrt{v+(\sqrt{1-v-x^2}+s/4)^2}.
$$
Large $s$ cannot matter since $C-U\sqrt L$ is uniformly positive in the leading coefficient and the remaining errors grow at most linearly in $s$. The best limiting $x$ is zero. Squaring now tests
$$
 1+(2v-3)s^2-2\sqrt{1-v}\,s^3+v(v+1)s^4\le0 .
$$
The quartic increases strictly in $v$ for $s>0$. At $v=2/3$ it is negative at $s=1$, and its discriminant is $32v(96v^3+16v^2-36v-27)$. Above the indicated cubic root this is positive. Four positive roots are excluded by Descartes and negative ones by the even part, whose quadratic in $s^2$ has negative discriminant there. Below the crossing the discriminant is negative, hence the real pair gives strictly negative values at a positive argument. Uniform convergence on compact sets proves the threshold claim. The limiting offset is about $0.778710$.

### Application to larger numbers of cases

When (4) passes, all sizes of groups from one to four are available at cost $(r-1)s+1$ apiece. Thus $\lfloor4n/(4r-3)\rfloor$ savings are attainable, capped by the usual counting bound. When $v>2/3$ and the test fails, no tree with $s\ge4$ savings can have the minimum edge count $(r-1)s+1$. Such a tree would have only degree-$r$ single savers. It either has a branching vertex with three hub neighbors, or contains a path of four hubs. Restrict by taking the witnessing line on each cut edge to obtain the corresponding forbidden diagram. This avoids inferring optimality of a path for more general degree patterns. [The calculator](price.py) uses these shortcuts before falling back to the exact tree test. The full sign formula of Chapter 02 does not require an extremal-tree conjecture.
