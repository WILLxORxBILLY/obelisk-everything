# 46 · Thirty-six radial tests and two rank exclusions

[Angular price and lifted harmonics](../../support/codes/README.md) · [Trace reduction and previous reversal cutoff](../../support/mixed/README.md) · [Common radius](../../support/triples/README.md) · [Pairing](../../joint/tube/README.md) · [Four roots](../../support/rank/README.md) · [Split transfer](../../triple/rooted/README.md) · [Exact check](check.py) · [Independent replay](replay.py) · [Lean controls](Masks.lean)

## 1. What is excluded

At $\kappa=7/172$ put $L=64(S+\kappa T)/(1+4\kappa)$. The target is $L=.94$. All decimals below denote rationals. Work with the supplied Finster price. Take the trace-one shapes $X/4$ of the positive-trace points, weighting the original law by trace squared and normalizing to a probability $\mu$. Write

$$
 \tau=\operatorname{tr}/4,\quad a=\tau((X-I)^2),\quad U=(X-I)/\sqrt a,
 \quad A=\mathbb E_\mu a,\quad d\nu=a\,d\mu/A,\quad i=1-2/a .
$$

Inertia gives $a\ge1$. At finite price the moments are finite by [Report 15](../../support/mixed/README.md). For a lower bound on physical L multiply the normalized bound by $(\int \max(0,\operatorname{tr}x)^2\,d\rho(x))^2\ge1$ and discard pairs outside this weighting. Equality in this step for a positive target requires constant trace one. We give the normalized bounds below.

* For **balanced** spectra $U^2=I$, under the finite odd-moment condition in §2,
$$
 L\ge .94+\frac{A^2}{125}\mathbb E_\nu i^2
          \ge .94+\frac{(A-2)^2}{125}.
$$
The second inequality uses $\mathbb E_\nu i=1-2/A$. Equality at .94 requires W and W attains it. The result allows **all radii**, crossing $5/2$, arbitrary moving stars and non-star configurations. In particular it removes the old $3362/961$ cutoff for reversal, and even allows deterministic signs at distinct radii through cancellation between them.
* For **arbitrary spectral splitting**, every contender $L\le.94$ must have effective rank strictly above $9/4$ in its traceless second moment under $\nu$. With reversal at each radius the required rank exceeds $31/10$ under a second explicit weighting. This excludes even unbounded radii and unrestricted splitting on any real three-dimensional traceless subspace under that symmetry. Both conclusions hold for continuous supports. See §4 for the exact tests and a second transfer that reaches dimension five for controlled splitting.

Here reversal means invariance of the conditional law of U under $U\mapsto-U$ at the indicated a, after trace weighting. Neither theorem presumes such invariance for the unrestricted problem. The signed test below can be negative. This report leaves unrestricted optimality open.

## 2. A finite harmonic obstruction on moving planes

For balanced shapes let $\alpha$ be the unit oriented simple bivector for U and use a prime for a second **independent** sample. Put
$$
 t=a^{-1/2},\quad q=\sqrt{1-t^2},\quad P=tt',\quad Q=qq',\quad
 m=\langle\alpha,\alpha'\rangle,\quad c=m+|\alpha\wedge\alpha'|Z
$$
with Z uniform on $[-1,1]$ in the proof only. By [Report 16 §§1,3](../../support/codes/README.md), convexity and the harmonic lift give
$$
 \frac{L-.94}{A^2}\ge\mathbb E_{\nu^2,Z}F(c),\qquad
 F(c)=.14Q^2-.94P^2+[(c+P)^2-Q^2]_+ .
$$
For each normalized zonal polynomial $P_j$ of the unit sphere in $\mathbb R^5$, the pair kernel $\mathbb E_Z P_j(c)$ is Gram. Denote its unit feature by $\Phi_j(\alpha)$. This averaging identity needs no joint realization of all pairs on one sphere.

Use the unique $x\in[1-\sqrt2,\sqrt2-1]$ given by
$$
 \sqrt2(t,q)=\frac{(1-2x-x^2,1+2x-x^2)}{1+x^2}.
$$
This is angle $\pi/4+2\arctan x$. Use twelve consecutive slabs $.07[n,n+1]$ for $-6\le n<6$ and the local coordinate $u=x/.07-n$. Take the slab to the right at an internal knot. Write $B(u)=((1-u)^2,2u(1-u),u^2)$. The 36 functions $b_{n,j}$ are $B_j(u)$ on slab n and zero off it. One sufficient test is

$$
 \boxed{\mathbb E_\nu b_{n,j}(x)\Phi_d(\alpha)=0
    \quad\text{for every mask and }d=1,3,5.} \tag{1}
$$

Reversal suffices by parity. For a non-reversing example choose $x=.01,.02,.03,.04$ with $\nu$ weights proportional to $1,3,3,1$ and the same plane with alternating signs. Every quadratic sum in (1) vanishes by the third difference. Add any reversing population at $x=.07$ to straddle $a=5/2$, converting to $\mu$ by dividing masses by a and renormalizing. The conditional sign at each of the first four marks remains deterministic.

Here is the stronger test that actually drives the proof. Define real functions k,h from the knot pairs

```
10000(k,h) at n = -6,...,6
(9030,-1903) (9406,-5221) (7093,-7932) (9666,-5216)
(10453,-3275) (10658,-329) (10000,0) (9048,329)
(6522,3940) (3681,4829) (1580,4386) (1532,1539) (1733,146)
```

Interpolate linearly and add $.0147u(1-u)$ to k alone. For ordered slab indices $n\le n'$ take the two $3\times3$ matrices of [mask.csv](mask.csv), row-major, divided by $10^8$. Contract each between $B(u)$ and $B(u')$ to get $s,v$. For reversed slab order interchange the inputs. Within each equal slab keep the given order of inputs. Equivalently symmetrize the diagonal blocks by averaging the two valid inequalities. No dependence on the planes enters these coefficients.

**Signed scalar certificate.** For the entire square of marks and $-1\le c\le1$,
$$
\begin{aligned}
 F(c)\ \ge\ &.004(i^2+i'^2)+2Pc+kk'(c^2-1/5)\\
  &+hh'\frac{21c^4-14c^2+1}{8}
    + c(1-c^2)(s+vc^2). \tag{2}
\end{aligned}
$$
The proof by integer polynomials is detailed in §3. The integrated linear term is twice a squared first moment with weight t. The quadratic and quartic terms integrate to nonnegative multiples of squared moments with weights k and h, since the displayed polynomials are $4P_2/5$ and $P_4$. Define $D$ as the expectation of the last term. Its exact expansion is
$$
 (4s/7+4v/21)P_1+(-4s/7+4v/77)P_3-(8v/33)P_5 ,
$$
where $P_3=(7c^3-3c)/4$ and $P_5=(33c^5-30c^3+5c)/8$. Thus D is an explicit quadratic form of only the masked feature means in (1), obtained by contracting their Gram matrices with the indicated linear combinations of the two tables. Independence is essential. In particular (1) gives $D=0$. More generally
$$
 \frac{L-.94}{A^2}\ge \frac{\mathbb E_\nu i^2}{125}+D
 +2\|\mathbb E t\Phi_1\|^2
 +\tfrac45\|\mathbb E k\Phi_2\|^2+\|\mathbb E h\Phi_4\|^2 .
$$
This identifies a necessary negative contribution for any strict improvement. The test $D\ge0$ already suffices for the first theorem. Equality at .94 under that test forces $a=2$ almost surely, so [Report 14](../../support/triples/README.md) gives W. Conversely W satisfies (1). The demicube D of that report at $a=5/2$ has zero linear and quadratic harmonic means but must make the signed contribution at most $-1/3125$ here, since $i=1/5$. This sign obstruction is real even on a true common law.

**Only 53 vector conditions are needed.** Assemble the $36\times36$ symmetric matrices $S,V$ of s and v on the mask basis by filling the lower off-diagonal blocks by transpose and symmetrizing each diagonal block. For the three matrices
$$
 4S/7+4V/21,\qquad -4S/7+4V/77,\qquad -8V/33
$$
the negative indices are **18, 17, 18** respectively. Both [fraction-free elimination](check.log) and [exact rational LDL decomposition](replay.log) verify this, with no zero pivot. Thus one can replace (1) by vanishing of just the vector means along the negative directions. Concretely for each degree take $M=L_0 D_0 L_0^T$ for the displayed matrix, with unit lower triangular $L_0$ and diagonal $D_0$. Require $\mathbb E_\nu (L_0^Tb(x))_j\Phi_d=0$ only at the negative entries of $D_0$. The expansion then gives $D\ge0$. These counts concern this witness only. There is no claim of minimality.

## 3. Closed cells and independent reconstruction

[check.py](check.py) reads the rational tables and clears (2) exactly. On each ordered slab pair use the full unit square $(u,u')=(r,s_0)$ except for these charts, where $r,s_0\in[0,1]$.

|Chart|Slabs|$(u,u')$|
|---|---|---|
|1|$-1,0$|$(1-r,r+(1-r)s_0)$|
|2|$-1,0$|$((1-r)(1-s_0),r)$|
|3|$-1,-1$|$(1-r,1-rs_0)$|
|4|$0,0$|$(rs_0,r)$|

Charts 1 and 2 cover opposite halves of the square. Charts 3 and 4 cover $u\le u'$ and use symmetry of the corresponding diagonal matrices. For each physical pair split $[-1,1]$ at $-Q-P$ and $Q-P$, and each of the three resulting intervals into four equal parts, with cosine linearly interpolated on a closed quarter. Use the unclipped quadratic outside the middle interval and zero for its clipped term inside. Only these polynomial expressions are extended beyond the physical domain. Degeneracies are included.

Write each independent unit parameter as $z/(1+z)$ and clear denominators. If the local coordinates have forms $W/N,W'/N'$, put $d=(100N)^2+(7(nN+W))^2$, similarly $d'$, and $d_0=8dd'(1+z_3)$ for the angular variable $z_3$. The scale is $40\cdot10^8(NN')^2 d_0^5$. The degrees are bounded by $(12,12,5)$ or $(24,12,5)$ in the four special charts. Indeed each raw mark has numerator and denominator quadratic in each involved chart variable, the cosine has denominator $d_0$, and the masks add two degrees per mark. Nonnegative monomial coefficients prove the result on the closed boxes by bihomogenizing each variable with its complementary coordinate.

[ledger.csv](ledger.csv) records all 948 quarters. Of 1,006,200 coefficients 1,572 are zero and every other coefficient is positive. [replay.py](replay.py) builds the same homogeneous polynomial independently by evaluating integer node pairs $(j,N-j)$ for each variable of degree N and inverting the exact matrices $j^k(N-j)^{N-k}$. It checks every sign and all recorded minima and counts. The tables are proof witnesses. No numerical optimization, rounding tolerance or floating point enters verification.

## 4. All splits at once

Allow arbitrary admissible spectra $1+R\pm p,1-R\pm q_0$ for X. Here $R\ge1$, $0\le p\le R+1$, $0\le q_0\le R-1$. Use

$$
 w=a-1,\quad d=R^2-1+pq_0,\quad
 \delta=(R-1)p+(R+1)q_0,\quad g=\sqrt{\det X}.
$$

The basic cancellation is $d^2=\delta^2+g^2$, with $0\le d\le w$ since $w-d=(p-q_0)^2/2$. Write $M,N$ for the means of moduli and squared moduli of the four product roots of $XX'$, and $H=\tau(XX')$. The pair cost is $C=.14M^2+.86(N-M^2)$. The [pairing bound](../../joint/tube/README.md) and [four-root inequality](../../support/rank/README.md) give

$$
 2M^2-N\le dd'+\delta\delta',\qquad 4M^2-3N\le gg'.
$$

Adding gives $6M^2-4N\le2ww'$ by Cauchy on $(\delta,g)$. Also the first bound alone gives $2M^2-N\le 2ww'$. Since $N\ge M^2\ge H^2$, we obtain the pointwise estimate

$$
 \boxed{C\ge .14H^2+.86\max\{0,(H^2-ww')/2,H^2-2ww'\}.} \tag{3}
$$

Both inputs hold at singular products. The proof of the pairing bound precedes the radius restriction in its source and uses only the ordering of the absolute eigenvalues in each sign group. Equivalently apply [Report 41 §6](../../triple/rooted/README.md) directly for arbitrary spectra.

**No symmetry hypothesis.** Use the real Hilbert space of traceless Hermitians with product $\tau(UU')$. For any strictly positive bounded weight f put
$$
 r_f=\frac{(\mathbb E_\nu f)^2}{\|\mathbb E_\nu f\,U^{\otimes2}\|^2}.
$$
By Cauchy on eigenvalues this effective rank is at most the dimension of the real span. With $m=\tau(UU')$ we have $H=1+\sqrt{aa'}m$ and
$$
 \mathbb E_{\mu^2}H^2=1+2\|\mathbb E_\mu\sqrt a U\|^2+A^2/r_1 .
$$
If $r_1\le9/4$ let $B=1+4A^2/9$. Average each branch of (3) and use independence on $ww'$. Then
$$
 L\ge\max\{.14B,\ .57B-.43(A-1)^2,\ B-1.72(A-1)^2\}>.94 .
$$
Use the third branch up to $1.4$, the second from $1.4$ to $3.59$ and the first thereafter. The quadratics on the finite intervals are concave with strict endpoint margins. This is also checked in Lean.

**Reversal test.** Reuse the t, q, P, Q, x coordinates of §2 from the actual a, including any splits. Divide (3) minus $.94$ by $aa'$ and define the resulting right side
$$
 G(m)=.14(m+P)^2-.94P^2+.86 B_Q(m+P),\qquad
 B_Q(z)=\max\{0,(z^2-Q^2)/2,z^2-2Q^2\}.
$$
Use the positive piecewise-linear f with values
$$
 100 f(.07n)=(124,124,123,121,118,111,98,74,61,44,30,22,20)_{n=-6}^{6}
$$
in successive order. A second exact certificate proves on all marks and $0\le y\le1$ that
$$
 \frac{G(y)+G(-y)}2\ge\frac1{1000}+f(x)f(x')(y^2-10/31). \tag{4}
$$
In fact [split.py](split.py) uses the best of nine lower bounds from independently selecting one of the three displayed branches of each $B_Q$ on an entire cell. For each slab pair take chart zero of §3, and $y=z/(1+z)$. Clear denominators with
$310000NN'(2dd'(1+z))^2$, using the **chart** d and $d'$ of §3. The multidegrees are $(5,5,2)$. Whenever no branch pair has all coefficients nonnegative, bisect in the cyclic order angular, angular, first mark, second mark, angular. Substitution on the first half sends a homogeneous monomial $X^kY^{n-k}$ to $X^k(2Y+X)^{n-k}$ and the second uses the reflection. This terminates with 281 closed leaves and the [ledger](split.csv) gives the selected branch pair and dyadic path. The independent replay checks each partition by prefix freeness and exact dyadic volume, and each supporting quadratic by tensor interpolation from 108 homogeneous integer nodes per leaf.

For arbitrary laws define $E_o=\mathbb E_{\nu^2}(G(m)-G(-m))/2$. Equations (3) and (4) imply
$$
 L\ge .94+A^2\left[.001+(\mathbb E_\nu f)^2(1/r_f-10/31)+E_o\right].
$$
In particular $E_o=0$ under conditional reversal. Every such law with $r_f\le31/10$ pays at least $.94+.001A^2$, uniformly over all splitting. No condition on the joint law of the positive and negative eigenvalue spacings was used. A nonzero asymmetry is admissible up to the stated quantitative margin.

**Transfer in dimension five.** The signed certificate also applies to split laws with U in any fixed real subspace of dimension at most five. Use ordinary spherical harmonics after an isometric inclusion in $\mathbb R^5$, $c=m$ and the same finite test. The virtual pair price producing F in §2 is $.14ww'+[H^2-ww']_+$. Its excess over C is bounded by
$$
 E_s=\max\{.14(ww'-gg'),\ .86(dd'+\delta\delta'-ww')\}
$$
by $M^2\ge gg'$ and the first pairing bound. Thus under (1) or $D\ge0$,
$$
 L\ge .94+ A^2\mathbb E_\nu i^2/125-\mathbb E_{\mu^2} E_s.
$$
This is a separate sufficient test when spectral splitting is small in the indicated sense. It carries no assertion of rigidity at cancellation of the two charges.

## Replay

From this directory, Python 3 with python-flint for the generator, NumPy and SymPy for independent interpolation, and Lean 4.36 with Mathlib on its search path suffice.

```sh
python3 check.py
python3 replay.py
lean -j1 Masks.lean
```

[Generator log](check.log) · [Replay log](replay.log) · [Lean log](lean.log). The primary checker regenerates the signed ledger, and independently regenerates and compares the split partition with the committed ledger. Running `python3 split.py` writes that partition. The independent replay imports neither checker and exits on any uncovered or rejected cell. Lean checks scalar cancellations, branch combination, the odd decomposition and the unrestricted effective-rank cutoff. The polynomial certificates and the integration argument are outside Lean. These statements concern the variational objective only.
