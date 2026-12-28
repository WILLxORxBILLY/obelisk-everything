---
title: Equality-scaled signed tangent and the remaining critical zero-spare sign
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-phase-gram.md
  - theory/acquisition/critical-witness-remainder.md
  - theory/acquisition/critical-signed-scalar.md
  - engine/coherent_bridge/verify_critical_equality_scale.py
  - engine/coherent_bridge/search_critical_zero_spare.py
---

# Equality-scaled signed tangent and the remaining critical zero-spare sign

At the critical diameter $\eta=2\sqrt2$, in the critical gauge and with $1/2\le s\le2/3$, the sufficient margin $\mathcal M=-\mathcal P=-F_9-\kappa D$, $\kappa=11/2700$, has a signed tangent plus a jointly scaled error. In particular the entire interval
$$
 1-g^2\le10^{-14}
$$
has $\mathcal M\ge (9/200)D+\Psi(t,z)$ for the explicit nonnegative polynomial $\Psi$ below. This proof works before the saturated specialization and so applies to every phase of every admissible zero-spare circle in this interval, as well as to finite multiplicities and all compatible positive completions. On the saturated three-level domain the entire interval $1-g^2\le10^{-13}$ has $\mathcal M\ge D/40+\Psi(t,z)$ with the three-level bin assignment below. The previously explicit arbitrary-spacing high-gauge cutoff was $1-g^2\le10^{-22}$. The remaining zero-spare domain is open.

## Joint dispersion and polarization

Use the signed-gauge matrix measure of the [small-defect expansion](critical-witness-remainder.md#uniform-sign-at-small-defect). In normalized level coordinates $y$, write $p=(L,R)^\top$, $L=(v+u)/\sqrt2$, $R=(v-u)/\sqrt2$, and use the PSD effects $M_y=\sum pp^*$ at each level. The sum of these effects is $I_2$, and $\Im\sum y(M_y)_{12}=0$. Write $D=\sum\operatorname{Tr}(W(y)M_y)$, where $W$ is the actual defect matrix on the fixed spectral interval. Let $e_c=(\omega,1)^\top/\sqrt2$ with $\omega=(1+2i\sqrt2)/3$ and let $Q_c=I-e_ce_c^*$. The exact polynomial checks give
$$
\begin{aligned}
  W(y)&\succeq (1-y)I/64+\operatorname{diag}(1,0)/24 &&(1/2\le y\le1),\\
  W(y)&\succeq y^2I/64+Q_c/32 &&(|y|\le1/2).
\end{aligned}
$$
Reflection and conjugation interchange the two coordinate axes for the left interval. For the outer domination the remaining determinant contains the factor $1-y$ with strictly positive quotient, and the vanishing diagonal has the same factor. In the middle the determinant has $y^2$ times a strictly positive quotient. The checker uses rational Sturm counts with all endpoints retained.

Assign the three bins to $-1,0,1$, resolving ties arbitrarily. Define
$$
\begin{gathered}
 A=\sum_{\mathrm{outer}}(1-|y|)\operatorname{Tr} M_y,\qquad
 B=\sum_{\mathrm{mid}}|y|\operatorname{Tr}M_y,\qquad
 B_2=\sum_{\mathrm{mid}}y^2\operatorname{Tr}M_y,\\
 \mu_c=\operatorname{Tr}M_c,\quad
 M_c=\sum_{\mathrm{mid}}M_y,\quad w_c=\operatorname{Tr}(Q_c M_c).
\end{gathered}
$$
Let $w_o$ be the sum of the wrong-coordinate masses in the two outer bins. The joint dispersion constraint is
$$
 D\ge A/64+w_o/24+B_2/64+w_c/32,\qquad B^2\le\mu_c B_2.
$$
In particular the same signed defect controls all four terms. Set $t=e_c^*M_c e_c/2$ and $E_c=M_c-2t e_ce_c^*$. Then $0\le t\le1$ and $\|E_c\|\le w_c+\sqrt{\mu_c w_c}$. This follows by writing $M_c$ in the orthonormal basis of its aligned and perpendicular directions and using its $2\times2$ PSD constraint.

Let $k_-,k_+$ be the off-diagonals in the snapped outer masses and $z=\Re(k_--k_+)/2$. Use $H(a,b,k)=\left(\begin{smallmatrix}a&k\\\bar k&b\end{smallmatrix}\right)$ and the signed tangent with three effects
$$
 V=\big(H(-t,0,z-t\omega/2),\ H(t,t,t\omega),\ H(0,-t,-z-t\omega/2)\big).
$$
Its operator-norm variation $v_*\le5t+2|z|$. The snapped off-diagonal error relative to this tangent is bounded in sum by $\|E_c\|+(A+B)/2$. Indeed $k_-+k_++t\omega=-(E_c)_{12}$, and the gauge bounds $|\Im(k_--k_+)|$ by $(A+B)/2$, using $|(M_y)_{12}|\le\operatorname{Tr}M_y/2$. The outer diagonal errors have sum of absolute entries at most $2w_o+2\|E_c\|$. Consequently the operator-norm variation of the difference between the snapped increments and this tangent is at most $2w_o+4\|E_c\|+(A+B)/2$. These bounds include the zero midpoint-mass and zero perpendicular-mass cases.

## Full tangent polynomial and actual filtered remainder

As a polynomial functional of a signed measure, the physical $F$ is the sum of a three-slot contraction for $X^2/3$ and a four-slot contraction for $X^3$. Its first variation at the balanced endpoint measure $M_0$ on the actual admissible increment $M-M_0$ is $-D/9$. This is the established first variation, with the actual unsnapped $D$. The signed tangent alone has zero first variation. In fact the full path contraction on $M_0+V$ gives exactly
$$
 -F(M_0+V)=\Psi(t,z)=\frac4{59049}\left[
 t^2(1215+2250t-1151t^2)+t z^2(7776-2520t)+11664z^4\right].
$$
Here $M_0+V$ is an evaluation in the polynomial functional. The path coefficient identity requires no realizability assumption on that signed argument. In particular the pure imbalance terms of degrees two and three cancel. The positive quartic survives even at $t=0$. All three bracketed contributions are nonnegative for $0\le t\le1$.

For exact remainder control put
$$
 e_*=2w_o+4\|E_c\|+\tfrac92(A+B).
$$
The extra $4(A+B)$ in this expression charges the move from each level to its bin center. For the physical kernel paths, each displacement in a distinct slot costs at most four times its trace-weighted first displacement moment. A slot touches at most two factors, counting $c$ at a path endpoint. On the full interval those factors have modulus at most one, first derivative modulus at most two, and mixed derivative in the two distinct arguments of the kernel at most four. The fundamental theorem of calculus gives the product bound for any set of displaced slots. Consequently each remainder slot can be charged by $e_*$, with cross factors in the same contraction. Products of effect norms, using the operator-norm mass bound two for $M_0$, give the coefficients $26$, $25/3$, and $1$ in orders two, three, and four. In each of these orders there is at least one non-tangent slot. Thus the total signed physical remainder satisfies the absolute bound
$$
 R_* =26(2v_*+e_*)e_*+
 \frac{25}{3}\left[(v_*+e_*)^3-v_*^3\right]
 +\left[(v_*+e_*)^4-v_*^4\right].
$$
In particular there is no charge proportional to $v_*^3$ alone.

Retain the actual filtered cubic using the exact identity $K_9=(1-\tau\bar\tau)K$. For $|y|\ge1/2$, $|\tau(y)|\le(1-|y|)/12$, and for $|y|\le1/2$, $|\tau(y)|\le |y|/100$ (in fact for $|y|\le7/8$). Squaring and removing the factor of the corresponding node displacement gives the rational certificates in the checker, including the node zeros. Put $p_*=\sum |\tau(y)|\operatorname{Tr}M_y\le A/12+B/100$. Telescope the edges of each actual kernel path. A changed edge carries **two** tail factors, so the two affected vertices cost $p_*^2$. Unchanged factors have modulus at most one, including $K_9$ by its positive Gram and diagonal at most one. The other vertices cost total mass at most two apiece. Therefore
$$
 |F_9-F|\le(40/3)p_*^2.
$$
This uses neither an off-node sign of $F_9-F$ nor an independent absolute-value allowance per Fourier harmonic. Combining the exact tangent with the actual filtered remainder gives the pointwise certificate
$$
 \boxed{\quad\mathcal M\ge (1/9-\kappa)D+\Psi(t,z)
                      -R_*-\frac{40}{3}(A/12+B/100)^2.\quad}
$$
The bulk quantities on the right come from one actual symbol. At a fixed saturated phase circle the principal terms $D$, $t^2$, and $z^4$ reflect the same phase. The proof bounds the entire remaining filtered contraction, including its signed third harmonic.

## Uniform equality interval and its limit

Write $H_*=1-g^2$ and $d=\sqrt D$. The [signed gauge estimates](critical-signed-scalar.md#explicit-high-gauge-interval-for-arbitrary-spacings) give $D\le2H_*$ and $\sum (1-y^2)\operatorname{Tr}M_y\le2H_*$. Thus $A\le2H_*$, $\mu_c\le8H_*/3$, and
$$
 A\le12\sqrt{H_*}d,\quad B\le14\sqrt{H_*}d,\quad
 w_o\le34\sqrt{H_*}d,\quad \|E_c\|\le20\sqrt{H_*}d.
$$
The first uses $A\le64D$ and the two bounds by their geometric mean. For $B$ use $B_2\le64D$. For the third use $w_o\le24D$ and $D\le2H_*$. For the fourth use $w_c\le\min(32D,\mu_c)$ and $\sqrt{\mu_c w_c}\le\sqrt{(256/3)H_*D}$. The sum of the moduli of the outer coherences is at most $\sqrt{2w_o}<7d$ for $D>0$, by PSD and the total mass two. Hence $t\le7d+20\sqrt{H_*}d$ and $|z|\le7d/2$. The resulting estimates are $e_*\le265\sqrt{H_*}d$ and $v_*\le(42+100\sqrt{H_*})d$.

For $\sqrt{H_*}\le10^{-7}$ we have $v_*\le43d$, $v_*+e_*\le44d$ and $2v_*+e_*\le87d$. Use
$(v_*+e_*)^k-v_*^k\le k(v_*+e_*)^{k-1}e_*$
for $k=3,4$. The checker bounds the total error by $600000\sqrt{H_*}D$. Since $1/9-\kappa-600000\cdot10^{-7}>9/200$, this gives the claimed cutoff and margin. At $D=0$ the established defect-kernel condition gives the reference, and every charged term vanishes. At $g^2=1$ the concentration relation forces support at the endpoints. The relation preserves $D$ even for tangential directions with $D$ of higher order than $H_*$. It gives no uniform positive constant on the closure.

### A larger saturated interval from the overlap constraint

For positive masses on three distinct levels the closure of the equality region has a geometric restriction. The exact identity
$$
 2/3-|c(y)|^2=\frac{(1-y^2)(6-8y^2)}{3(9-4y^2+4y^4)}
$$
forces at least one level with $|y|\le\sqrt3/2$ when $s\le2/3$. Indeed all other levels give strictly negative terms except the two endpoints, and three distinct occupied levels cannot all be endpoints. Also $g\le\sqrt V\le(y_3-y_1)/2$, the latter by the variance bound on a bounded interval. For $g\ge99/100$ this forces $y_1\le-49/50$ and $y_3\ge49/50$. The level with $|y|\le\sqrt3/2$ is therefore $y_2$. In particular two occupied negative levels cannot coalesce at one endpoint along a feasible three-level approach to the balanced pair.

At $r=0$ keep only the three axes carrying the ports, and snap $y_2$ to zero even if it is outside the middle half of the original binning. The exact matrix checks on the right outer interval $[49/50,1]$ and the middle interval $[-7/8,7/8]$ give
$$
 W(y)\succeq ((1-y)/16) I + (3/4)\operatorname{diag}(1,0)
 \quad\text{and}\quad
 W(y)\succeq y^2 I/128+Q_c/128
$$
respectively. The left bound is the conjugate swap. The tail bounds above apply on these intervals. Since $1-y_2^2\ge1/4$, $\mu_c\le8H_*$. Thus $A\le6\sqrt{H_*}d$, $B\le32\sqrt{H_*}d$, $w_o\le2\sqrt{H_*}d$, and $\|E_c\|\le64\sqrt{H_*}d$. The outer coherence sum is at most $\sqrt{2w_o}\le(5/3)d$ using the stronger bound $w_o\le(4/3)D$. Hence $e_*\le431\sqrt{H_*}d$ and $v_*\le(10+320\sqrt{H_*})d$. When $H_*\le10^{-13}$, use $\sqrt{H_*}<1/3000000$, $v_*+e_*\le11d$, and $2v_*+e_*\le21d$. The total remainder is at most $236000\sqrt{H_*}D$, yielding $\mathcal M\ge D/40+\Psi(t,z)$ on this complete saturated interval. At lower support apply the established results, including the two-level equality symbol.

### Exact leading coefficient on a tangential chart

Fix real $a,b,c,k$ and nonnegative $\ell_-,\ell_+$, and set $e=\sqrt m$ with $m\downarrow0$. Take
$$
 \begin{gathered}
 y=(-1+\ell_-e^4,\;be,\;1-\ell_+e^4),\\
 (b_1,b_2,b_3)=((1-m+ma)/2,\; m,\;(1-m-ma)/2),\\
 \lambda=g/\sqrt V=1-m/4+ce^3,\qquad
 \zeta=-i(1+ike)/(1-ike).
 \end{gathered}
$$
Use $u=-\lambda d_y/\sqrt V+\zeta\sqrt{1-\lambda^2}(v\times d_y)/\sqrt V$ with $d_y=(y-\overline y)\odot v$. This chart is admissible for sufficiently small positive $e$ at fixed chart parameters, with $s=2/3-2m/9+O(m^2)$. The unnormalized defect satisfies
$$
 \frac{D}{m^2}\longrightarrow
 \frac14+\frac49a^2+\frac8{81}(\ell_-+\ell_+)
 +\frac2{27}\left[2b^2+8c^2+8\left(k-\frac{\sqrt2\,b}4\right)^2\right].
$$
For the cancellations, use $V=1-e^2+O(e^4)$ and
$$
 u_2=ie/\sqrt2+(-b-\sqrt2 k-i\sqrt2 c)e^2+O(e^3).
$$
On the left and right endpoints the wrong amplitudes, divided by $e^2$, are respectively
$a/2-1/8+i/(2\sqrt2)$ and $-a/2-1/8-i/(2\sqrt2)$ up to $O(e)$. This follows by expanding $\sqrt{b_1},\sqrt{b_3}$ and the real basis vectors to order $e^2$ in the formula for $u$. The endpoint wrong-coordinate eigenvalue is $8/9$ and the correct-coordinate inward derivative is $8/81$. The off-diagonal defect entry is $O(e^4)$ on the two endpoints and is multiplied by a wrong amplitude of order $e^2$.

In the middle write $p_c=ep_0+e^2p_1+O(e^3)$, with $p_0=(1+i/\sqrt2,1-i/\sqrt2)^\top/\sqrt2$ and $p_1=(h,-h)^\top/\sqrt2$, $h=-b-\sqrt2k-i\sqrt2c$. The checker verifies $W(0)p_0=0$ and $p_0^*W'(0)p_0=0$. The coefficient is the sum of $p_1^*W(0)p_1$, $2b\Re(p_1^*W'(0)p_0)$ and $(b^2/2)p_0^*W''(0)p_0$. This gives the displayed squares. In this chart $t/m\to3/4$, $z=O(m)$, and $H_*=O(m)$. The error is $O(m^{5/2})$ by the scaled estimate, using its two-sided absolute remainder, so
$$
 \lim_{m\downarrow0}\frac{\mathcal M}{m^2}
  =\frac{263}{3600}
   +\left(\frac19-\kappa\right)\left[
       \frac49a^2+\frac8{81}(\ell_-+\ell_+)
       +\frac2{27}\left(2b^2+8c^2+8(k-\sqrt2 b/4)^2\right)\right].
$$
Thus the sharp coefficient on this chart occurs at zero scaled ingress and $a=b=c=k=0$. These chart-specific asymptotics hold at fixed parameters. The explicit uniform cutoff comes from the separate scaled bound above.

## Falsification and limits of the methods

The computational search minimizes the **actual** margin, not the Gram slack. It uses a full spectrum/mass/phase chart, the same chart with the margin divided by $D$, an endpoint log chart, and a chart with ingress scaled to the square of the middle mass. Each uses the overlap, variance, moment, and signed-scalar survivor restrictions with numerical penalties. The last two objectives are divided by $D+(2/3-s)^2$ to distinguish a small absolute margin from a small relative one. The log chart allows inward gaps down to $10^{-12}$. There are three differential-evolution starts per chart. All twelve returned points were reconstructed with positive normalized masses, orthonormal ports and the critical gauge and replayed with 192-bit Arb, evaluating $\mathcal P,F_9,F$ separately.

A second search resolves the tangential scale without subtracting nearly equal machine-precision numbers. At middle mass $m=10^{-4},10^{-8},10^{-12},10^{-16}$, the chart uses endpoint ingress $m^2$ times independent nonnegative variables, center position $\sqrt m$ times a variable, endpoint mass imbalance of order $m$, and $g/\sqrt V=1-m/4+O(m^{3/2})$. The full phase in each trial is the Cayley rotation of $-i$ with angular coordinate of order $\sqrt m$. The objective is $\mathcal M/m^2$, with each evaluation enclosed by Arb. The saved values approach the sharp coefficient of the specified tangential chart, $263/3600$. The saved points have strictly negative $\mathcal P,F_9,F$. The smallest raw checked positive margin in this chart exceeds $7.30\cdot10^{-34}$ at $m=10^{-16}$. The finite searches give no universal sign conclusion.

The norm estimate above cannot be used globally as written. On the admissible slice $y=(-1,1/5,1)$ and $b_2=1/5$, $e_*\ge4B\ge4/25$. Therefore $R_*\ge26(4/25)^2$, while even the generous bounds $D\le9/5$, $0\le t\le1$, $|z|\le1/2$ give $(1/9-\kappa)D+\Psi<26(4/25)^2$. The executable point with $b=(2,1,2)/5$, $g/\sqrt V=91/100$ and phase $-47/100$ radians has positive exact margin with the signed-scalar lower test negative. This is a loss from taking absolute norm estimates in mixed path slots. It is not a negative margin. The established endpoint-anchored overlap-deficit bound $F\le-(2/3-s)^2/64$, combined with the two-sided filtered transfer, is also insufficient on that fixture because $(2/3-s)^2/64<2\kappa D$. A sharper signed contraction or a stronger defect-relative physical estimate remains possible. On this fixture the signed differences in orders two, three and four are enclosed near $0.00554797438$, $-0.00012384499$, and $0.00010257335$. The checker proves that their sum plus the actual signed filter difference is greater than $(1/9-\kappa)D$. Thus even the exact signed calculation cannot charge the full increment to the defect alone on this slice. It needs some of $\Psi(t,z)$. The fixed Toeplitz obstruction and the different successful Gram selectors remain established in the parent checkpoint.

## Remaining uniform implication

Use $\Delta=M-M_0$ and $U=\Delta-V$, treating these as signed measures at their actual and snapped level nodes. Let $F_j$ be the homogeneous degree-$j$ Taylor term of the physical path polynomial at $M_0$. The exact unresolved joint inequality can be written
$$
 \sum_{j=2}^4\big[F_j(V+U)-F_j(V)\big]+(F_9-F)
     \ \le\ (1/9-\kappa)D+\Psi(t,z).
$$
This is a bound on the **signed mixed contractions** of one measure, with no free defect, phase, or independent harmonic. It includes the case of a collapsed coherence circle and preserves the exact sextic and its complete three-parameter Gram family. The prior stationary test applies with the omitted phase and lower actual degrees, including the identically constant case. Zero negative masses and coincident negative levels use the established lower-support reductions where their hypotheses apply.

Keep the saturated budget, distinct ordered levels in $[-1,1]$, positive unit masses, $0\le g\le\sqrt V$, $1/2\le s\le2/3$, $V>107/1000$, $\mu_2<15/32$, and $g<3/4$ or $\mu_2<23/50$. Remove $1-g^2\le10^{-13}$ and the previously certified regions and applicable pointwise exclusions at their proved scopes. The full surviving domain and its unrestricted-support analogue remain open. The audited midpoint theorem and the interior-budget partition, including at most one strict interior minimum, remain inputs. Continuing with signed mixed contractions or a validated cover in the corresponding normalized coordinates is deferred. The failure of the absolute norm estimate rules out subdividing that same estimate for global closure.

Run the exact checker and point replay from the repository root:
```sh
python engine/coherent_bridge/verify_critical_equality_scale.py --bindings
python engine/coherent_bridge/search_critical_zero_spare.py --replay engine/coherent_bridge/certificates/critical-zero-spare-search.json --check-receipt
```
The first command checks the frozen sources at `critical-three-phase-gram-1d82a40ddbb2`. The second takes exact decimal input coordinates, obtains the third mass by normalization, and encloses all physical forms. Use `--search` with a new output JSON path for the broad searches and `--boundary` for the high-precision search. The certificate is commit `4dc0727`.

The exact checker replay passed the matrix and tail inequalities, both cutoff constants, the full tangent contraction and the sharp coefficient on the specified chart. The 192-bit Arb receipt replay passed all 17 stored inputs, including the two failed sufficient estimates on the norm-obstruction example. The repository FAST check passed. SHA-256 fingerprints are `95188f0f099d24eb38c37d750cbccaf0188c0280aa7a8a83ed4b45c1076784fa` for the checker, `23a3986664cef9d554ee2bbb59a37b5b9e7d5de15e5a86382c871165e95f8956` for the search and replay script, and `7b3bc46fa173223d7776b2880f79be39b024952a87b102eab73c5abfe712eda1` for the exact-input records.
