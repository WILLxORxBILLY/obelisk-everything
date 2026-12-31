# 61A · What the exterior and slab checks prove

[Report 61](README.md) · [THIRTEEN][13] · [Signed pairing](../../geometry/README.md#products-in-indefinite-signature) · [C lines 95–224][c] · [Limit][lim] · [Slab][slab] · [Big][big] · [Worst][worst]

This audit checks the analytic reduction and identifies a missing check in one proposed corner estimate. It does not validate floating-point enclosures or assert that an actually accepted cell failed. All source references are at b0e26f1e.

## Joint trace and the signs

Order the eigenvalues as $x=(a_1,a_2,-b_2,-b_1)$ with $a_1\ge a_2\ge0,\ b_1\ge b_2\ge0$, and likewise y. Put $m_i=a_i b_i,\ T_i=m_i m_i'$, $x_i^\#=\prod_{j\ne i}x_j$. In the change-of-basis unitary U write $D_{ij}=|U_{ij}|^2$. Then
$$
 (t,e_3)=\sum D_{ij}(x_i y_j,x_i^\# y_j^\#).
$$
The adjugate reverses multiplication, and its trace is the exterior-cube trace, including at rank loss by polynomial continuity. The descending order of $x^\#$ is $2,1,4,3$, up to ties. Rearrangement gives exactly Claude's upper and lower bounds:
$$
 -C_-\le e_3\le C_+,\quad C_\pm=T_1(r_2 r_2'\pm v_2 v_2')/2+T_2(r_1 r_1'\pm v_1 v_1')/2,
$$
where $r_i=a_i+b_i,\ v_i=a_i-b_i$. Both endpoints occur by alignment or reversal. In [bulk.c lines 95–109][c], $v_2=w-\delta$, $v_1=w+\delta$ and $r_i^2=v_i^2+4m_i$. The substitution $2rr'\le l r^2+(r')^2/l$ is valid at every real input when l is a fixed positive constant on the box. This proves the direction used in the polynomial cap, independently of rounding.

**Strengthening.** For any real $\ell$ and $\sigma=\pm1$ the exact maximum of $\sigma e_3-\ell t$ is
$$
 H_{\sigma,\ell}=\max_\pi\sum_i(\sigma x_i^\# y_{\pi(i)}^\#-\ell x_i y_{\pi(i)}).
$$
Indeed D is doubly stochastic, thus a convex combination of permutations, and each permutation occurs. Equality means D lies in the exposed optimal face. This determines the exact convex hull. It need not assert that every point is realized by one U. With one balanced spectrum (1) of 61 gives the exact test, and the trace pair alone fills its polygon by the rank-two projection diagonal theorem (or directly by the compression in 61 §3 for the displayed case).

Let $S=\sum|\lambda_i|$. Use the **same-sign or conjugate** pairing from the referenced proof, with products $p\ge u\ge0$, $pu=Z=T_1T_2$, $p\le T_1$. This can differ from the sorted pairing. Write a,b for the sums of sizes in these two pairs, $\alpha,\beta$ for their signed sums. Then $S=a+b,\ t=\alpha+\beta,\ E_2=p+u+ab,\ e_2=p+u+\alpha\beta,\ E_3=pb+ua,\ e_3=p\beta+u\alpha$, using capitals for the sizes. Since $|\alpha|\le a,|\beta|\le b$,
$$
 p(S-\sigma t)-(E_3-\sigma e_3)=(p-u)(a-\sigma\alpha)\ge0.
$$
Thus $E_3\le H_{\sigma,\ell}+\ell t+p(S-\sigma t)$, a line for each p. This is [away and away'][lim] at $\ell=0$. The slope correction can be used in [slab][slab] unchanged because the subtracted inequality remains affine in t.

## From the actual kernel to two scalar checks

Use the coefficients A through R of [bulk.c][c]. Evaluate K on signed roots and on the two poles of the sizes, holding fixed the constant term, trace centering and common upper estimate for the R term. For $S>0$, write $z=t/S$ and $\bar K$ for the linear interpolation of the pole values. With $g=A-B+C$,
$$
 \bar K-K=(D+At)X+(D+E+Bt)Y-g W,
$$
$$
 X=a^2-\alpha^2+b^2-\beta^2,\qquad Y=ab-\alpha\beta,\qquad
 W=e_3-z E_3=(p-u)(a\beta-b\alpha)/S .
$$
This follows by expanding $h_2=t^2-e_2$, $h_3=t^3-2te_2+e_3$ and $s_{21}=te_2-e_3$. Now $X+2Y=S^2-t^2$ and $Y^2-(a\beta-b\alpha)^2=(a^2-\alpha^2)(b^2-\beta^2)\ge0$. For any box upper bound H on p, the correction to the interpolated slack is at least
$$
 S^2(1-z^2)\min(D+At,(D+E+Bt-|g|H/S)/2).
$$
Nonnegative multipliers $\mu_+,\mu_-$ subtract the two affine constraints $C_\pm+H(S\mp t)-E_3\ge0$ from the lower bound. Thus the penalty on $E_2,E_3$ is $P_2=2-(2A-B)Sz+E-D,\ P_3=zg-\mu_+-\mu_-$, with additional constant charges exactly as on C lines 130,177,187. At $S=0$ no division is needed, since all eigenvalues are zero.

The mode on C lines 208–224 tests both choices inside the minimum, retaining the same multiplier at both ends of a trace slab. It implements [Slab.lean][slab] rather than just invoking the sufficient two-pole rule of [Limit.lean][lim]. Indeed linear interpolation of $(1-z^2)(a+bz)$ on $[l,r]$ leaves $(z-l)(r-z)(a+b(z+l+r))$. For negative curvature coefficient take the lower bound on it and charge the endpoint values at most its negative part times $(r-l)^2/4$, restoring the common factor $S^2$. In a validated implementation the division by S in this correction needs a genuine lower bound, or use the slice inequality $p/S\le\theta_h^2 S_1$ when $S_0=0$. A positive floor replacing a lower bound of zero in a denominator alone does not justify the estimate.

## Slices in the larger pair product

Put $a=S/2+x,\ b=S/2-x$. The relaxed choices at fixed p require
$$
 2\sqrt p-S/2\le x\le S/2-2\sqrt u,\qquad
 \theta_l S\le\sqrt p\le\theta_h S .
$$
The penalty is
$$
 P_2(S^2/4+p+u-x^2)+P_3((p+u)S/2-x(p-u)).
$$
When $P_2>0$ and $P_2+P_3 S/2\ge0$, the small-multiplier argument works as follows. For $P_3\le0$ reflect a negative x to positive (feasible since $p\ge u$). For $P_3>0$ decrease a positive x to zero or to the left constraint. In the remaining respective sign ranges the penalty is nondecreasing as p increases at fixed x, since $p+u,p-u$ both increase. This ends at an equal larger-product pair, the top cap $T_1$ or a slice cap. Zero product is covered directly with $u=0$.

On the equal pair put $r=\sqrt p$. The derivative with respect to r is
$$
 2(P_2+P_3r)(S-3r-Z/r^3).
$$
On $Z^{1/4}\le r\le S/2$ the first factor is nonnegative, while $3r+Z/r^3$ is increasing. Clamp the large root to the slice and top cap for an upper bound, allowing the second sum constraint to relax. At the top or upper slice cap the unconstrained best x is $-P_3(p-u)/(2P_2)$. If below the left constraint, use the equal-pair boundary. At a slice cap $p=\theta_h^2 S^2$ the best x is at most $\theta_h^2 S$, thus below the left constraint for $2\theta_h^2\le4\theta_h-1$. This holds throughout the C small-branch guard $\theta_h\in[.2999,.5]$. At the top cap a free optimum can only be needed when $S\ge 4\sqrt{T_1}+P_3(T_1-T_2)/P_2$. This is the guarded split in lines 137–140. The inequalities used here are [Worst.lean][worst]. The formula gives a bound even if a free optimizer violates the other sum constraint.

For **any** $P_3$ and $P_2>0$ the completed-square upper bound is
$$
 P_2S^2/4+f(s),\qquad
 f(s)=(P_2+P_3 S/2)s+P_3^2(s^2-4Z)/(4P_2),\quad s=p+u .
$$
This is convex in s. On a genuine nonempty slice take $p\in[\max(\sqrt Z,\theta_l^2S^2),\min(T_1,\theta_h^2S^2)]$. Now $s=p+Z/p$ increases, so the endpoints suffice, with $s=p$ at $Z=0$. This is the valid content of [Big.lean][big] and explains the four families 5,6,7,7.

### An extra guard for the fixed-p corner proof

For family 7, C lines 133 and 180 form an interval $[l,h]$ of p values **over the box**. When transferring a fixed p to a corner, $Z$ there can exceed $l^2$. The inference that just $f(l+Z/l)$ and $f(h+Z/h)$ bound the entire interval is false. For instance take $\theta=.2,\ S\in[.95,1.05]$, so $[l,h]=[.0361,.0441]$ before numerical inflation. At the upper S corner with $P_2=1,P_3=-3,Z=1/625$, the interior value $p=1/25$ beats **both** endpoints by $705547639/8643600000000>1/20000$. Here $x=0$ realizes the completed square. The exact computation is checked in [Lean](Slice.lean). The counterexample refutes the unrestricted scalar inference. It makes no claim about actual archived cells. In particular the point $p=1/25$ is not that upper corner's prescribed moving endpoint.

**Repair.** On a frozen positive p interval add $f(2\sqrt Z)$ to the corner maximum whenever $l^2\le Z\le h^2$. These are all extrema by convexity in s and the single turning point of the substitution. If $Z\le0$ the substitution is increasing and no extra value is needed. Alternatively use verified bounds on the range of s directly. Separate testing of the moving $p=\sqrt Z$ family need not certify this fixed-p interpolation because the families can use different curvature allowances and auxiliary constraint multipliers. Whether the extra guard is needed on the archived ledger requires checking the actual boxes or an independent full certificate.

[c]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/bulk.c#L95-L224
[13]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md
[lim]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/Limit.lean
[slab]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/Slab.lean
[big]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/Big.lean
[worst]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/eleven/Worst.lean
