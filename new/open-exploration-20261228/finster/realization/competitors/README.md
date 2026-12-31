# 79 · An all-radius theorem from the actual angular support

[Price and harmonic lift, 16](../../support/codes/README.md) · [Radial equality, 14](../../support/triples/README.md) · [Split comparison, 25](../../joint/tube/README.md) · [Three-angle obstruction, 64](../../bridge/obstruction/README.md) · [Six versus seven, 68](../../consistency/extension/README.md)

**Theorem.** At $\kappa=7/172$ impose balanced spectra on the positive-trace part, with arbitrary radii and orientations. Require that two independent projected planes almost surely have bivector cosine
$$
 m\in\mathcal C=\{-1\}\cup[-3/5,1/5]\cup[9/10,1].
$$
There is **no constraint on the wedge** besides being actual planes. Then the sharp global price on this class is $S+\kappa T=47/2752$, attained just by W or D up to common unitary. This includes radius–orientation dependence, continua of orientations, unbounded radius, non-star supports and arbitrary weights. A second statement below gives a quantitative inequality with explicit debits for forbidden angles and arbitrary spectral splittings.

This uses order two with a positive kernel on the restricted domain. The two forbidden intervals have a specific purpose. At the false lower optimizer of 64 the negative angle $-(1+\ell)/(1+5\ell)$ lies in $(-1,-.6)$, and unrestricted positive kernel tests miss the obstruction. By contrast, whole-population eligibility for the present theorem can be tested directly on actual support pairs. No common marginal pair supplied by a different experiment is used. There is no order-two assertion on the whole domain.

## 1. The certificate

Apply [15](../../support/mixed/README.md) to mean-trace-one measures, keeping the squared-positive-trace probability on normalized shapes of trace four. Denote this probability by $\mu$. The normalized target for $L=64(S+\kappa T)/(1+4\kappa)$ is $.94$. Multiply shape lower bounds by the square of the total positive squared-trace weight for the physical comparison. The physical equality requires trace one by Jensen.

Write the shape as $X=I+RU$ for a traceless Hermitian involution U with oriented plane $\alpha$, and the second shape as $Y=I+TV$. Here T in a radius formula is a radius, separate from the physical size. Define
$$
 x=1/R,\quad y=1/T,\qquad s=x^2,\quad t=y^2,\qquad
 m=\alpha\cdot\alpha',\quad d=|\alpha\wedge\alpha'|.
$$
Set $A=E_\mu R^2$, $d\nu=R^2\,d\mu/A$. Finite price implies $A<\infty$ by [19](../../support/rank/README.md). By the balanced pair formula in 16 and convexity of the positive part, the pair price C satisfies
$$
 st(C-.94)\ge E+[H+d^2]_+,\qquad
 E=.14(1-s)(1-t)-.94 st,\qquad H=s+t-1+m^2+2xym .
$$
Indeed the signs $m\pm d$ give the two hinges and their remaining variance contribution is nonnegative. The clipping here is after averaging the two inputs.

Let $b(s)=((2s-.9)^i)_{i=0}^4$. Using the three exact positive definite rational [matrices](zonal.json) in order, put $k_j=b(s)^TM_jb(t)$ and
$$
 K=k_1m+k_2(5m^2-1)/4+k_3(7m^3-3m)/4,\qquad
 V=(5k_2+21mk_3)/12.
$$
Then $K+Vd^2$ is PSD on the whole space of marked planes. Indeed this is the uniform average of K at $m+dZ$ for $Z$ uniform on $[-1,1]$. The three normalized zonal polynomials on the four-sphere lift by [16 §3](../../support/codes/README.md#3-harmonic-lift-in-every-degree), and the three radial kernels multiply them by tensor products. Use $E Z^2=1/3$. This average is an algebraic identity for a kernel. It introduces no new shared random draw into the action.

Put
$$
 P=.0001[(s-t)^2+(s-.4)^2(s-.5)^2+(t-.4)^2(t-.5)^2].
$$
**Directed rational certificate.** For every $x,y\in[0,1]$ and every $m\in\mathcal C$ there exists $0\le\lambda\le1$ with
$$
 F+\lambda H\ge0,\qquad \lambda\ge V+.001,\qquad F=E-K-P. \tag{1}
$$
This is simultaneous control of the wedge coefficient and the radial loss. Hence
$$
 L-.94\ge A^2 E_{\nu^2}\big[K+Vd^2+P+.001d^2\big]\ge
 A^2\left(.0002\operatorname{Var}_\nu(s)+.0002 E_\nu (s-.4)^2(s-.5)^2+.001 E_{\nu^2} d^2\right).
$$
Both the nonnegative Gram term and the variance use independence from the same law. Equality forces one constant squared radius 2 or $5/2$. [14](../../support/triples/README.md) gives precisely W or D. Conversely their cosines are in $\mathcal C$ and each reaches $.94$. In contrast a generic mixture of the two laws need not even obey this angular hypothesis.

One concrete family beyond a fixed star starts with the sixteen D directions $u_i$ in $e_0^\perp$. Use the planes $e_0\wedge u_i$ and replace the first direction by a cloud
$$ (\cos\phi\ e_0+\sin\phi\ b)\wedge u_1,\qquad
 b\in e_0^\perp\cap u_1^\perp,\quad |b|=1,\quad 0\le\phi\le1/5 $$
with one fixed b. Within this cloud $m\ge\cos(1/5)>.9$. Against any other atom the old angle is multiplied by $\cos\phi$. All hypotheses survive. With positive mass on the other fifteen and nonzero rotations represented, there is no common line because the other planes already pin $e_0$. The radius may be an arbitrary function of the rotation, including marks on both sides of $5/2$.

## 2. Exact arithmetic and local remainder

[Generator](check.py) and [independent reader](replay.py) verify all 12,302 [leaves](cells.csv). A numerical semidefinite fit suggested the three matrices, after which the contact equations were imposed over the rationals. Only the delivered rational matrices and exact comparisons enter the proof.

Start with the three intervals in $\mathcal C$ in displayed order, crossed with $[0,1]^2$ in $x,y$. A bit selects the lower or upper half of the coordinate maximizing twice the x or y width, or once the m width. Break ties in x,y,m order. At 12,264 ordinary leaves the payment column is a rational $\lambda\in[0,1]$. The last column is the positive minimum Bernstein coefficient of both polynomials in (1) written with zero right-hand side, in multidegree $(8,8,3)$ after mapping that leaf to the unit cube. The degenerate angular interval is permitted. The generator uses integer de Casteljau subdivision. The reader reconstructs each address separately. For each coordinate with interval $[l,h]$ and degree n it substitutes $(l+h u)/(1+u)$ and multiplies by $(1+u)^n$. Dividing the resulting coefficient at index j by $\binom n j$ gives the Bernstein coefficient. It also verifies prefix disjointness and total dyadic mass one on each root, and uses characteristic coefficients for the matrix signs.

The other 38 leaves lie in six analytic neighborhoods. For $a=.5$ or $.4$ let $r=10^{-9}\lfloor 10^9\sqrt a\rfloor$. Both radial coordinates lie in $[r-.002,r+.002]$. Use the following table for the angular interval and payment.

| Tag | a | Angular interval | Payment |
|---|---:|---|---|
| W+ | .5 | $[.998,1]$ | 1 |
| W− (W- in file) | .5 | $\{-1\}$ | 1 |
| W0 | .5 | $[-.002,.002]$ | $.425+.48(s+t-1)+.675m$ |
| D+ | .4 | $[.998,1]$ | 1 |
| D− (D- in file) | .4 | $[-.6,-.598]$ | 0 |
| D0 | .4 | $[.198,.2]$ | $67/150+.8(s+t-.8)$ |

The checkers verify the range of the payment and the second inequality of (1) in the whole neighborhood, with one redundant check skipped by the generator. For W− the second test is needed only for the delivered polynomial extension to $d^2>0$, since $m=-1$ forces $d=0$. The independent reader checks this extension too. Set $G=F+\lambda H$. At $x=y=\sqrt a$ and the contact value of m, G and both radial derivatives vanish. For W0 the angular derivative vanishes as well. For W0 the full three-dimensional Hessian is positive definite throughout the box. For every other tag the radial Hessian is positive definite and, when angular motion is present, the derivative into the interval is strictly positive. The tests bound each diagonal from below by its least Bernstein coefficient and the magnitudes of all competing entries from above by their largest absolute coefficients. Strict diagonal dominance gives the Hessian claim. Thus integration along the radial segment followed by angular monotonicity, or the full segment in W0, proves (1) with no Taylor terms omitted.

The two active contacts with fractional payment do not have a common multiplier. At W0 the angular part of the support is free to move through zero. Keeping the mixed derivatives in its three-variable Hessian is essential to this check.

## 3. A weighted test for arbitrary spectra and arbitrary angles

On each normalized shape order eigenvalues as $1+R\pm p,1-R\pm q$, with $R\ge1$, $0\le p\le1+R$, $0\le q\le R-1$. Choose the two group subspaces measurably at zero. Use the same $A,\mu,\nu$ as above with this R. In compact units write
$$
 Z=xX=xI+U+D,\quad e^2=\tau(D^2)=x^2(p^2+q^2)/2,\quad
 \tau=\operatorname{tr}/4,\quad w=1-s,\quad g=\sqrt{\det Z}.
$$
The second point has corresponding primed quantities. Thus $0\le g\le w\le1$ and $\tau D=\tau(UD)=0$, $UD=DU$. Charge a pair only when the signed comparison fails, by
$$
 J=\left[K+Vd^2+P+.001 d^2 - E -[H+d^2]_+\right]_+.
$$
This local function vanishes throughout $\mathcal C$ by (1), for every radius and wedge. It is evaluated on the actual joint population. In particular the two forbidden intervals need not be deleted in their entirety. Then
$$
 \boxed{\frac{L-.94}{A^2}\ge E_{\nu^2}(K+Vd^2+P+.0005 d^2-J)
 - .14\left[(E_\nu w)^2-(E_\nu g)^2\right]-128054 E_\nu e^2 .} \tag{2}
$$
For meeting planes almost surely, replace 128054 by 54. The determinant difference is retained because the relative perturbation of a small eigenvalue can be arbitrarily large. Thus in (2) the radial and angular gains can pay for violations in either interval and spectral splitting. The large coefficient is conservative.

**Proof.** Denote the first two moments of product root moduli in compact units by $M,Q$. Homogeneity gives $st C=.86Q-.72M^2$. Its two lower bounds are $.14gg'$ by AM–GM, and
$$
 \tfrac12\tau(ZZ'ZZ')-.36(2M^2-Q)
$$
by triangularization. Apply [25 §2](../../joint/tube/README.md) after compact scaling, writing $p_0=xp,q_0=xq$. The bound from pairing is
$$
 2M^2-Q\le (w+p_0q_0)(w'+p'_0q'_0)+\delta\delta'
 \le ww'+6(e^2+(e')^2),
 \quad\delta=(1-x)p_0+(1+x)q_0 .
$$
Indeed $p_0q_0\le e^2\le2$ and $\delta\le\sqrt8 e$. The two linear terms in the half trace have total magnitude at most $8(e+e')d$ by the block expansion of 25. Its coefficient for D becomes $2xy+2y+4|m|$ in these units. For the higher terms interpolate both splits from zero along a common segment. Every factor has operator norm at most four. The six choices of two differentiated slots bound the second derivative divided by two by $8(e^2+(e')^2+4ee')\le24(e^2+(e')^2)$ by trace Cauchy. This bounds the integrated remainder. The unsplit half trace minus $.36ww'$ is $.14ww'+H+d^2$. Thus
$$
 st C\ge .14gg'+[H+d^2]_+ - 27(e^2+(e')^2) -8(e+e')d .
$$
Use $8(e+e')d\le.0005d^2+64000(e^2+(e')^2)$ and integrate to get (2). This argument allows all ranks including singular products and requires no choice of a particular root branch.

**Scope.** On balanced laws unrestricted angles can still debit J. On arbitrary spectra the split and determinant debits can also dominate. No claim of unrestricted nonnegativity of (2) is made. The optimality and equality assertions pertain to §1. No extra interpretation of the angle law as a physical clock is used.

## 4. Reproduction

Use Python 3.12, SymPy and NumPy with assertions enabled. The first script regenerates the exact cell table, the second reads it independently. The display data sample the radial diagonal with zero wedge and do not decide any continuous inequality. The [formal controls](Sector.lean) cover the angle identity, wedge charge and radial reserve, with Mathlib on LEAN_PATH.

~~~sh
set -eu
tmp=$(mktemp -d)
for name in check replay contacts
do
  python3 -B "$name.py" > "$tmp/$name"
  cmp "$tmp/$name" "$name.log"
done
lean -j1 Sector.lean > "$tmp/lean"
cmp "$tmp/lean" lean.log
~~~

[Generator output](check.log) · [Independent output](replay.log) · [Lean](lean.log) · [Angular data](contacts.csv)
