# 138 · Two occupied cells, a reversed bound and one missing value

[FOURTEEN][four] · [pinned C source][bulk] · [edge lemmas][edge] · [ordered spectrum](../../geometry/README.md) · [trace reduction](../../bridge/slice/Audit.md) · [previous endpoint audit](../../closure20/audit/README.md) · [certificate](certificate.csv) · [Lean](Sides.lean)

**Result.** A side-condition pad in [the new cell procedure][side] points the wrong way on an active minimizing corner of an accepted leaf at each new endpoint. I prove the entire two leaves independently with substantial room and exhibit an actual matrix pair strictly inside each. Separately, the two-endpoint estimate in [kind 7][kind] misses a possible interior value even for the actual new kernels. I give the exact repair. These findings delimit what that code establishes. Neither yields a cheaper population. This report alone certifies no full endpoint.

## The active defect

Use the [normalized variables](../../geometry/README.md). Each point is $M=wI/2+X$ with $\operatorname{tr}X=0,\operatorname{tr}X^2=1$. Order its two positive and two negative magnitudes separately, padding zeros, as $a_1\ge a_2,\ b_1\ge b_2$. Set $m_i=a_i b_i,\ m=m_2,\ d=(a_1-a_2-b_1+b_2)/2$. Then
$$
 m_1=(1-w^2)/2-d^2-m,\quad
 \xi=m_1-m+wd,\qquad
 g=\xi^2-d^2+2d^4.
$$
In the ordered coordinates $h\ge z\ge |d|$, $h^2+z^2+d^2=1,\ \xi=hz$. Thus
$g=(z^2-d^2)(h^2-d^2)\ge0$.
Also $|w-2d|\le h-z+|d|\le h$ proves the second edge $1-(w-2d)^2-2d^2\ge0$. The two tip constraints are $\xi\pm c d\ge0$ if $0\le c$ and $c^2\le1-2d^2$ throughout the box, or take $c=0$ using $\xi\ge0$. Select a downward bound for $c$. The diagonal Hessians in $(w,m,d)$ are respectively
$$
 (2(d-w)^2-2\xi,\ 8,\ 2(w-2d)^2-4\xi-2+24d^2),
 \quad (-2,0,-12),\quad(-1,0,-2).
$$
These signs agree with the formal side charges in the C code, provided every upper bound on the **negative** diagonal is valid on the full interpolation box.

For a fixed $\eta\ge0$, the slack minus $\eta g$ minorizes the slack on physical points. At the corners used to bound this auxiliary polynomial, $g$ can be negative. The upper bound required for the subtraction cannot generally be $g(1+10^{-14})+10^{-16}$. Even in exact arithmetic that expression is too small when $g<-1/100$.

[observe.py](observe.py) instruments the source at the first root pair, keeping the original branch choices. The monitor records a minimizing corner when side 4 lifts the plain test to tolerance, and emits the record only on plain acceptance. Both cases have family $-1$, kind 3, positive pole. The recorded numbers are exact binary64 values written in hexadecimal. The sign defects follow by rational evaluation. Each row uses $g_{\rm used}$ from the actual C operation.

| $\kappa$ | depth | cell calls to hit | corner | exact $g$ | $g-g_{\rm used}$ | independently proved full-leaf gap exceeds |
|---|---:|---:|---:|---:|---:|---:|
| [23/200](23_200.hex) | 11 | 57 | 91 | $-1412375/67108864$ | $2^{-53}$ | $0.0012166$ |
| [3/20](3_20.hex) | 13 | 189 | 64 | $-19213/1048576$ | $3\cdot2^{-55}$ | $0.0003266$ |

The defect in that subtraction is exactly $\eta(g-g_{\rm used})$, below $2\cdot10^{-17}$ here. It is far smaller than the final margins. The C test does not establish a directed bound by that pad alone. The monitor stops after collecting evidence. It does not certify an entire root pair or assert failure of the final tolerance test.

## A complete replacement on those two boxes

For $MM'$ let $S=\sum|\lambda_i|$, $t=\sum\lambda_i$, and write $E_j,e_j$ for elementary symmetric functions on absolute and signed or complex eigenvalues respectively. The **pair price** here is
$$
 L_\kappa=\sum|\lambda_i|^2+(\kappa-1/4)S^2.
$$
Use the eight original coefficients $A,B,C,D,E,F,G,R$ in [the pinned kernels][dir] and put $H=A-B+C$. Up to the last $R$ contribution, the kernel equals
$$
 A(t^3-2te_2+e_3)+B(te_2-e_3)+Ce_3+D(t^2-e_2)+Ee_2+F(t-ww')+G .
$$
The $R$ contribution is at most $|R|J$ by Cauchy and arithmetic-geometric mean, where $J=(\xi^2+d^2-d^4+{\xi'}^2+{d'}^2-{d'}^4)/2$. Hold this upper bound fixed in the pole interpolation.

Pair like-sign or conjugate roots as in [Report 61A](../../bridge/slice/Audit.md), using a limit for singular points. Write $p\ge u$ for the products, $a,b$ for the pair sums of sizes and $\alpha,\beta$ for signed sums. Then $0\le p\le S^2/4$, $a+b=S$ and $|\alpha|\le a,|\beta|\le b$. The chord between $t=\pm S$ of the polynomial kernel, evaluated at $t$, exceeds its actual value by
$$
 (D+At)X_0+(D+E+Bt)Y_0-H(p-u)(a\beta-b\alpha)/S
$$
where $X_0=a^2+b^2-\alpha^2-\beta^2\ge0$ and $Y_0=ab-\alpha\beta\ge|a\beta-b\alpha|$. This follows by substitution, with $Y_0^2-(a\beta-b\alpha)^2=(a^2-\alpha^2)(b^2-\beta^2)$. Here $S>0$. Both signs $s=\pm1$ have certified
$$
 H>0,\quad D+sAS>0,\quad D+E+sBS-HS/4>0,\quad
 P_s=2-s(2A-B)S+E-D>0.
$$
Consequently the chord dominates the kernel. Maclaurin gives $0\le E_2\le3S^2/8$ and $0\le E_3\le S^3/16$. For each pole and each $r=\pm1$ we bound below
$$
 (3/4+\kappa)S^2-sAS^3-DS^2-F(sS-ww')-G
 -P_s\,3S^2/8-\mathbf1_{s>0}HS^3/16-rRJ-\eta g .
$$
The lesser over $r$ charges $|R|J$. The multiplier $\eta$ is the exact positive dyadic from the fifth entry in the first line of the leaf record. No other C multiplier, corner value, derivative or root estimate enters the proof.

**Rounding and coverage.** The second line gives seven pairs of closed endpoints for $(w,m,d,w',m',d',S)$. Substitute each midpoint plus half-width times a variable in $[-1,1]$. [check.py](check.py) builds every polynomial over the rationals, with kernel entries $a+b\sqrt2$ converted by taking $\lfloor 10^{50}\sqrt2\rfloor/10^{50}$ then flooring to a $10^{-18}$ grid. It checks $|b|<10^{20}$, at most 64 features per form, and nonnegative exponents. Thus entry error is below $2\cdot10^{-18}$. On physical points $0\le 2\xi\le1$ and $w,|d|\le1$, so each feature has magnitude at most one. Each form loses less than $10^{-14}$. Since $S\le1/4$ and $0\le J\le2$, summing the absolute coefficient weights costs less than $10^{-11}$ per tested polynomial, including the auxiliary sign tests. Error is charged at the physical evaluation, never by asserting that every extrapolated corner is physical.

Take all terms with every exponent at most one. This multiaffine polynomial attains its minimum at a corner. Evaluate it on **all 128 signs** by the exact sum and difference transform. Every other term of coefficient $c$ contributes at least $\min(0,c)$ for all even exponents and $-|c|$ otherwise. This proves a whole-box bound for the rational approximant. [certificate.csv](certificate.csv) floors those bounds in units of $10^{-9}$ before the error debit. [replay.py](replay.py) independently parses the hex integers, reverses and reflects the coordinate basis, uses a continued-fraction approximation of $\sqrt2$ and rounding to nearest at $10^{-19}$, contracts the opposite matrix side, and directly sums each corner. All displayed floors agree. The two implementations use the same exact polynomial library.

**Nonvacuity.** [witness.py](witness.py) gives two explicit interior pairs. Each spectrum comes from $a_i-b_i=w\pm d,\ a_i b_i=m_i$. It conjugates the second by three rational plane rotations. For the resulting characteristic polynomial with coefficients $1,-e_1,e_2,-e_3,Z$, take
$$
 q=Z/p,\qquad \alpha=(pe_1-e_3)/(p-q),\qquad \beta=e_1-\alpha .
$$
The test brackets a sign change of $p+q+\alpha\beta-e_2$, checks $p>q>0$, $\alpha^2<4p,\ \beta^2<4q$ throughout and encloses $2(\sqrt p+\sqrt q)$ inside the recorded interval. A continuous root therefore gives two conjugate quadratic factors and exactly this size. The 160-bit Arb enclosures give $S$ near $0.195743$ and $0.218715$. The tiny box in the second case is occupied even though the most direct block pairing can miss it.

## An exact obstruction in the slice step

Here we audit the mathematics of [kind 7][kind], separately from the accepted leaves. Set $Z=\det(MM')$, $\tau=t/S$, $P=2-\tau(2A-B)S+E-D>0$, $J_3=\tau H-\mu_+-\mu_-$. This time $p$ is an auxiliary variable **held fixed for transport to an interpolation corner**. There $Z$ is the corner determinant polynomial, possibly signed. Completing the square in $x=(a-b)/2$ gives the relaxed corner penalty
$$
 \Pi(p)=PS^2/4+f(p+Z/p),\qquad
 f(v)=(P+J_3 S/2)v+\frac{J_3^2}{4P}(v^2-4Z).
$$
The function $f$ is convex. Over $0<l\le p\le h$, the largest $p+Z/p$ occurs at an endpoint. Its smallest value occurs at an endpoint unless $l^2<Z<h^2$, when it is $2\sqrt Z$. Thus **one additional value suffices**, and can be necessary. If $Z=z^2$ then
$$
 4P(f(2z)-f(v))=(v-2z)(-4P^2-2J_3PS-J_3^2(v+2z)).
$$
This is an exact sign test. The endpoint-only rule remains valid when the bracket is nonpositive at either attained endpoint value, or when no interior minimum occurs. [Sides.lean](Sides.lean) checks the ordering, convex chord and factorization. Directed implementations must enclose the added value whenever they cannot exclude the crossing. They also need a positive lower bound on $P$ throughout the interpolation region. Replacing a small $P$ in the denominator by a larger floor alone would lower the penalty.

Use the physical corner
$$
 M=M'=\operatorname{diag}(27/32,27/32,-5/32,-5/32),\quad
 w=11/16,\quad d=\xi=0,\quad m=135/1024.
$$
Pair one large and one small root per pair. Then $S=377/256,\ p=u=z=m^2,\ Z=z^2,\ x=0$. Take $\tau=1,\ \mu_+=16,\ \mu_-=0$, $\theta_l=0,\theta_h=13/128$ and a size box $[9/8,S]$. The high slice boundary freezes $p$ over
$$
 [l,h]=[(9\theta_h/8)^2,(S\theta_h)^2].
$$
This interval contains $z$ strictly. The value $x=0$ attains the square completion there. The frozen $p=z$ actually occurs on that moving boundary at size $S_*=m/\theta_h$ in the box. Rotate each positive-negative block of the second matrix by the same angle with squared cosine $S_*/2+2m\in(0,1)$. Its product block has trace $S_*/2>2m$ and determinant $m^2$. At the upper corner $p=z$ no longer lies on that moving boundary. It is the **transported** value whose bound is missing.

| $\kappa$ | true pair $L_\kappa$ at the aligned corner | $\lfloor10^9(L_\kappa-K)\rfloor$ | $\lfloor10^9(\Pi(z)-\max(\Pi(l),\Pi(h)))\rfloor$ |
|---|---:|---:|---:|
| 23/200 | $9464167/13107200$ | 151610 | 6860629 |
| 3/20 | $1045907/1310720$ | 119864 | 7175709 |

The larger numbers in the last column measure **a flaw in the transported penalty estimate**. They do not subtract from the positive physical gap. The exact comparisons in $\mathbb Q(\sqrt2)$ repeat with the C interval inflation $(1\mp10^{-12})^2$ and retain those integer floors. The replay bounds the entries independently with rational brackets for $\sqrt2$.

**Was this multiplier callable?** Yes. [The diagnostic P interface][diagnostic] takes $\mu_+=16$ directly. The observer actually reaches kind 7 for both kernels at the aligned matrix, zero half-width and $\theta_h=0.08952254641909815$ near $m/S$. This entry probe uses a different size interval and boundary than the algebraic example. The [adaptive selection][search] can try large positive multipliers, but I have no evidence it chose exactly this failing box, boundary and multiplier. A separate estimate on $p=\sqrt Z$ does not by itself validate the omitted transported value when the individual families use different curvature and side charges.

## Remaining analytic obligations

The [new equal-pair multiplier][pair] is valid under a genuine interval for the admissible $r$ bounded away from zero and $r^2\le T_1=m_1m'_1$. For a fixed $b\ge0$ one may maximize the enlarged penalty
$$
 P(2rS-3r^2+Z/r^2)+J_3(r^2S-2r^3+2Z/r)+b(T_1-r^2).
$$
Its second derivative in $r$ is
$P(-6+6Z/r^4)+J_3(2S-12r+4Z/r^3)-2b$.
Therefore the maximum over a uniform grid of $N$ subintervals plus a bound on the absolute second derivative times $(r_{\rm hi}-r_{\rm lo})^2/(8N^2)$ suffices. The source's $8\to24$ change divides this debit by nine. Bound the **signed** corner $Z$, and add $-b\,\partial_{ii}T_1$ to the upper derivatives of slack when transporting a fixed grid value. The derivation needs no optimality of the chosen multiplier. It does require verified containment of $r$ before gridding.

[The old Newton routine][root] still fails as a guaranteed upper enclosure. With $S=31/32,\ Z=7932984984338431/2305843009213693952$ the returned value after inflation is $r=4362862144919033/18014398509481984$. Exact arithmetic gives $S/4<r<S/3$ and $3r^4-Sr^3+Z<0$. The polynomial increases on this interval, hence the upper root is higher. Use directed sign bracketing on $[S/4,S/3]$ and retain the whole ambiguous part, including the multiple-root limit. Positive cutoffs for $r$ require separate justification. In [the trace slab][search], when $S_0=0$ use $p/S\le\theta_h^2 S_1$ for $S>0$ and handle $S=0$ directly. A positive denominator floor alone does not certify the desired direction.

## Cost and replay

The reproducible first-hit search uses one base pair per endpoint, 57 and 189 calls to the cell function. It terminates on evidence, so these 246 calls measure discovery of the pad defects alone. The two-parameter trial used five rational shapes per kernel, three multipliers and two boundary choices per shape, 60 tested tuples including duplicates. The interior witnesses used two shapes, four coordinate mixes and 300 angles, 2,400 four-root numerical evaluations followed by rational perturbations. Those exploratory counts do not measure all development time or the cost of producing the original kernels. No numerical eigensolver supplies proof.

Each complete rational pass checks 2 shared $H$ bounds, 12 other sign bounds and 8 price bounds. This uses $22\cdot128=2816$ sign values and $4(38205+29097)=269208$ price-polynomial terms before sign reduction. The frozen comparisons take eight endpoint differences including the inflation controls. The two occupancy tests use two characteristic polynomials, four endpoint signs and two whole-interval factor checks.

Run in this directory with Python 3.12, python-flint 0.9.0, GCC 14.2 on x86-64 and Lean 4.36.0 with Mathlib. Supply the pinned [fourteen directory][dir] as the shell variable FOURTEEN. The C probe is a platform-specific regression. The two polynomial proofs can run without compiling C. Each script fails on any unmet check.

~~~bash
set -eu
python3 observe.py "$FOURTEEN" > observe.tmp && diff observe.log observe.tmp
python3 check.py "$FOURTEEN" > check.tmp && diff check.log check.tmp
python3 replay.py "$FOURTEEN" > replay.tmp && diff replay.log replay.tmp
python3 witness.py > witness.tmp && diff witness.log witness.tmp
lean -j1 Sides.lean > lean.tmp && diff lean.log lean.tmp
rm observe.tmp check.tmp replay.tmp witness.tmp lean.tmp
~~~

[Digests](source.sha256) · [observed C outputs](observe.log) · [exact bounds](check.log) · [second derivation](replay.log) · [interior witnesses](witness.log) · [Lean axiom report](lean.log). Lean checks scalar lemmas and exact inequalities. The polynomial evaluations and matrix-root witnesses are independent computations outside Lean.

[four]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md
[dir]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen
[edge]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/Edge.lean
[bulk]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c
[side]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L208-L216
[kind]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L197
[diagnostic]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L285
[search]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L235-L262
[pair]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L159-L161
[root]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/bulk.c#L76
