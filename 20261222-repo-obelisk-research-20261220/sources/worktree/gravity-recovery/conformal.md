# What nine null directions determine

The vacuum differences used in Obelisk determine six coefficients **on each connected lattice of steps**. A single spacing leaves those lattices independent. Testing one continuous function at spacings tending to zero gives a single six-parameter solution on any connected open chart. Quadratic dependence follows from the equations.

This is a paper proof. The starting point is [`NullVacuum.lean`, lines 97–173](../../obelisk-v6/core/ObeliskV6/Bridges/NullVacuum.lean#L97-L173) on main `a1c9250` (unchanged from `20f8daf`). Its Lean theorem `vacuum_iff` takes a quadratic as input. The question about constancy of its Hessian appears in [`OPEN.md`, lines 1748–1759](../../obelisk-v6/OPEN.md#L1748-L1759).

## The equations

Write $v=(t,x,y,z)$, $\eta=\operatorname{diag}(1,-1,-1,-1)$ and $q(v)=v^\top\eta v$. In the source order, the nine vectors $n_i$ are

$$
(1,\pm1,0,0),\quad (1,0,\pm1,0),\quad (1,0,0,\pm1),\quad
(5,3,4,0),\quad(5,0,3,4),\quad(5,4,0,3).
$$

All have $q(n_i)=0$. For a spacing $h>0$, require

$$
f(v+hn_i)-2f(v)+f(v-hn_i)=0 \qquad (1\le i\le 9). \tag{1}
$$

**Algebraic lemma.** If a symmetric matrix $H$ satisfies $n_i^\top Hn_i=0$ for all nine directions, then $H=H_{00}\eta$. Adding and subtracting each of the first three pairs gives $H_{0j}=0$ and $H_{jj}=-H_{00}$ for spatial indices $j$. The last three tests now give $24H_{12}=24H_{23}=24H_{13}=0$. This proves the lemma over both $\mathbb Q$ and $\mathbb R$. Nine directions are minimal for unrestricted quadratic tests. The space of symmetric forms has dimension ten, and each null direction supplies at most one linear constraint. Eight tests leave a kernel of dimension at least two, including a form independent of $\eta$.

## Theorem 1. One spacing

Take $F=\mathbb Q$ or $\mathbb R$, $h\in F$ positive, and $f$ valued in $F$. On the whole of $F^4$, or any union of complete cosets of $hD_4$, the solutions of (1) are exactly the functions given independently on each coset by

$$
f(v)=a+b^\top v+\tfrac{c}{2}q(v),\qquad
D_4=\{m\in\mathbb Z^4:\textstyle\sum_j m_j\text{ is even}\}. \tag{2}
$$

**Proof.** All nine integer vectors have even coordinate sum. The matrix $B=[n_1\ n_2\ n_3\ n_5]$ has determinant $-2$, so its columns generate the entire index-two lattice $D_4$. On a coset through $v_0$, write $v=v_0+hBm$. For each coordinate of $m\in\mathbb Z^4$, (1) makes the first difference constant along that coordinate. Repeated use of $u(k)=(1-k)u(0)+ku(1)$ expresses the function as a polynomial in $m$ of degree at most one in each coordinate, fixed by its sixteen values on $\{0,1\}^4$. Changing coordinates gives a polynomial $P(v)$ of total degree at most four.

Each difference of $P$ vanishes identically as a polynomial. Indeed it vanishes on the whole coset, and a polynomial vanishing on $\mathbb Z^4$ is zero by applying the univariate root bound one variable at a time. For degree $d\ge2$ and highest homogeneous part $P_d$, the degree-$(d-2)$ term of the $i$th difference is

$$
h^2 n_i^\top (\operatorname{Hess}P_d)n_i.
$$

The lemma forces $\operatorname{Hess}P_d=C(v)\eta$. For each $j$ choose $i\ne j$. Commuting polynomial derivatives gives

$$
\eta_{ii}\,\partial_j C=\partial_j\partial_i^2P_d
=\partial_i(\partial_i\partial_jP_d)=0.
$$

Thus $C$ is constant. For $d>2$ its positive homogeneous degree forces $C=0$, contradicting $P_d\ne0$ since a polynomial with zero Hessian is affine. For $d=2$ the result is (2). Lower degrees already have that form. Conversely each difference in (2) equals $ch^2q(n_i)=0$, and no step connects different cosets. Polynomial uniqueness on a coset gives uniqueness of the coefficients. $\square$

**A fixed-scale counterexample.** At $h=1$, the smooth positive real function $2+\cos(2\pi t)$ solves (1) by periodicity. It cannot be a global quadratic since it is bounded and nonconstant on the time axis. For the exact rational predicate in Lean, take $2+\mathbf 1_{\{t\in\mathbb Z\}}$. Even on $\mathbb Z^4$ alone, the even and odd cosets can take different constant values.

## Theorem 2. Refinement

**Rational domain.** Suppose one function on $\mathbb Q^4$ satisfies (1) at all spacings $h=1/m!$, $m\ge1$. The lattices $(1/m!)D_4$ are nested and exhaust $\mathbb Q^4$. Given a common denominator $d$, choose $m$ with $2d\mid m!$. The coefficients on these lattices agree by uniqueness on $D_4$. Thus one formula (2) holds everywhere, without a regularity assumption.

**Real domain.** Let $U\subseteq\mathbb R^4$ be nonempty, open and connected. Assume $f:U\to\mathbb R$ is continuous and satisfies (1) for a common sequence $h_r\to0^+$ whenever the three points lie in $U$. Then one formula (2) holds throughout $U$.

**Proof.** Work in any open box in the coordinates given by $B$ whose image lies in $U$. On a closed segment in that box parallel to any column of $B$, use its coordinate $s\in[0,L]$, $L>0$, and let $u$ denote the restricted function. Put $N_r=\lfloor L/h_r\rfloor$. For large $r$ and $0\le k\le N_r$, the recurrence gives

$$
u(kh_r)=u(0)+\frac{k}{N_r}\bigl(u(N_r h_r)-u(0)\bigr).
$$

Taking $k=\lfloor s/h_r\rfloor$ and passing to the limit gives affine interpolation at every $s$. Thus $f$ is separately affine in the box. Interpolation at two distinct interior points of each coordinate interval makes $f$ a polynomial there. Now divide (1) by $h_r^2$ and take the limit at each interior point. The lemma and the commuting derivative calculation give a constant Hessian $c\eta$ on the box. Local quadratics agree on overlapping boxes by polynomial uniqueness, so connectedness gives one set of coefficients. The converse follows directly from (2). $\square$

On a complete coset, strict positivity already forces a constant there. The lines parallel to $2h e_0$ and $2h e_1$ force $c=0$ by opposite signs of the quadratic term. The two directions along each coordinate axis then force $b=0$. Nonconstant positive solutions on open patches remain possible.

## Corollary. Convergent grids

Let $G_r=(v_r+h_rD_4)\cap U$ with arbitrary offsets and $h_r\to0^+$. Let $f_r$ on $G_r$ converge locally uniformly on grid points to a continuous $f$ on $U$. Suppose the absolute residual in (1) is $o(h_r^2)$ uniformly on each compact subset for all nine directions. Then $f$ again has form (2).

**Proof.** For a closed segment $v+[0,L]n_i$ in $U$, choose grid starts approaching $v$ and follow $N_r=\lfloor L/h_r\rfloor$ steps along $n_i$. A compact neighborhood inside $U$ contains these paths for large $r$. Subtract the line through the two endpoint values, giving errors $e_0=e_{N_r}=0$ with $|\Delta^2 e_k|\le\epsilon_r h_r^2$, $\epsilon_r\to0$. The sequences

$$
\pm e_k-\tfrac12\epsilon_r h_r^2 k(N_r-k)
$$

are convex with zero endpoints, hence nonpositive. The error is at most $\epsilon_r L^2/8$. Passing to the limit gives exact affine interpolation on every such segment in all nine directions. The local polynomial argument above applies. The residual scale is sharp. Sampling $f=1+t^2$ gives residual $2h_r^2(n_i^0)^2$ and violates (2). $\square$

## Curvature and the missing tidal field

Adopt the additional metric choice $g=f^{-2}\eta$ on a real patch with $f>0$. Use the curvature convention $R_{bd}=g^{ac}R_{abcd}$ with $R_{kk}=2\partial_k^2 f/f$ for constant null $k$, as in [`NonlinearEquilibrium.lean`, lines 13–37](../../obelisk-v6/ObeliskV6/Analysis/NonlinearEquilibrium.lean#L13-L37). Under this rescaling of flat space, the Weyl tensor vanishes and the Schouten tensor is

$$
P_{ab}=\frac{\partial_a\partial_b f}{f}
-\frac{\eta^{ij}\partial_i f\,\partial_j f}{2 f^2}\eta_{ab}.
$$

These are the classical [conformal transformation formulas, §5.2.2, equations (5.6b) and (5.10)](https://doi.org/10.1017/9781009291347.007). Substituting (2) gives $2P=K g$ with

$$
K=2cf-\eta^{ij}\partial_i f\,\partial_j f=2ac-b^\top\eta^{-1}b,
\qquad R_{abcd}=K(g_{ac}g_{bd}-g_{ad}g_{bc}).
$$

Consequently $R_{ab}=3Kg_{ab}$ and $G_{ab}+3K g_{ab}=0$. The equations leave $K$ free. For a unit timelike observer $u$, the tidal tensor $R_{abcd}u^bu^d=K(g_{ac}-u_a u_c)$ acts isotropically in the observer’s rest space. Its trace-free part is zero. Direction-dependent vacuum tides require curvature outside this conformally flat class. The proof starts with the vacuum difference law. Deriving that law from cells, or coupling it to independently specified matter, remains a separate task.
