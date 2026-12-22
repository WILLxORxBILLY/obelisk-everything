---
title: The common Gram residual at the critical diameter
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/witness-checkpoints.md
  - theory/acquisition/critical-quartic-joint.md
  - engine/coherent_bridge/verify_quartic_projection_face.py
  - engine/coherent_bridge/verify_quartic_residual_dual.py
---

# The common Gram residual at the critical diameter

Use the [joint moment domain](critical-quartic-joint.md) at $h=\sqrt2$. Keep both order-twenty moment pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$, the normalization $S(|P|^2)=I_2$, the positive-port phase gauge, and $1/2\le s\le2/3$. All contractions below are from the same finite realization. The compact moment domain includes singular Gram matrices. The [physical residual from the Cursor closeout](prescribed-witness-spectrum.md) concerns $F$. Here the operator is the nine-filter $X_9$ and the desired bound includes the transfer allowance $\kappa D$, $\kappa=11/2700$.

## Exact inequality joining all slices

Let $Z=[U,V]$, $H=Z^*Z$, $X_9=UU^*-VV^*$, $w=Vq$ with $\|q\|=1$. Write $l=U^*w$, $m=V^*w$, $p=U^*X_9w$, $n=V^*X_9w$. Maximization in the old auxiliary $k$ is exact at $k=p$ since $\|p\|\le\sqrt{s}$. Put $\zeta=(X_9+2I/3)w=Zb$, $b=(l,2q/3-m)$, and
$$
 E=\zeta^*(I-ZZ^*)\zeta=b^*H(I-H)b,\qquad R=n+2m/3-2q/9.
$$
The nine-filter Schur map $\Phi_9$ is positive with $\Phi_9(I)\preceq I$. Port orthogonality gives $ZZ^*=\Phi_9(uu^*+vv^*)\preceq I$. Thus $0\preceq H\preceq I$, including on singular faces. The exact joint quartic is
$$
 \boxed{\mathcal P=4(2/3-s)/27+\kappa D-2\|R\|^2-E .}
$$
Indeed $(8\lambda+4)/9-\lambda^2(\lambda+1/3)=(1-\lambda)(\lambda+2/3)^2$. In the resulting norm use $I-X_9=I-ZZ^*+2VV^*$ and complete the negative-port square with $q^*V^*\zeta=w^*\zeta$. The identity keeps the component of the physical residual outside the filtered port channels. The executable switch `--residual --restrict-cross --export-only --export residual.smt2` emits the strict violation test without sampling any slices. Reconstruction is exact for these moment constraints. Only the later implication to the physical witness uses $|F-F_9|\le\kappa D$.

For a further uniform exclusion set $g=1-\|H\|$ and $x=w^*\zeta$. Then $E\ge g\|\zeta\|^2\ge g x^2/s$ and $\|R\|^2\ge(x-2/9)^2$ by projection onto $q$. Minimizing the sum of these scalar quadratics gives
$$
 2\|R\|^2+E\ge \frac{8g}{81(2s+g)}.
$$
For example the entire joint region $3/5\le s\le2/3$, $\|H\|\le2/3$ obeys the quartic bound strictly: its remainder is at least $8/405$ whereas its right side is at most $4/405+11/1500$ using $D\le9/5$ proved below.

## Every tuple with zero complementary energy

Let $P_0=uu^*+vv^*$, and $L(G)$ denote the discarded nine-factor Blaschke product. For the exact resolvent map $\Phi$,
$$
 I-ZZ^*=\Phi(I-P_0)+\Phi(L(G)P_0L(G)^*).
$$
If $E=0$, both nonnegative quadratic forms vanish. The first, using the exponentially weighted unitary-orbit formula and continuity, puts $e^{itG}\zeta$ in $\operatorname{ran}P_0$ at every $t\ge0$. Its span is the span of the distinct nonzero level projections of $\zeta$, by independence of the exponentials. Thus $\zeta$ occupies at most two levels. The second term at $t=0$ gives $P_0L(G)^*\zeta=0$. As $L(G)^*\zeta$ is in the orbit span, it vanishes. Each occupied level of $\zeta$ is therefore a filter node.

If two levels occur, their two projected vectors span $\operatorname{ran}P_0$. Both ports are supported on these axes and $X_9=X$ on their span. The [exact checker](../../engine/coherent_bridge/verify_quartic_projection_face.py) proves $F_9\le-D/12$ for all 45 unordered node pairs with repetition. For normalized nodes $y_1\le y_2$, write $v=(1,t)/\sqrt{1+t^2}$, $u=(t,-1)/\sqrt{1+t^2}$ with $0\le t\le\infty$ after diagonal phases and the gauge. At zero cross mass the phase is immaterial. At a repeated level the integrated effect is the identity. Here $X^2$ is scalar on the plane, with value $[(t^2-1)^2+4t^2|K(hy_1,hy_2)|^2]/(1+t^2)^2$. Clearing $(1+t^2)^4$ in $-F_9-D/12$, compactifying $t=x/(1-x)$, and isolating all roots on the closed interval proves the bound, including both endpoints.

For one occupied node, $V^*\zeta$ is proportional to the conjugate filter column $f(y)$ there. This column is unit and $|f(y)^*q|^2=|c(hy)|^2\le27/40$. Indeed with $z=(hy)^2$, the last bound reduces to $27z^2-94z+83>0$. Also $D\le9/5$, since $\operatorname{Tr}W\le9/10$ reduces to $101z^2-382z+369>0$ and the port trace mass is two. Project $R$ perpendicular to $f(y)$. Then
$$
 2\|R\|^2\ge(8/81)(1-27/40)
 \ge 4(2/3-s)/27+\kappa D+1/13500 .
$$
This includes $\zeta=0$. More generally for any node $y$, if $\|(I-P_{hy})\zeta\|\le\epsilon$ with $P_{hy}$ the spectral projection, the projected vector changes by at most $\epsilon$. The lower bound on its doubled squared norm loses at most $8\epsilon/9$. Hence $\epsilon\le1/24000$ certifies $\mathcal P\le-1/27000$ with no hypothesis on $E$.

Consequently $E=0$ implies $\mathcal P\le0$. Equality there requires $D=0$, the balanced opposite-endpoint measure. The established local estimate $F\le-D/18$ at small $D$ gives $\mathcal P\le(-1/18+2\kappa)D$ there. Compactness of the full normalized moment domain now rules out even a sequence of positive quartic values with $E\to0$: away from that local set its limit would have $E=0$, $D>0$, $\mathcal P\ge0$. This final compactness exclusion supplies no numerical cutoff in $E$.

## Why the complementary term is needed

Take normalized levels $(-1,0,0,1)$, $v=(\sqrt{9/20},\sqrt{1/10},0,\sqrt{9/20})$ and $u=(\sqrt{9/20},0,\sqrt{1/10},-\sqrt{9/20})$. All levels are interpolation nodes. Direct contraction gives $s=29/45$, $D=2/45$, $F=F_9=-79/13500$, and $E=97/13500$. The exact quartic is $-689/121500$. Dropping $E$ gives $46/30375>0$. Therefore no proof based only on the other squared norm and the exact allowance can hold throughout the joint domain.

## A uniform dual inequality with positive complementary energy

For fixed negative locations $y_i$ and masses $b_i>0$ write $f_i=f(y_i)$, $c_i=f_i^*q$, $T_i=f_if_i^*$, $z_i=u_i^*v_i$. Then $B=\sum b_iT_i$, $C=\sum z_iT_i$, $\sum z_i=0$, $\sum|z_i|^2/b_i\le1$. For any nine-vector $t$ let $M$ be the Hermitian part of $[(t^*f_i)(f_i^*f_j)c_j]_{ij}$. If $M+\rho\operatorname{diag}(1/b_i)\succeq0$ on $\mathbf1^\perp$, $\rho\ge0$, then $\Re(t^*C^*Cq)\ge-\rho$ for all compatible ports. Using $2\|R\|^2\ge4\Re(t^*R)-2\|t\|^2$ in the identity gives
$$
 \mathcal P\le4(2/3-s)/27+407/48600+2\|t\|^2
 -4\Re[t^*(-Bm+2m/3-2q/9)]+4\rho .
$$
This uses the established looser bound $D\le37/18$. The [rational dual checker](../../engine/coherent_bridge/verify_quartic_residual_dual.py) verifies the upper bound below $-8/1000$ at normalized centers $(-1,-2/5,1/5,1)$ and masses $(14,38,35,13)/100$ with $\rho=3/200$, $\|t\|<1/5$. Fractional Schur pivots are strictly positive on $\mathbf1^\perp$.

Under a mass change of $\ell^1$ size $e$, $s,B,m$ change by at most $e$ in absolute, operator or vector norm. The diagonal bound on $z$ costs at most $\rho(1+e/\min b_i)$. The total increase in the displayed upper bound is at most $e(4/27+4(8/3)/5+4\rho/\min b_i)$. One can also move all negative locations by at most $d$ in normalized units, splitting masses inside each band. Snap the bands to their centers, leaving other levels in place. This changes $w$ by at most $2d$. The unitary integral and $\|uu^*-vv^*\|=1$ give $\|X-X'\|\le2\sqrt2 d$. Each Blaschke factor is a contraction with physical-coordinate derivative at most one. From $X_9=X-LXL^*$ it follows that $\|X_9-X'_9\|\le22\sqrt2 d$. Telescoping the powers and the two copies of $w$ costs at most $[(11/3)22\sqrt2+16/3]d<122d$ in $F_9$. Keep the same global upper bound on $D$ before and after snapping, so no continuity estimate for its gauge is needed. The checker obtains $\mathcal P<-1/1000$ for **all** orthogonal positive ports and finite multiplicities when $e\le1/500$ and $d\le1/100000$, including arbitrary positive-only levels. These are radii for this particular quartic certificate.

The unresolved inequality is $2\|R\|^2+E\ge4(2/3-s)/27+\kappa D$ on the remaining joint domain with $E>0$. The original three moment checkpoints and the transferred physical-form certificates are recorded in the [source consolidation](witness-checkpoints.md).

A separate [all-spacing two-negative-level certificate](critical-two-negative-levels.md) removes the entire $\operatorname{rank}B\le2$ locus and supplies an explicit dimension-uniform bound in the negative mass outside the two heaviest levels.

To reproduce the joint query, run the following with z3-solver installed.

```sh
python engine/coherent_bridge/critical_quartic_smt.py --residual --restrict-cross --export-only --export residual.smt2
```

With z3-solver 5.4.1 its SHA-256 is `1a474f8fcdf68691468743a002f9f2eb13ba1251748d566aa34e2dbd4a760016`. Substitution of the previous three-level regression symbol into the generated residual query reproduces $\mathcal P=-29812/1476225$ exactly.
