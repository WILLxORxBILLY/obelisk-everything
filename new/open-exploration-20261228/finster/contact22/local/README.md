# 137 · The full contact tube for both FOURTEEN prices

[Source at f25b2af8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md) · [Exact contact and positivity, 136](../kernel/README.md) · [Domain and products](../../geometry/README.md) · [Earlier 1/8 verifier](../../cells/README.md) · [Directed results](results.csv) · [Replay](replay.sh)

**Certified comparison.** In the normalized coordinates below, let $\rho=\max(|w-1/\sqrt2|,\xi,|w'-1/\sqrt2|,\xi')$. For both exact kernels in [kernels.sha256](kernels.sha256), at their respective prices $23/200$ and $3/20$, all admissible pairs with $\rho\le1/50$ satisfy
$$
 L_{\rm pair}-K\ \ge\ 2^{-17}\rho^2 .
$$
This covers **every spectral weight and both trace signs**, including multiple and defective products. By linear interpolation the same estimate holds between the two prices for the corresponding mixture of kernels. With [136](../kernel/README.md) and the [earlier integration and rigidity proof](../../geometry/README.md), the ten words are therefore uniquely optimal, up to common unitary, **for laws whose positive-trace sites lie in this tube almost surely**. The inference uses the supplied spectrum, kernel and mean-trace conventions. It makes no assertion of a globally valid minorant outside the tube.

### Why recompute

The [source generator][jets] uses a ratio of two finite coefficients to estimate an infinite tail. The [driver][driver] uses a truncated series to bound a denominator and prices most discarded coefficients at $\rho$, although $|d|$ can exceed $\rho$. For instance $w=1/\sqrt2$, $d=1/50$, $\xi=d\sqrt{1-2d^2}$ satisfies the exact domain with $m>0$, and two copies have $\rho<d$. These points identify missing justifications in the proposed bounds. No reversal of the actual local inequality follows. The new proof uses none of those estimates or the floating cell margins. The fifth-power scaling itself is valid with a full tail in the correct norm.

## 1. From signed spectra to three functions

As in the domain proof, write a positive-trace physical site as $tN A_0/4$ with $t$ its trace, $A_0=wI/2+X$, $w=2/N$, $\operatorname{tr}X=0$ and $\operatorname{tr}X^2=1$. Let $m_1,m_2$ be the products of the larger and the smaller absolute eigenvalue slots of opposite signs respectively. Put
$$
 m_1+m_2=(1-w^2)/2-d^2,\quad m_1-m_2=\xi-wd,\quad e^2=\xi^2+d^2-d^4.
$$
The normalized price $L_{\rm pair}$ is $\sum|\lambda|^2+(\kappa-1/4)s^2$ for the four eigenvalues of $A_0A'_0$, where $s=\sum|\lambda|$. Set $c=3/4+\kappa$, $U=m_1m'_1,\ V=m_2m'_2,\ Z=UV,\ b=\sqrt U$, $l=Z^{1/4}$. Here $0<V\le U$. By the [pairing theorem](../../geometry/README.md#products-in-indefinite-signature) the eigenvalues can be paired with real sums $\alpha,\beta$ and positive products $p\ge p'$ with $p\le U,\ p p'=Z$. Their absolute-value sums $a,s-a$ satisfy $|\alpha|\le a,\ |\beta|\le s-a,\ a\ge2\sqrt p,\ s-a\ge2\sqrt{p'}$. In particular
$$
 4l\le s\le\sqrt{(1+w^2)(1+w'^2)}=:S
$$
by AM–GM and trace-norm Cauchy. This avoids a simple-root assumption.

Use the scalar kernel coefficients $A,B,C,D,E,F,G,R$ of 136. The last term of K is bounded above by $|R|ee'$ by trace Cauchy. For pole sign $\sigma=\pm1$ set
$$
 M=\sigma(2A-B),\quad g=\sigma(A-B+C),\quad h=2-D+E,\quad P=h-Ms .
$$
After replacing all four eigenvalues by their magnitudes with common sign, the resulting slack lower bound is
$$
 (c-D)s^2-\sigma A s^3-F(\sigma s-ww')-G-|R|ee'
 -P[a(s-a)+p+p']-g[p(s-a)+p'a]. \tag{1}
$$
To verify this reduction for mixed signs put $\tau=\alpha+\beta$ and $a'=s-a$. Subtract the true polynomial from the mixture of the two pole polynomials with weights $(s\pm\tau)/(2s)$. The exact [pole identity][poles] gives
$$
 (D+\tau A)(a^2-\alpha^2+a'^2-\beta^2)
 +(D+E+\tau B)(aa'-\alpha\beta)
 -(A-B+C)(a\beta-a'\alpha)(p-p')/s .
$$
The last term is bounded in magnitude by $|g|b(aa'-\alpha\beta)/2$, since $p/s\le b/2$ and $|a\beta-a'\alpha|\le aa'-\alpha\beta$. The two signed coefficients, after that debit, are positive by the checks below. At negative trace use $|\tau|\le1-ww'$ from $\tau=ww'+\operatorname{tr}XX'$. Thus both poles suffice.

For fixed $r=\sqrt p\in[l,b]$, enlarge the possible values to **all** $a\ge2r$. The maximum penalty in (1) uses the free vertex $a_*=s/2-g(p-p')/(2P)$ when feasible, and otherwise $2r$, since $P>0$. Its free value is
$$
 P(s^2/4+p+p')+g(p+p')s/2+g^2(p-p')^2/(4P).
$$
It increases with p because $P>|g|s$. Consequently the maximum over r is the top free value at $p=U$ when that vertex is feasible. Otherwise it is the maximum among doubled values alone. Indeed any feasible free vertex can be moved to the last feasible p, where $a_*=2r$ by continuity.

For doubled values the penalty derivative in r is
$$
 2(P+gr)(s-3r-Z/r^3).
$$
The first factor is positive since $b<s$ throughout the tube. The second factor is decreasing on $[l,b]$, nonnegative at l. The maximizing r is b or the unique root before b, and satisfies
$$
 3r+Z/r^3\le s,\quad r\le \min\{b,(s-Z/b^3)/3\}.
$$
Thus $s-2r\ge2\sqrt{Z}/r$ by AM–GM. The four nonnegative magnitudes with these sums and products exist. Their second elementary symmetric polynomial obeys $6\sqrt Z\le e_2\le3s^2/8$ by AM–GM and trace Cauchy. This restriction **only at the maximizing r** is used in [slope.py](slope.py). It avoids the original approximate upper root entirely.


## 2. Slopes and the intermediate interval

With $T=U+V$, the derivative of (1) evaluated at the top free penalty is
$$
 (2c-2D-h/2)s+(3M/4-3\sigma A)s^2-\sigma F+(M-g/2)T
 -M\left(\frac{g(U-V)}{2P}\right)^2.
$$
For a doubled maximizer the partial derivative of the slack at fixed r is
$$
 (2c-2D)s-3\sigma A s^2-\sigma F+Me_2-2rP-gr^2.
$$
At an interior maximizer this derivative equals the derivative of the optimized slack by stationarity. At the upper endpoint b use the fixed-r formula directly. On $s>4l$ the interior root is differentiable until reaching b because $3r+Z/r^3$ has positive derivative there. At $4l$ use continuity. Changes between top free and doubled regimes preserve the value and there are only finitely many by the quadratic feasibility test after multiplying by P. At $s=4l$, $4(b-l)\ge(U-V)/b$ and $P>|g|b$, so the top free vertex cannot be strictly feasible. The maximizing doubled value is $r=l$. Thus if both derivatives are positive on $[4l,.65]$ we may test just the all-equal magnitude endpoint. On $[1.35,S]$ for the positive pole the top free vertex is feasible and the derivative is negative. We may test just S.

All interval arithmetic in this step is 192-bit Arb. Use $H=.02004$ and the full product cube with coordinates $(w-1/\sqrt2,\xi,d)$ bounded by H in magnitude, $\xi\ge0$. Indeed the domain gives $3d^2\le1,\ \xi^2\ge d^2(1-2d^2)$. These imply $d^2\le3\xi^2\le3/2500$, then $d^2\le1/2400$, so $|d|\le(1+2^{-10})\xi$. The enlarged cube also gives $1/10<m_i<.15$ by the displayed formulas (the weaker $0.09<m_i<.16$ suffices). In particular $4l>.36>b$. Uniformly $1.35<S<1.53$.

The coefficient ranges use constant and linear terms on each subbox and the global weighted absolute sum of everything else. [slope.py](slope.py) takes a uniform grid on the three coordinates of each point with 4 subdivisions at $23/200$ and 5 at $3/20$, and uses exchange symmetry. It checks both signs on the low strip and the positive sign on the high strip, including $R>0$, $P>|g|s$, the two sign coefficients and $4b+|g|U/P<1.35$. It uses 24 low spectral intervals from a lower enclosure of $4l$ through $.65$ for each sign and derivative, and twelve upper ones on the positive free branch. The table gives certified derivative magnitudes rounded down in millionths.

| Price | Unordered subboxes | High free | Low free | Low doubled |
|---|---:|---:|---:|---:|
| $23/200$ | 2,080 | 17,170 | 77,540 | 23,347 |
| $3/20$ | 7,875 | 3,801 | 60,630 | 12,692 |

[strip.py](strip.py) covers the remaining weights on $[.65,1.35]$ for the positive pole and $[.65,1.53]$ for the negative pole. It checks $P>|g|s$ and both sign coefficients (with the stated negative trace restriction). The top free penalty is always a valid upper bound, even if unattainable. After subtracting it, apart from $|R|ee'$ and $g^2(U-V)^2/(4P)$, the slack is the cubic
$$
 (M/4-\sigma A)s^3+(c-D-h/4)s^2+[(M-g/2)T-\sigma F]s+Fww'-G-hT.
$$
For a cubic f on $[a,b]$ its Bernstein coefficients are $f(a), f(a)+(b-a)f'(a)/3, f(b)-(b-a)f'(b)/3, f(b)$. Form these with the full jet calculus below. Bound the two debits by norms with $ee'\le2H^2$ and the endpoint lower bound for P using $2A-B>0$. Every Bernstein coefficient after both debits exceeds $1/100$. This is more than the claimed $2^{-17}\rho^2$.

## 3. A controlled fifth-order remainder

[contact.py](contact.py) translates every feature of both exact kernels into powers of the six coordinates. A jet retains all terms through degree six, with an upper bound on $\sum|c_\alpha|H^{|\alpha|}$ over **all** discarded terms. Addition sums the error budgets. Multiplication includes the discarded products of retained terms, both error times retained products, and the product of errors. For $(1+x)^\gamma$ with zero constant term of x, use the binomial through order six. If the full norm of x is $u<1$, bound all later orders by
$|\binom{\gamma}{6}|u^7/(1-u)$ using decreasing coefficient magnitudes. The verifier checks $u<1$. The roots used are the quarter powers of the one-point products $m_1m_2$ (constant $1/64$), and the square root of $(1+w^2)(1+w'^2)$ (constant $9/4$). These exact constants follow by substitution.

At the equal endpoint the non-R part to expand is
$$
 l^2(16\kappa-10D-6E)-4\sigma l^3(5A+5B+C)-F(4\sigma l-ww')-G.
$$
At the high endpoint take the free cubic at S and subtract $g^2(U-V)^2/(4P_*)$, where $P_*$ is a positive dyadic lower bound on the **entire** P at S. The two verified lower bounds are $247/256$ and $535/512$. A floating proposal for the denominator is accepted only by a strict Arb comparison. This substitution can only lower the slack. It preserves the constant and linear terms since $U-V$ vanishes at the origin. [136](../kernel/README.md) proves exact contact and cancellation through first order. The Arb containment check alone would be insufficient.

For $\rho>0$ divide by $\rho^2$ and scale each coordinate by $1/\rho$, denoting the resulting coordinates by y. Let $v=50\rho\in(0,1]$. The original coordinates are bounded by $vH$. Discarding degree seven and above costs at most $2500v^5$ times the jet remainder. For R retain degrees through four. The same full-norm check gives positivity for both R and its truncation. Replace $e/\rho$ by $\sqrt{y_\xi^2+y_d^2}$, an upper bound. The product of both such norms is below $2.1$. Thus discarded terms of R cost at most $2.1v^5$ times the weighted sum from degree five onward. This accounts for the entire infinite tail, including the small extra width allowed for d.


## 4. Chords, cell accounting and independent weakest-leaf check

At least one scaled w coordinate is $\pm1$ or one scaled $\xi$ is 1. Swap points to obtain three faces. [faces.cpp](faces.cpp) checks the **negative** of the lower comparison on each closed face including $v=0$. The input ranges use $|y_w|\le1,\ 0\le y_\xi\le1,\ |y_d|\le1+2^{-10}$. Boxes violating $|y_d|\le (1+2^{-10})y_\xi$ throughout are discarded. All other boxes use a corner minimum for the lower comparison minus the full tail budget and a sum of coordinatewise losses, each equal to width squared times the positive part of an upper curvature bound divided by eight. This follows by subtracting the quadratic with that second derivative before interpolation and repeating in each coordinate.

For the ordinary polynomial, constant second derivatives from pure angular squares are kept signed and higher derivatives are bounded by absolute monomial sums. For the subtracted norm product $-R_4 H_1H_2$, use $|(R_4)_{ii}|H_1H_2+2|(R_4)_i|H_2$ for a coordinate entering $H_1$, and conversely. Here $H_1,H_2$ are the two enlarged norms. For every other coordinate use only the first summand. Convexity and unit Lipschitz bounds for the norms prove these estimates since $R_4>0$. Any one-sided derivative jump at a zero norm is downward. The same chord estimate therefore includes the singular point.

Arb coefficient balls are converted to enclosing hexadecimal binary64 endpoints by explicit Arb comparison. The compiler settings in [replay.sh](replay.sh) require correctly rounded binary64 arithmetic and square roots, dynamic upward rounding, gradual underflow, no contraction or reassociation, and enabled assertions. The executable checks the format, rounding mode, representative arithmetic and the overflow, invalid and division-by-zero flags. These checks do not replace the IEEE hardware and compiler assumptions. Lower powers use negated products. Each interval stores its upper endpoint and the negative of its lower. At a corner, exchange these two quantities for a negative power factor, then multiply each nonnegative endpoint by the upper magnitude, each negative one by the lower magnitude. The fixed face contributes a sign only. Monomials are grouped by the subset of free endpoint bits affecting them, so all 64 corners are evaluated while identical monomial contributions are computed just once. All sums and upper losses round upward. The subdivision heuristic carries no proof obligation except that children share an interior cut.

[results.csv](results.csv) reports cell counts, maximum depths, actual corner and term counts. Its last five columns are in $10^{-15}$ units, rounded respectively down, up, up, down, down. The [ledger](ledger) stores three preorder trees per price and endpoint calculation, in face order $-1,+1,\xi=1$. A digit bisects that coordinate (zero denotes v), x discards an infeasible cell, and + accepts. The same, other and opp files are respectively the upper endpoint and the positive and negative equal endpoints. There are no open leaves. [independent.py](independent.py) compares the trees, reconstructs all splits at exact integer grid scale $2^{42}$, checks every discard and locates each weakest accepted box. For those six boxes it independently recomputes all 64 corners, curvature and tail with rational arithmetic and upper square roots on a $2^{-130}$ grid, using the exported coefficient intervals. This second pass verifies a lower bound of at least $7630205386/10^{15}$ on each of those six divided slacks. The global certified cutoff from the first pass remains $2^{-17}$.

| Work item | Count |
|---|---:|
| Spectral derivative interval evaluations | 1,075,140 |
| Visited face cells | 593,326 |
| Infeasible leaves | 40,229 |
| Accepted leaves | 256,443 |
| Corners, including parents | 35,398,208 |
| Distinct term evaluations within cells | 7,494,594,996 |

These are deterministic costs of the successful verification. The counts exclude failed development attempts, upstream coefficient search and physical sampling. One replay of both prices including compilation and exact weakest-leaf tests took 46.553 s elapsed, 45.970 s user and 0.478 s system on the working machine. Timing is environment dependent.

## 5. Replay and dependencies

With the pinned [fourteen directory][fourteen], Python 3.12, python-flint 0.9.0, GNU g++ 14.2 on x86-64 Linux and assertions enabled, run here

~~~sh
sh replay.sh /absolute/path/to/finster-20261230/fourteen > local-run.log
cmp replay.log local-run.log
lean -j1 Local.lean > lean-run.log
cmp lean.log lean-run.log
~~~

[Output](replay.log) · [Scalar checks](Local.lean) · [Lean output](lean.log). Lean 4.36 and matching Mathlib verify four algebraic steps with the standard dependencies. The pair partition, endpoint reduction, interval arithmetic and measure transfer are mathematical arguments or computer-assisted certificates. This proof adapts the earlier [directed implementation](../../cells/README.md), replacing the spectral derivative bound with one justified on the optimizing branch, increasing the radius and retained R degree, and adding the subset summation, full decision trees and exact weakest-leaf calculation. No code of the originating checker is executed.

[fourteen]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen
[jets]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/jets6.py
[driver]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/local6.py
[poles]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/nine/Forced2.lean#L6-L73
