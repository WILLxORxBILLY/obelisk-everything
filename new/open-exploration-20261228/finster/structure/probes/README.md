# 10 · The demicube defeats the lower endpoint

[Earlier 52-atom problem](../../residual/results/Neighbors.md) · [Pair formula](../../range/README.md#a-pair-computation) · [Generator](certify.py) · [Independent replay](replay.py) · [Lean](Switch.lean) · [Axioms](lean.log)

## Exact obstruction for arbitrary measures

Keep the original five Hermitian Clifford generators. A point is $(I+v\cdot\Gamma)/4$ with $|v|\ge1$. The two signs of the eigenvalues $1\pm |v|$ each have multiplicity two before division by four, so the inertia condition holds, including the projection case. Write $a=|v|^2$, $b=|v'|^2$ and
$$
 g(v,v')=\big[(1+v\cdot v')^2-(a-1)(b-1)\big]_+,\quad
 G=\mathbb E g,\quad u=\mathbb E(a-1),\quad q=\frac{4\kappa}{1+4\kappa}.
$$
For independent draws, $256S=4G$, $256T=16(G+u^2)$ by the pair formula. Thus minimizing the multiplier objective is equivalent to minimizing $G+q u^2$.

Use D uniform on $\varepsilon/\sqrt2$ for the sixteen sign vectors with $\prod_{i=1}^5\varepsilon_i=1$. This is one parity half of the five-cube at a smaller radius than the earlier cube. Any two distinct signs differ in two or four coordinates. Their inner products after scaling are $1/2$ or $-3/2$. Thus every off-diagonal g vanishes, since $|1+v\cdot v'|\le3/2=a-1$. This includes the multiple roots. Self pairs give $g=4a=10$.

| Law | $a$ | $G$ | $S$ | $T$ | $256(S+\kappa T)$ |
|---|---:|---:|---:|---:|---:|
| Signed axes W | $2$ | $4/5$ | $1/80$ | $9/80$ | $(16+144\kappa)/5$ |
| Demicube D | $5/2$ | $5/8$ | $5/512$ | $23/128$ | $5/2+46\kappa$ |
| Signed projections P | $1$ | $6/5$ | $3/160$ | $3/40$ | $(24+96\kappa)/5$ |

Subtract W's last entry from D's to obtain $(172\kappa-7)/10$. Thus the unrestricted W interval must lie in **$[7/172,1/6]$**. In particular, at $1/36$ D beats W by $1/1152$ in physical units. This defeats the earlier lower endpoint even within the Clifford span. It leaves the [audited theorem](../../residual/README.md) at $1/8$ intact. The D law is infeasible at W's budget.

## A sharp theorem on 26 directions with no radial cutoff

Allow an arbitrary Borel law on the ten signed coordinate rays and sixteen parity rays just used. Each radius can be any number in $[1,\infty)$, even conditionally distributed on each ray. Allow arbitrary positive trace factors with mean trace one. In fact the direction restriction need apply only to positive-trace points.

| $\kappa$ | All minimizers on this class |
|---|---|
| $[5/124,7/172)$ | D |
| $7/172$ | D or W separately |
| $(7/172,1/6)$ | W |
| $1/6$ | W or a centered isotropic projection law |
| $(1/6,\infty)$ | Centered isotropic projection laws |

Every minimizer has trace one almost surely. Here centered isotropic means $\mathbb E v=0$ and $\mathbb E vv^t=I_5/5$ at radius one. Consequently the exact W interval on these rays is $[7/172,1/6]$. The lower D guarantee $5/124$ is sufficient. The interval for arbitrary admissible measures could be smaller. In particular the claim about projections beyond $5/4$ here is restricted to these directions.

**Why these features?** The comparison algebra gives five anticommuting generators. On the five axes the nonconstant functions separate into the five signed coordinates and four independent centered axis indicators. On the even sign vectors the five individual signs and ten pair products form the fifteen nonconstant characters. Their orthogonality follows by toggling one included and one excluded sign in each nonconstant product. These two finite bases give the angular Gram blocks below. The five individual signs can couple to the signed coordinates, whereas the other two blocks can be treated separately. This choice of features makes a low-degree radial certificate possible. The choice of multiplier and objective remains supplied.

### Two rational kernel certificates

We prove $G+q u^2\ge A=5/8+9q/4$ at $q=7/50,5/36$, respectively $\kappa=7/172,5/124$. First use trace one. A point is $\sqrt h\,d/x$ in vector coordinates with $d$ a unit direction. Use $h=2$ for axes, $h=5/2$ for parity rays and $0<x\le\sqrt h$. Use $k,e,y$ for the second point. With $o=\sqrt{hk}\,d\cdot e$,
$$
 x^2y^2g=[H]_+,\qquad H=kx^2+hy^2+2oxy-hk+o^2.
$$
Set $L=A x^2y^2-q(h-x^2)(k-y^2)$. Our kernel K consists of L and angular terms. For $z=x-1$, take radial functions $(f,g_2,t)$ with constants $(1,1,0)$ and these coefficients of $z,z^2,z^3$. All decimals are exact rationals.

| Family | Function | Linear | Quadratic | Cubic |
|---|---|---:|---:|---:|
| axis | $f$ | 1 | −0.06664 | −0.20158 |
| axis | $g_2$ | 0.575 | −1.53783 | −1.12509 |
| axis | $t$ | −1.32215 | −0.88895 | 0.34357 |
| parity | $f$ | $1+(1+12q)/5$ | 0.77189 at $7/50$, 0.769 at $5/36$ | −0.03393 |
| parity | $g_2$ | $1-(1+12q)/5$ | −1.42715 | −1.11723 |
| parity | $t$ | 1.02418 | 0.90463 | 0.14711 |

A prime indicates the second point's radial functions. Let $M=ff'+tt'$, $N=g_2g_2'$ and $R=(82M+135(ft'-tf'))/100$, with the axis always first in a mixed pair. The following eight cases exhaust all ordered pairs by symmetry.

| ID | Pair | $o$ | $K-L$ |
|---:|---|---:|---|
| 0 | identical direction axes | $2$ | $4M+16N/5$ |
| 1 | opposite axes | $-2$ | $-4M+16N/5$ |
| 2 | different axes | 0 | $-4N/5$ |
| 3 | parity, Hamming 0 | $5/2$ | $25M/8+25N/4$ |
| 4 | parity, Hamming 2 | $1/2$ | $5M/8-5N/4$ |
| 5 | parity, Hamming 4 | $-3/2$ | $-15M/8+5N/4$ |
| 6,7 | axis and parity | $\pm1$ | $\pm R$ |

**Positivity.** Use the weight $1/x^2$ with respect to the given law. Each axis contributes $g_2$ times its indicator vector minus the uniform vector, with the same factor $g_2$ on both. Each parity point contributes $g_2$ times the ten pair products. Their separate squared norms after integration with coefficients 4 and $5/8$ give the N terms above. Indeed the dot product of two pair-product vectors is $((\varepsilon\cdot\varepsilon')^2-5)/2$. In each coordinate, integrate $(f,t)$ against signed axis membership, giving $(X,Y)$, and separately against the parity sign, giving $(Z,W')$. The rest of the double integral in this coordinate is
$$
 4(X^2+Y^2)+\tfrac58(Z^2+W'^2)
 +2[82(XZ+YW')+135(XW'-YZ)]/100.
$$
Completing both squares leaves $51(Z^2+W'^2)/40000$. This proves positivity. The use of two radial functions here allows a nonconstant relative angle in the shared five-coordinate block.

**Pair inequality.** For $q=7/50$ use $\eta=1/1000$ and call IDs 0–5 contacts. For $q=5/36$ use $\eta=1/10000$ and call only IDs 3–5 contacts. Write $E=(x-1)^2+(y-1)^2$ on contacts and $E=1$ otherwise. The exact certificates prove
$$
 [H]_+\ \ge\ K+\eta E
$$
on the full closed rectangles, even allowing $x=0$ or $y=0$. Details and coverage checks follow below. Divide by $x^2y^2$ and integrate. The L term gives $A-q u^2$. At positive multiplier finite cost implies $u<\infty$, ensuring integrable weighted features. Equivalently one can truncate the radii and pass to the limit on nonnegative terms. This proves the bound including a strictly positive reserve away from the contact set.

At equality no mixed pair has positive probability and $x=1$ almost surely. At $5/36$ even axis-axis pairs are excluded. At each remaining fixed contact radius only identical directions contribute to G. Cauchy on atom masses then forces uniform weights. Conversely the table of costs checks equality.

### The upper switch and arbitrary trace

Let $m=1+u$. Removing the positive part gives
$$
 G\ge1+2|\mathbb E v|^2+\operatorname{tr}((\mathbb E vv^t)^2)-u^2
 \ge1+m^2/5-u^2.
$$
Hence when $0\le u\le1$, $G+2u^2/5\ge6/5+2u(1-u)/5$. When $u\ge1$ the $7/50$ bound instead gives $G+2u^2/5\ge47/50+13u^2/50\ge6/5$. At $u=1$ only W survives the lower-switch equality. At $u=0$ the radius is one and both moment equalities are necessary and sufficient. Increasing q further forces $u=0$. Interpolation in q gives all table entries, with equality at an interior point forcing equality at both ends.

For the trace extension write $\tau$ for physical trace. Restrict to bounded positive-trace points bounded away from trace zero without renormalization. Scale each to trace one and weight by $\tau^2$ since the pair cost is quadratic separately. The lower bound for a probability law is multiplied by the square of the resulting total mass. Other pairs have nonnegative cost. By increasing truncations the multiplier is at least $(\int\tau_+^2)^2\ge1$. Equality forces $\tau=1$ almost surely by the equality conditions in Jensen and the mean constraint. This also covers unbounded radii and requires no feature integrability assumption on a putative minimizer.

### One more neighboring obstruction

Within the 26 directions the demicube itself eventually loses. Add a small mass at an axis of squared radius $b=7/2+\sqrt6$. The two unclipped cross discriminants are $5/2-b\pm\sqrt{2b}$, both nonpositive. The derivative of $G+q u^2$ is $2[-5/8+(3q/2)(b-5/2)]$. Hence D loses when $q<(\sqrt6-1)/12$, or $\kappa<(\sqrt6-1)/(4(13-\sqrt6))$. Together with the certified neighbor this brackets the lower D switch on these directions. The one-point test alone does not prove its sharpness.

## Exact replay

[Generator](certify.py) · [Switch ledger](ledger.csv) · [Neighbor ledger](neighbor.csv) · [Generator logs](certify.log) and [neighbor](neighbor.log) · [Independent verifier](replay.py) · [Replay logs](replay.log) and [neighbor](check-neighbor.log).

The generator covers $[0,X]\times[0,Y]$ using upper endpoints 1.41422 or 1.58114 according to direction type. Both endpoints are rational and checked by squaring. Each digit of the path halves both coordinates, with the low bit choosing the x half and high bit choosing the y half. All rectangles are closed. The methods H and zero certify the corresponding branch minus $K+\eta E$. The slope method uses $\lambda H$ where $\lambda=x+y-2+17/40$ on ID 2 and $\lambda=x+y-2+(1+12q)/6$ on ID 4, checking $0\le\lambda\le1$ throughout its box. These are all bicubic polynomials. Nonnegative tensor Bernstein coefficients suffice since the basis functions are nonnegative and sum to one. The generator changes basis by expanding each monomial of degree i using coefficients $\binom{k}{i}/\binom{3}{i}$ at indices k, then bisects by de Casteljau averaging. Factors of eight per split axis clear denominators. A depth limit with an unproved box raises an error.

The local method is used only inside $|x-1|,|y-1|\le r=1/4096$ on contacts. Use the slope branch at IDs 2 and 4, zero at 5 and H elsewhere. The constant and both linear terms vanish exactly. The smaller pure quadratic coefficient minus half the absolute mixed coefficient bounds the quadratic part below after multiplication by E. Charge every term of total degree $n>2$ its absolute coefficient times $r^{n-2}E$. The recorded rational reserves after all charges are positive.

The separate standard-library verifier checks prefix-freeness and exact sum of areas equal to one for each relation. It constructs representative pairs from the signs, evaluates each polynomial directly on four equally spaced nodes per axis, and reconstructs its control coefficients by exact interpolation. Four distinct nodes suffice by the degree bound. For local tests it recovers shifted power coefficients. It uses neither SymPy nor the generating recurrence. All 2,309 switch rectangles and 4,514 neighbor rectangles passed.

Run from this directory with Python 3.12, SymPy 1.14 for generation only, and Lean 4.36 with matching Mathlib. All commands exited zero. The Lean file checks scalar and rotation identities, one subdivision identity, and the upper-switch implication. The two polynomial traversals and measure proof are outside Lean.

    python3 -B certify.py
    python3 -B certify.py --neighbor
    python3 -B replay.py
    python3 -B replay.py --neighbor
    lean -j1 Switch.lean
