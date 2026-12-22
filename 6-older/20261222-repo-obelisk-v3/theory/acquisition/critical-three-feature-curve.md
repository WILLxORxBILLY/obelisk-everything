---
title: The actual completion feature curve and a budget-preserving midpoint comparison
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-joint-completion.md
  - theory/acquisition/critical-arbitrary-three-energy.md
  - theory/acquisition/critical-midpoint-high.md
  - engine/coherent_bridge/verify_critical_three_feature_curve.py
---

# The actual completion feature curve and a budget-preserving midpoint comparison

At $\eta=2\sqrt2$, for admissible three-negative-level data, the completed-square formula admits an exact endpoint-frame reduction. Two additional sign regions follow:

* The entire coherence-budget range $\chi=\sum |\gamma_i|^2/b_i\le2/25$ has $\mathcal M\ge167/1215000$ for every completion. The argument uses the same weighted coherence budget in the residual projection and the phase-sensitive defect estimate. It extends to any finite negative support.
* In the surviving three-level domain, take the maximum displacement from $(-1,0,1)$ at most $10^{-9}$ and gauge moment $g\le19/20$. Then $\mathcal M>1/200000$ for every admissible mass triple, every feasible complex coherence, and all completions. If the middle mass is at most $3/4$, the displacement can be as large as $1/25000000$. The comparison preserves the positive-core norm and spare mass, including zero spare mass.

The audited midpoint theorem, the two off-node tubes from the parent, and the prior uniform exclusions are inputs. The full arbitrary-spacing domain was open when this note was written. *(Updated 2026-12-05.)* It is now claimed closed by [`critical-three-budget-closure.md`](critical-three-budget-closure.md) (at $\eta=2\sqrt2$, any three negative levels, $1/2\le s\le2/3$; local receipt, no independent audit yet). The unrestricted-support quartic and smaller diameters remain open.

## Sign convention and the actual curve polynomial

On the saved off-node symbol with negative levels $(2/3,7/10,3/4)$, equal negative masses, coherence $(3/20,0,-3/20)$ and completion at $Y=-2/3$, the certified difference is $1/40000<F_9-F<1/38000$. The **negative filtered-minus-physical margin** in the parent refers to
$$
 (-F_9-\kappa D)-(-F-\kappa D)=F-F_9
 \in(-1/38000,-1/40000)
$$
on that very symbol, with the same actual $D$. Its full filtered margin exceeds $2/5$ and physical $F<0$. The old projection obstruction on the $49/50$ tube is a different symbol. The checker replays the signed difference.

Keep $r=1-\chi$, all the core quantities of the [joint completion formula](critical-three-joint-completion.md), and the exact phase-gauged coherence budget. Let $J=i\sqrt2$, $a_Y=f(Y)^*l$, $b_Y=f(Y)^*j$, $c_Y=f(Y)^*e$ and $t_Y=\chi+r|\tau_Y|^2$. Then
$$
 \mathcal M=C+r\left(t_Y|a_Y|^2-2\Re(\bar a_Y b_Y)-\kappa|c_Y|^2/2\right),
$$
which includes all three filtered energy terms and actual defect. Multiplying by $t_Y$ and completing the square gives
$$
 t_Y\mathcal M=t_Y C+r|t_Y a_Y-b_Y|^2-r|b_Y|^2-\kappa r t_Y |c_Y|^2/2 .
$$
At $t_Y=0$ one has $\chi=0$, $r=1$, $\tau_Y=0$, and $l=j=0$. Use the unmultiplied identity $\mathcal M=C-\kappa|c_Y|^2/2$, covered by the low-budget argument below. At $r=0$, the exact test is $C\ge0$ and $t_Y=1$. Neither case is eliminated by division.

For each core level the common row satisfies
$$
 (1+J(Y-y_i)) f(Y)^* f(y_i)=1-\tau_Y\bar\tau_i .
$$
It is the same row in every projection. In particular $a_Y$ and $b_Y$ are its contractions against $(\gamma_i c_i)_i$ and $(\gamma_i U_i/b_i)_i$, respectively. Let $P(Y)=\prod_z(1+J(Y-z))$, $T(Y)=\prod_z J(Y-z)$ over the nine nodes and $A_9=|P|^2$. Write $a_Y=A/P$, $b_Y=B_0/P$, $c_Y=C_e/P$ with numerators of degree at most eight and $t_Y=N_t/A_9$ with $N_t=\chi A_9+r|T|^2$. The lifted completion-square polynomial after clearing $A_9^3$ is
$$
 C N_t A_9^2+r|N_t A-A_9 B_0|^2-r A_9^2|B_0|^2
 -\kappa r N_t A_9|C_e|^2/2.
$$
The two pure $|B_0|^2$ terms cancel on expansion, yielding the exact factor $N_t$ times the established degree-$\le36$ numerator
$$
 H_{36}=C A_9^2+
 r\left[N_t|A|^2-2A_9\Re(\bar A B_0)-\kappa A_9|C_e|^2/2\right].
$$
This polynomial identity keeps the equality at $N_t=0$. The sign there is checked on $H_{36}$ or the original margin. The remaining interference term uses the two simultaneous projections together with the same $\tau_Y$, rather than separately chosen squared magnitudes.

## Endpoint-frame constraint and a completion Schur test

The vectors $q$ and $e=f(-1)-\bar\vartheta f(1)$ span the endpoint feature subspace, with $\vartheta=(1+2J)/3$. The identity $q=(2+J)(f(-1)+\bar\vartheta f(1))/4$ gives $\|q\|=1$, $q^*e=0$ and $\|e\|^2=4/3$. Let $P_E=qq^*+3ee^*/4$. Denote the product of the two endpoint Blaschke factors by $\tau_E(Y)$. Projection of the full unit time kernel onto the span of its two endpoint kernels gives squared norm $1-|\tau_E(Y)|^2$ by the same telescoping kernel identity with just those two nodes. This span lies in the nine-feature space. Consequently the exact simultaneous constraints are
$$
 |f(Y)^*q|^2+\tfrac34 |c_Y|^2=1-|\tau_E(Y)|^2,\qquad
 \|(I-P_E)f(Y)\|^2=H_Y:=|\tau_E(Y)|^2-|\tau_Y|^2 .
$$
In particular the endpoint part vanishes from the perpendicular budget, and the defect projection and total feature norm cannot be chosen independently. At $Y=\pm1$ one has $H_Y=0$.

Write $a_E=f(Y)^*P_E l$, $b_E=f(Y)^*P_E j$, $l_\perp=(I-P_E)l$, $j_\perp=(I-P_E)j$. The first two are determined by $f(Y)^*q,c_Y$ and the core, for example $a_E=(f(Y)^*q)(q^*l)+3c_Y(e^*l)/4$. With $x=(I-P_E)f(Y)$ the two remaining projections are $(x^*l_\perp,x^*j_\perp)$ and have one Gram constraint
$$
 \begin{pmatrix}
 \|l_\perp\|^2 & l_\perp^*j_\perp & \overline{a_Y-a_E}\\
 j_\perp^*l_\perp & \|j_\perp\|^2 & \overline{b_Y-b_E}\\
 a_Y-a_E & b_Y-b_E & H_Y
 \end{pmatrix}\succeq0 .
$$
In particular,
$$
 |t_Ya_Y-b_Y|\ge
 \left(|t_Ya_E-b_E|-\sqrt{H_Y}\,\|t_Yl_\perp-j_\perp\|\right)_+.
$$
A joint bound can keep the same $x$ in the positive square and the cost $|b_Y|^2$. For fixed core and $Y$, set
$$
 \begin{split}
 Q_Y&=t_Y l_\perp l_\perp^*-l_\perp j_\perp^*-j_\perp l_\perp^*,\\
 z_Y&=(t_Y\bar a_E-\bar b_E)l_\perp-\bar a_E j_\perp,\\
 M_E&=C+r(t_Y|a_E|^2-2\Re(\bar a_E b_E)-\kappa|c_Y|^2/2).
 \end{split}
$$
Expanding the completed square and its negative cost together gives $\mathcal M=M_E+2r\Re(x^*z_Y)+r x^*Q_Y x$. A sufficient endpoint-frame certificate is
$$
 \begin{pmatrix}
 rQ_Y+\lambda I&r z_Y\\
 r z_Y^*&M_E-\lambda H_Y
 \end{pmatrix}\succeq0,
 \qquad \lambda\ge0 .
$$
The quadratic evaluation on $(x,1)$ equals the margin at the actual norm $\|x\|^2=H_Y$. The test also certifies the full ball of radius $\sqrt{H_Y}$ while preserving $a_E,b_E,c_Y$ and $t_Y$. Its active block is in the span of $l_\perp,j_\perp$ plus the scalar row. At $H_Y=0$ directly use $\mathcal M=M_E$; at $r=0$ use $C$. At the saved scalar-projection obstruction in the $49/50$ tube with $Y=1/7$, the exact checker certifies this matrix with $\lambda=1/100$. It bounds $\|Q_Y\|$ by $(t_Y+1)\|l_\perp\|^2+\|j_\perp\|^2$ and checks the scalar Schur complement using that lower eigenvalue bound on the top block. The uniform sign of the matrix on the entire remaining domain is unresolved.

## Uniform low-budget certificate with the common defect

The diagonal defects for positive-only and negative-only mass are $d_u(Y)=2/9+|c_Y|^2/2\le4/9$ and $d_v(Y)=4|f(Y)^*q|^2/3-4/9$. The second formula follows by expanding the endpoint sum in the defect weight, using $q=(2+J)(f(-1)+\bar\vartheta f(1))/4$. Thus the negative port contributes the exact diagonal total $D_v=4s/3-4/9$ and the positive diagonal total is at most $4/9$. The defect matrix in the $(u,v)$ basis is PSD, so its off-diagonal entry has modulus at most $\sqrt{d_ud_v}$. The off-diagonal defect contribution on the actual coherence obeys
$$
 2\sum_i |\gamma_i|\sqrt{d_u(y_i)d_v(y_i)}
 \le 2\sqrt{\chi\sum_i b_i d_u(y_i)d_v(y_i)}
 \le \tfrac43\sqrt{\chi D_v}.
$$
The same $\chi$ bounds $\|C_{\rm cross} q\|^2\le\chi(s-\mu_2)$ by the weighted covariance estimate, where $C_{\rm cross}$ names the mixed Gram block. Consequently
$$
 -q^*R\ge (1+\chi)s^2-(2/3+\chi)s+2/9
 \ge 5/36-\chi/4.
$$
The last inequality uses $s\ge1/2$ and the increasing quadratic there. For $\chi\le2/25$, this is at least $107/900$. To bound the exact target, use
$$
 \tfrac4{27}(2/3-s)+\kappa D
 \le \tfrac4{27}(2/3-s)
    +\kappa\left(4/9+D_v+\tfrac43\sqrt{\chi D_v}\right).
$$
The right side decreases in $s$ on the overlap interval for $0\le\chi\le2/25$: its derivative is at most $-4/27+\kappa(28/15)<0$. At $s=1/2$ and $\chi=2/25$, it equals $2/81+\kappa(38/45)$. Using the complete nonnegative complementary energy in the exact margin gives $\mathcal M\ge2(107/900)^2-2/81-\kappa(38/45)=167/1215000$. This applies to arbitrary positive completion distributions, including the zero-budget case, since only their unit positive marginal enters the diagonal bound.

## Budget-preserving transport near the midpoint

Use the survivor condition $V>107/1000$, hence $\sqrt V>3/10$. Let $\epsilon=\max_i |y_i-y_i^*|$ for $y^*=(-1,0,1)$ and let $g\le19/20$. Work in the exact one-axis realization, with the fourth axis kept at its original $Y$. At fixed masses the negative vector $v=(\sqrt{b_i})_i$ is real. Its normalized centered orbit direction is $d=(I-vv^*)\operatorname{diag}(y)v/\sqrt V$. Snapping the three levels moves the unnormalized direction by at most $\epsilon$. Its unit direction changes by at most $2\epsilon/\sqrt V$. A real plane rotation fixing $v$ sends the old unit direction to the new one and has operator displacement equal to that unit-vector distance. Apply it to the positive core and leave the spare axis fixed. The resulting symbol keeps orthogonality, $\chi$, $r$, and the same completion. Its moment is $g'=g\sqrt{V'/V}\le g(1+\epsilon/\sqrt V)$. For $\epsilon\le1/25000000$ it remains below $24/25$.

If $b_2>3/4$, the comparison additionally sets $b_2'=3/4$ and rescales the two endpoint masses in their original ratio to sum to $1/4$. The overlap difference under snapping before mass adjustment is at most $\sqrt2\epsilon$, using the difference of the unit time-kernel projections. Since $s\ge1/2$, $0<b_2-b'_2\le(9/2)\sqrt2\epsilon<7\epsilon$. For $\epsilon\le10^{-9}$ each group, middle and combined endpoints, has mass at least $1/5$ before and after. The change of the unit negative vector is at most $2(b_2-b'_2)\le14\epsilon$ by the square-root difference formula and the preserved endpoint ratio. First apply a real rotation $Q_1$ sending $v$ to $v'$. The new unnormalized centered direction after snapping differs from the rotated old one by at most
$$
 \|\operatorname{diag}(y^*)-Q_1\operatorname{diag}(y)Q_1^*\|
 \le\epsilon+2\|Q_1-I\|\le29\epsilon.
$$
A second real rotation fixing $v'$ aligns the normalized directions with displacement at most $58\epsilon/\sqrt V$. Rotate the positive core by both rotations. Hence the positive and negative unit port vectors move by at most $208\epsilon$ and $14\epsilon$. Again the comparison preserves $\chi,r,Y$ and $g'=g\sqrt{V'/V}<24/25$. Its midpoint overlap is $2/3-2b'_2/9\in[1/2,2/3]$. The same narrow-radius bounds include masses that did not need adjustment.

For both comparisons the midpoint theorem supplies the strict margin $10^{-5}$ for $0\le g'\le24/25$, using its saved low, middle and orbit certificates. The changes in the exact signed margin are controlled as follows. Write $\mathcal G=Z^*Z$ for the common filtered Gram. Moving the levels at fixed ports costs at most $2\sqrt2\epsilon<3\epsilon$ in its norm, since $f(y)f(y)^*$ is the projection of the full rank-one time-kernel projector. Moving the two ports at the snapped levels costs at most $2\sqrt2$ times their joint Euclidean displacement. This follows by telescoping the outer product on each level and summing by Cauchy–Schwarz. The same estimate bounds the sum of trace norm changes of the level effects. Using the saved [defect bounds](critical-two-residual-directions.md) $\|W\|\le9/10$ and normalized Lipschitz constant $6$, the defect costs at most $12\epsilon$ for levels and $9/10$ times the sum of the trace norm changes for ports. The quartic part $F_9$ is degree four plus degree three in the same contractive Gram, so it changes by at most $5\|\Delta\mathcal G\|$. These comparisons recompute $D$ and every Gram block at the new symbol.

When $b_2\le3/4$, the resulting bounds are $\|\Delta\mathcal G\|\le23\epsilon$, $|\Delta D|\le30\epsilon$. In the narrow all-mass range they are $\|\Delta\mathcal G\|\le669\epsilon$, $|\Delta D|\le612\epsilon$. The exact constants leave a margin $>1/200000$ at both stated radii. The comparison stays in the fixed spectral interval and uses the same completion $Y\in[-1,1]$, including collisions. The exact completion maximum extends the two comparisons to every finite distribution. Vanishing masses and core-level collisions use the prior lower-support certificates.

## Surviving obstruction and checks

Keep the fixed ordered levels, positive unit-sum negative masses, critical gauge and overlap, the exact coherence budget, and the two scalar cuts $V>107/1000$ and $\mu_2<51/100$ evaluated on that configuration. On the complement of the established sets and the two new certificates above, determine the sign of the completed-square expression on the actual one-parameter row. Equivalently require $M_E+2r\Re(x^*z_Y)+r x^*Q_Yx\ge0$ for the actual $x=(I-P_E)f(Y)$, or $H_{36}(Y)\ge0$ for every $Y\in[-1,1]$. The endpoint Gram constraint and the Schur condition quantify a relation between the positive residual and the negative costs, with all quantities built from the same symbol. Global sign control of this remaining constrained polynomial is unresolved. The reduction allows every feasible regular root and singular fiber. A failed sufficient endpoint-frame test by itself gives no sign of the quartic.

Run `python engine/coherent_bridge/verify_critical_three_feature_curve.py` with Python FLINT and SymPy. The checker matches the original degree-36 polynomial and the lifted degree-54 identity exactly, verifies the endpoint projection identities, the saved sign distinction, zero budget and zero spare mass, endpoint and coincident completions, and the rational constants for the two added regions.
