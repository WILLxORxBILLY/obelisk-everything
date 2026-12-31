# 81 · No radial or angular cutoff for conditional sign odds up to three

[Conditional reversal with cutoff, 15](../../support/mixed/README.md) · [Harmonic lift, 16](../../support/codes/README.md) · [Radial rigidity, 14](../../support/triples/README.md) · [Different angular certificate, 79](../competitors/README.md)

**Theorem.** At $\kappa=7/172$ take the balanced positive-trace law of 79. Condition on the radius and the **unoriented** plane. If each orientation has conditional probability at least $1/4$ almost everywhere, then
$$
 L\ \ge\ .94+.002\,A^2\,E_\nu(s-1/2)^2
$$
in normalized shape units. W is the unique equality law for the .94 target up to common unitary. This covers all radii, weights, angles, arbitrary dependence, integrable tails as specified below and arbitrary sign choices within the interval. In particular this removes the finite radius cutoff for conditional reversal in 15 and allows a nonzero conditional sign bias. The numerical odds threshold three is sufficient. No necessity is claimed.

Use the [positive-trace reduction](../competitors/README.md#1-the-certificate) including the physical Jensen factor for mean-trace-one measures. Assume Borel laws, restrict to finite action **and** size (otherwise the physical inequality is immediate), let $s=x^2=1/R^2$, $A=E_\mu R^2<\infty$, and $d\nu=R^2d\mu/A$ as there. Conditional probabilities are unchanged by this last weighting. Use regular conditional distributions and a measurable choice of one orientation. All signs used here are the actual signs in the law. There is no extra randomization of the population.

## What the joint condition buys

For independent samples of the oriented planes let $m,d$ denote cosine and wedge magnitude. Introduce the integration variable $Z$ uniform on $[-1,1]$ and put $c=m+dZ$. Define $t=y^2$ for the second mark and
$$
 E=.14(1-s)(1-t)-.94st,\quad H(c)=(xy+c)^2-(1-s)(1-t),
 \quad R_0=.001[(s-.5)^2+(t-.5)^2].
$$
By 16, convexity between the two angular endpoints and the nonnegative variance term give
$(L-.94)/A^2\ge E_{\nu^2,Z}(E+[H(c)]_+)$. The letter E without subscripts in the integrand denotes the displayed polynomial.

In fact only the following **joint** condition is needed on this pushforward. With $z=|c|$ let $r=E(\operatorname{sign}c\mid x,y,z)$, taking zero at zero. Require $|r|\le1/4$. To see why the single-plane hypothesis suffices, first choose the two unoriented marked planes. By symmetry of Z one may multiply their chosen-representative cosine plus $dZ$ by the product of their actual signs. The absolute value is unchanged. Conditional independence multiplies the two conditional sign means, each of magnitude at most $1/2$. Conditioning down gives the claim by contraction. This multiplication can fail if the two draws share a sign source. Simply prescribing a symmetric marginal distribution on orientations is insufficient for that experiment.

## A joint inequality on the cube

The three matrices in [harmonics.json](harmonics.json) divided by $10^7$ have dimensions 4,5,4. With the column consisting of the **last** dim powers in $(1,h,h^2,h^3,h^4)$ at $h=2s-1$, and the analogous column at t, form their bilinear values $a,b,f$. Write
$$
 K_e(z)=a+b(z^2-1/5)+f(21z^4-14z^2+1)/8,\qquad
 K_o(z)=xy\,z(2-1.8(1-z^2)).
$$
The integrated contribution of $K_e(c)+K_o(c)$ is nonnegative. Each radial matrix is positive definite. The three even polynomials use harmonics 0,2,4 on the four-sphere with a positive normalization. The odd polynomial is $xy$ times $34/35$ of the first plus $36/35$ of the third normalized zonal polynomial. Apply the uniform-interval harmonic lift in 16 to each and integrate the positive kernels on the **same** marked population.

The exact certificate proves, on $[0,1]^3$ in $x,y,z$, for both signs $u=\pm1/4$,
$$
 E+\frac{1+u}{2}[H(z)]_++\frac{1-u}{2}[H(-z)]_+
 \ \ge\ K_e(z)+uK_o(z)+R_0. \tag{1}
$$
Interpolate in u, use the actual conditional sign mean r and integrate. This proves the theorem. At .94 the radial reserve forces $s=1/2$ almost surely. Report 14 gives W alone, and W passes the test. D has only one orientation at each of its sixteen projective points, and is deliberately outside this hypothesis.

For **arbitrary** balanced laws let
$$
 D_o=([H(z)]_+-[H(-z)]_+)/2-K_o(z).
$$
Then (1) gives the exact lower estimate
$$
 (L-.94)/A^2\ge E_{\nu^2,Z}\left[K_e(c)+K_o(c)+R_0+|D_o|/4+rD_o\right].
$$
Thus an improvement requires a signed imbalance of the right direction, biased by the hinge mismatch, sufficient to exceed both the even and odd Gram contributions, the radial reserve and $E|D_o|/4$. It must also survive [79](../competitors/README.md), with its different angular loss. This leaves an explicit unresolved test on highly polarized populations, including single orientations over a continuum. Spectral splitting remains a separate issue.

## Exact proof details

[Generator](check.py) and [independent replay](replay.py) verify all [1,259 cells](cells.csv) on two full cubes, 379 for $u=-1/4$ and 880 for $u=1/4$. Let $w=(1+u)/2$ and $F=E-K_e-uK_o-R_0$. The three polynomials $F,F+wH(z),F+wH(z)+(1-w)H(-z)$ are all lower bounds for the slack. Each ordinary leaf uses a convex combination of two successive polynomials indexed from zero by start, with the payment column giving the weight on the second. The recorded minimum coefficient in multidegree $(8,8,4)$ is positive. Use the split rule, integer Bernstein generation, independent homogeneous substitution and prefix coverage proof of [79 §2](../competitors/README.md#2-exact-arithmetic-and-local-remainder).

There are nine local leaves per cube. Write $a_*=707106781/10^9$. Both radial coordinates lie within e of $a_*$ and z within e of the indicated endpoint in the cube. For each row below use $F+lH(z)+hH(-z)$, with $0\le l\le w$ and $0\le h\le1-w$.

| contact | u | e | l | h |
|---|---:|---:|---:|---:|
| W0 at 0 | −.25 | .002 | $.35+2(s+t-1)$ | .075 |
| W0 at 0 | .25 | .002 | $.425+2(s+t-1)$ | 0 |
| W+ at 1 | −.25 | .001 | .375 | .165 |
| W+ at 1 | .25 | .001 | .625 | .365 |

Both checks verify vanishing value and radial derivatives at the endpoint, $x=y=1/\sqrt2$. Bernstein bounds prove strict inward angular derivative on the neighborhood and strict diagonal dominance with positive diagonals for the radial Hessian throughout. Integrate first on the endpoint face from its minimum, then inward in z. The listed payments stay within their permitted intervals. No numerical optimizer, eigenvalue tolerance or derivative sampling is used for validation.

[Check log](check.log) · [Second reader](replay.log) · [Lean sign algebra](Bias.lean) · [Lean log](lean.log)
