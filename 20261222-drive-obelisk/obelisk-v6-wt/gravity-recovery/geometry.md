# What one metric would have to explain

Use signature $(-,+,+,+)$, $R_{bd}=g^{ac}R_{abcd}$, and geodesic deviation $J''=-KJ$ with $K_{AB}=R_{A k B k}$. The [conformal appendix](conformal.md) follows the opposite signature of the algebraic source. A global sign flip of the metric leaves the covariant Ricci tensor unchanged and reverses the numerical sign of sectional curvature in the constant-curvature formula.

## Light as a source

For a real electromagnetic two-form $F$, write
$$
T_{ab}=\lambda\left(F_{ac}F_b{}^c-\tfrac14g_{ab}F_{cd}F^{cd}\right),\qquad \lambda>0.
$$

For a null tangent $k$ take an oriented orthonormal screen $e_1,e_2$ in $k^\perp/\langle k\rangle$. Put $q_A=F(k,e_A)$. The covector $F(k,\cdot)$ annihilates $k$. Its metric dual has only screen and null-$k$ parts, so
$$
T(k,k)=\lambda(q_1^2+q_2^2).
$$
Along $e_0\pm e_3$ these squares are exactly the two [Obelisk null generators](../chatgpt-intake/core/ObeliskV6/Bridges/NullEnergy.lean). The normalization is $T_{00}=\lambda\sum F_i^2/2$ in an orthonormal frame. Rescaling an affine tangent by $c$ multiplies the flux by $c^2$, as required for a second derivative.

## Exact plane realization

Given two smooth profiles $q=(p(u),q_2(u))$, the [quantum probe](loop.md) gives the relative width equation $j''=-\gamma^2|q|^2 j$ in the selected branch. On a patch with $j>0$, choose the metric and field
$$
ds^2=-2du\,dv+j(u)^2(dx^2+dy^2),\qquad
F=j(u)du\wedge(p(u)dx+q_2(u)dy).
$$

This is the geometric identification under plane symmetry. The vector $\partial_u$ is affine null and $j^{-1}\partial_x,j^{-1}\partial_y$ are parallel on this ray. Thus the prescribed profiles are measured field components. The two-form is closed since every derivative of its coefficients is proportional to $du$. The only raised components up to antisymmetry are $F^{vA}=-q_A/j$, so $\partial_a(j^2 F^{ab})=0$. The nonzero Christoffel symbols up to symmetry have $\Gamma^A_{uB}=(j'/j)\delta^A_B$ and $\Gamma^v_{AB}=jj'\delta_{AB}$. Direct contraction gives
$$
T_{uu}=\lambda|q|^2,\quad R_{uu}=-2j''/j=2\gamma^2|q|^2,\quad R=0,
$$
with all other components of $T$ and Ricci zero. Hence the entire Einstein–Maxwell system holds here with zero cosmological constant and
$$
\kappa=8\pi G_*=\frac{2\gamma^2}{\lambda}.
$$
This is a realization of a classical family. See [van Holten, The gravity of light-waves](https://arxiv.org/abs/1809.04309). Its usefulness is the common normalization with the [spherical response](spherical.md). It gives no absolute value of $G_*$.

**An exact nonuniqueness test.** Set $K=\gamma^2|q|^2 I+S(u)$ with $S$ arbitrary symmetric trace-free. In two transverse coordinates $X$, take
$$
ds^2=-2du\,dV+dX^\top dX-X^\top K X\,du^2,\qquad F=du\wedge q\cdot dX .
$$

Now $R_{AuBu}=K_{AB}$ and $R_{uu}=\operatorname{tr}K$. The stress tensor and Maxwell equations are unchanged. When $S=0$, the change $X=jx$, $V=v+jj'|x|^2/2$ gives the preceding metric. Thus identical light and identical initial area acceleration on the central parallel pencil coexist with arbitrary vacuum tides. The [paired shear measurements](screens.md) distinguish these possibilities. A model must predict which $S$ occurs given suitable gravitational initial and boundary data.

## Extending the response to every direction

Suppose the measured pencils in all directions at every event come from **one** Lorentzian metric, its Levi-Civita connection and affine geodesic deviation. On a pencil initialized with $J=I,J'=0$ assume the observed normalized area obeys
$$
-A_0''(0)=2\gamma^2 |q|^2.
$$
This would follow from the probe's local trace if one could justify the physical identification in each direction. It must be applied to initially parallel pencils. Even for $J=jI$, $-A''/A=-2j''/j-2(j'/j)^2$, so arbitrary expanding cuts give an extra term.

Geodesic deviation makes this assumption equivalent to $\operatorname{Ric}(k,k)=\kappa T(k,k)$. Nine null directions per point suffice by the [symmetric-form lemma](conformal.md), giving $\operatorname{Ric}-\kappa T=\phi g$. With constant $\kappa$ and conserved stress, contracted Bianchi gives $d\phi=dR/2$. Thus on a connected patch
$$
\mathcal G+\Lambda g=\kappa T,\qquad \mathcal G=\operatorname{Ric}-\tfrac12 Rg,\qquad \Lambda=R/2-\phi .
$$
This last argument is classical, as in [Jacobson’s equation of state](https://arxiv.org/abs/gr-qc/9504004). The hypotheses carry substantial dynamics. This argument neither derives the existence of the common metric nor makes a radiation coupling universal.

### An electric exterior as a check on coefficients

In a static spherical patch with $f>0$ use
$$
ds^2=-e^{2d(r)}f(r)dt^2+dr^2/f(r)+r^2d\Omega^2,\qquad F_{tr}=Qe^d/r^2.
$$
The electric flux parameter $Q$ uses the displayed normalization. The source-free Maxwell equations hold and $T^a{}_b=\lambda Q^2\operatorname{diag}(-1,-1,1,1)/(2r^4)$. Equating the radial and temporal mixed entries of $\operatorname{Ric}-\kappa T$ gives $2fd'/r=0$. Set the constant $d$ to zero by rescaling time. Comparing angular and temporal entries gives
$$
\tfrac12 f''+(1-f)/r^2=2\gamma^2 Q^2/r^4,\qquad
f=1-2\mu/r+\gamma^2Q^2/r^2-\Lambda r^2/3.
$$
Indeed the homogeneous powers of $f-1$ are $r^{-1},r^2$ and a particular solution is $\gamma^2Q^2/r^2$. These are the Reissner–Nordström coefficients in the chosen units, with $\mu$ free in this static problem. See [Balakin, van Holten and Kerner](https://arxiv.org/abs/gr-qc/0009016) for the charged exterior. [check.py](check.py) recomputes all components and confirms that deleting the charge term leaves residual $-2\gamma^2Q^2/r^4$ in the transverse equation.

## How much curvature can areas see?

At one event an algebraic Riemann tensor is a symmetric form $C$ on the six bivectors ordered $01,02,03,23,31,12$, subject to $C_{03}+C_{14}+C_{25}=0$ with zero-based **matrix** indices. Take the 20 upper entries in row order omitting $(2,5)$. Use nine null tangents $k=(1,n)$ with $n$ in order
$$
+x,-x,+y,-y,+z,-z,\ (3,4,0)/5,\ (0,3,4)/5,\ (4,0,3)/5.
$$
In each screen let $a$ be the first spatial basis vector perpendicular to $n$ and $b=n\times a$. With $W$ having columns $a\wedge k,b\wedge k$, the measured tidal matrix is $W^\top C W$. The [area protocol](screens.md) gives its trace and the two contrasts $K_{11}-K_{22},2K_{12}$. The geometry behind that split is standard in [Fleury, Larena and Uzan](https://arxiv.org/abs/1508.07903).

Form the linear observation matrix with nine traces, then both contrasts in order on each of the first five rays, then $\operatorname{Ric}_{00}$ from the negative initial normalized volume acceleration of an independent initially parallel timelike three-dimensional pencil. [Exact rational elimination](check.py) gives

| Rows included | Rank |
|---|---:|
| Nine null traces | 9 |
| Ten shear contrasts alone | 10 |
| Together | 19 |
| Together with timelike datum | 20 |

The final determinant in the specified order is $16698832846848/15625$. Constant-curvature $C=\operatorname{diag}(-1,-1,-1,1,1,1)$ gives zero on **every** null screen because $g(k,k)=g(k,a)=g(k,b)=0$. Its Ricci tensor is $3g$. The rank therefore identifies the entire invisible direction. This is an algebraic result at one event. It leaves differential compatibility, noisy estimation and gravitational evolution to be established separately.

## A concrete count readout

Place endpoints on a square grid of spacing $1/m$, each paired with an exterior partner that always stays outside the aperture. Use a finite patch large enough to contain every aperture sampled. For independent Bell pairs the crossing entropy is one bit per split pair, the saturation example in [CutBits.lean](../chatgpt-intake/ObeliskV6/Analysis/Information/CutBits.lean). Count endpoints in the parallelogram $J_B[0,1)^2$. Averaging over a common uniform shift of the grid in one fundamental cell gives exactly $m^2|\det J_B|$ by tiling the plane and integrating the indicator. The unaveraged normalized error is $O(1/m)$ for bounded perimeter, since only cells in a boundary strip of width $\sqrt 2/m$ can disagree. A sufficient refinement for the cubic contrast is therefore $m|t|^3\to\infty$. For the [two pulses](pulse.html) the aligned $10\times10$ midpoint grid gives the exact counts at exit and unit drift.

This example supplies an explicit measurement model with an imposed grid and aperture geometry. It does not generate that geometry, the entropy per unit physical area, or a thermal state from the words alone. The cutoff, clocks and state remain material assumptions.

