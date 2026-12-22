---
title: Critical four-negative-level symmetric certificates and boundary comparisons
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-three-budget-closure.md
  - theory/acquisition/critical-anchored-gauge.md
  - theory/acquisition/critical-budget-completion-schur.md
  - theory/acquisition/critical-signed-scalar.md
  - engine/coherent_bridge/verify_critical_four_saturated_gram.py
---

# Critical four-negative-level symmetric certificates and boundary comparisons

At $\eta=2\sqrt2$ use the fixed normalized spectral interval $[-1,1]$, critical gauge and $1/2\le s\le2/3$. The sufficient quartic satisfies $F\le\mathcal P\le0$ for four occupied negative levels $(-1,-t,t,1)$ with
$$
 1/12\le t\le7/8.
$$
The certificate covers every admissible mass profile, complex coherence, budget and compatible finite-dimensional positive completion. For $1/2\le\chi\le1$ it gives $\mathcal P\le-(1-\chi)/750$. It also covers the endpoint-anchored nonsymmetric band in which each inner level differs from the corresponding $-t,t$ by at most $1/24000000$. The latter bound is $\mathcal P\le-(1-\chi)/800$ for $\chi\ge1/2$. For $\chi\le1/2$ the established dimension-independent budget cut applies.

At zero spare the same proof additionally certifies the nonsymmetric band about $(-1,-1/3,1/2,1)$ of half-width $1/24000000$. At the half-spacing reference $(-1,-1/2,1/2,1)$ it certifies the larger band of half-width $1/240000$. Two explicit comparisons to the complete three-level theorem give additional coverage at arbitrary spacings, as stated below. They keep the spare mass created on the lower-support face.

## Saturated phase matrix

Write $\kappa=11/2700$. Rotate each negative projection to a nonnegative amplitude and choose an axis of maximal negative amplitude as the pivot. On the four occupied negative axes use
$$
 v_0=(1,b,c,k),\qquad u_0=(-bZ-cT-k,Z,T,1),\qquad b,c,k\in[0,1].
$$
The actual ports divide by $\sqrt{n_v},\sqrt{n_u}$ respectively. If the last coordinate of the actual positive direction vanishes, use projective continuity. At an endpoint pivot place the opposite endpoint last. Reflection and conjugation then reduce the symmetric spacing checks to one endpoint and one interior pivot. All inner masses and phases remain variable.

Let $m_g=-\sum_i y_i\bar u_i v_i$ before gauge reset, $g=|m_g|$, $q=g^2$, and
$$
 A=-8q/9+\Re\!\left(\overline{m_g}\sum_i\sigma_0(y_i)\bar u_i v_i\right),
 \qquad D_d=4s/3-\sum_i|u_i|^2L(y_i).
$$
The exact defect after gauge reset is $D=D_d+A/g$ for $g>0$. The [polynomial gauge majorant](critical-anchored-gauge.md#physical-coordinates-and-gauge-majorant) uses compatible ports and the centered disk bound. Its derivation is dimension independent:
$$
 \widehat D_3=D_d+(15-10q+3q^2)A/8+(1-q)^3/20\ \ge D
 \qquad(g\ge37/200).
$$
For smaller $g$ the [uniform low-gauge theorem](critical-joint-margin.md) gives $-\mathcal P>1/6000$. The exact filtered certificate bounds
$$
 -F_9-\kappa\widehat D_3\ge \varepsilon_0 m ,
 \qquad m=\sum_{\text{inner }i}(|u_i|^2+|v_i|^2).
$$
With $M=n_u n_v$, multiply the witness polynomial using the raw matrix $M X_9$ and the overlap vector $c(G)v_0$. The resulting scale is $n_v M^3$. For the majorant, let $q_0=Mq$, $A_0=MA$, and $D_0=MD_d$. Its numerator over $M^3$ is $D_0M^2+A_0(15M^2-10Mq_0+3q_0^2)/8+(M-q_0)^3/20$. The normalized interior mass has numerator $n_v\sum_{\rm inner}|(u_0)_i|^2+n_u\sum_{\rm inner}|(v_0)_i|^2$ over $M$. These identities give the exact phase polynomial. Its coefficient matrix in the monomials of total degree at most three in $Z,T$ has order ten. Hermitian symmetry is verified in the polynomial ring with $J^2=-2$.

The constant monomial is the only vanishing matrix direction at the balanced endpoint corner of the certified endpoint charts after accounting for the saturation scale. To verify the divisibility needed for the chart, use $\rho=\max(b,c,1-k)$. In each of the three sectors put the largest coordinate equal to $\rho$ and the other two equal to $\rho$ times independent variables in $[0,1]$. The checker divides row and column zero by $\rho$, with zero polynomial remainders. Positivity of each transformed matrix implies positivity of the original by congruence for $\rho>0$ and by continuity at the corner. No value of the original polynomial is divided by zero.

For the symmetric continuum use
$$
 D_c=9(9-4t^2+4t^4),\qquad L_K=9(1+8t^2)[1+2(1+t)^2][1+2(1-t)^2]
$$
as overlap and physical kernel denominators. The filtered denominator is $L_K P(t)^2$ for $P(t)=\prod_j[1+2(t-j)^2]$ over the nine filter nodes. Its numerator is obtained by multiplying the physical kernel numerator by $P(t)^2-\tau_i^{\rm num}\overline{\tau_j^{\rm num}}$, with $\tau_{\pm 1}^{\rm num}=0$, and the numerator at $-t$ the conjugate of that at $t$. At $t$ the numerator is $\prod_j[2(t-j)^2+J(t-j)]$. All denominator factors are positive. The exact filtered polynomial has spectral degree 140. The checker certifies its spectral Bernstein controls on $[1/12,7/8]$ by tensor mass Bernstein and integer Schur elimination with a tracked rounding radius. It passed 1,050 mass boxes at the endpoint pivot and 142 at the inner pivot, with $\varepsilon_0=1/100000$. The boxes include all three radial sectors and every endpoint of the spectral interval.

The fixed half-spacing grid passed eight mass boxes at $\varepsilon_0=1/1000$. The fixed nonsymmetric grid passed twelve at $\varepsilon_0=1/100000$. The alternative unfiltered transfer polynomial $-F-2\kappa\widehat D_3-\varepsilon_0 m$ also certified $1/3\le t\le2/3$ in 195 mass boxes. Some controls outside that interval were unresolved by the unfiltered polynomial method. The filtered certificate above handles the larger interval directly.

## Completion and spacing perturbations

The half-budget identity and the completion Schur bound are dimension independent. Their block multiplication works on the four occupied axes and one spare axis. At fixed coherence and spare mass the quartic is convex in the remaining positive marginal, so all compatible completions reduce to a maximum over a single extra energy in the fixed interval. This step includes coincident completion energies and all finite multiplicities. The proof of the [three-level filter-cost estimate](critical-three-budget-closure.md#exact-bound-for-the-filter-cost) also uses no support-size factor.

For the half-budget test certify $T_{\rm p}^{+}\ge1/500$ on the four-axis core. Use the same degree-three polynomial as in the three-level proof, with $B_0,U_0$ built from $L_K K$ and $w_0=D_c c(G)v_0$. The numerator uses $n_v^4 n_u^3 L_K^3 D_c^2$, with the diagonal correction and upper charge $a_d^+$ as in that proof. The spectral degree is 26. Both symmetric pivots passed their full mass cubes at all 27 spectral controls on $[1/12,7/8]$, with no radial scaling because this bound has a strict margin through the endpoint corner. The filter error below $1/1500$ gives $T_f\ge1/750$. The saturated endpoint and the dimension-independent low-budget cut now give the asserted bound by the compensated chord. In particular the completion energy and budget require no further subdivision.

For perturbations use $E=\sum_i (|u_i|^2+|v_i|^2)|\Delta y_i|$ with fixed ports. The first-coordinate and second-coordinate Lipschitz bounds for $K^f$ are $3/2$, since $|\tau|\le1/\sqrt{42000}$ and $|\tau'|\le9\sqrt2$. The bounds $|c'|\le2$, $|L'|\le1$ and $|\sigma_0'|\le4$ hold on $[-1,1]$ by the rational formulas. Expanding $w^*X_9^j w$ into port paths for $j=2,3$, each level slot has a product of two amplitudes whose absolute sum is at most one. Its displacement moment is at most $E$. The two overlap factors and $j$ kernels therefore cost at most $(4+3j)E$ per port term. Summing gives $|F_9-F_{9,0}|\le[8(4+9)+(4/3)(4+6)]E$.

For the same fixed ports the change of $D_d$ is bounded by $(16/3+1)E$, the change of $q$ by $E$, and the change of $A$ by $3E$. Indeed $|m_g|\le1$, $|\Delta m_g|\le E/2$, the centered cross term has modulus at most $21/100$, and its change is at most $2E$. On $q\in[0,1]$ the factor $(15-10q+3q^2)/8$ has supremum $15/8$ and derivative of modulus at most $5/4$, while $|A|<11/10$. These give $|\Delta\widehat D_3|<14E$. The total cost in $-F_9-\kappa\widehat D_3$ is less than $118E$. If only the inner levels move by at most $\varepsilon$, then $E\le\varepsilon m$. Thus the corresponding majorant keeps at least half its reference margin. For $g\ge37/200$ this is a margin for $-\mathcal P$, and for smaller $g$ the established low-gauge sign applies. This comparison uses the polynomial gauge majorant and does not require resetting the gauge at the reference.

For the band of the continuous symmetric family, transfer the unfiltered core bound $T_{\rm p}^{+}$. With both ports fixed we have $\|\Delta U\|,\|\Delta B\|\le3\varepsilon$ and $\|\Delta w\|\le2\varepsilon$. The polynomial estimates from the [core Gram comparison](critical-core-square-gram.md#complete-equal-outer-mass-anchor-and-two-collars) give $|\Delta T_{\rm p}^{+}|<153\varepsilon$. They also apply to the weight of $a_d^+$, whose derivative has modulus less than three on $[-1,1]$. The original symbol meets the overlap condition for the filter-error bound. Thus $T_f>1/750-153\varepsilon>1/800$ at $\varepsilon=1/24000000$. This comparison only uses the algebraic unfiltered bound at the reference, so the reference need not share the original overlap. The asymmetric grid and larger half-spacing band above are stated at zero spare.

## Overlap-preserving collision comparison

Take any two adjacent occupied negative levels $y_i,y_j$. Let $b_i,b_j$ be the squared negative amplitudes, $u_i,u_j$ the positive amplitudes on their negative axes, and $r=1-\chi$ the original spare mass. Move just the two negative axes to a common $\widetilde y$ between them chosen by the intermediate value theorem so that
$$
 (b_i+b_j)|c(\widetilde y)|^2=b_i|c(y_i)|^2+b_j|c(y_j)|^2 .
$$
The overlap is exactly preserved, and other axes may retain their energies. After rotating the two axes at the coincident energy, the spare mass of the three-negative-level comparison is
$$
 r_0=r+ \frac{|\sqrt{b_j}u_i-\sqrt{b_i}u_j|^2}{b_i+b_j}.
$$
The three-level theorem gives $\mathcal P_0\le-r_0/1000$ throughout the overlap, including comparison budgets below $1/2$ by the low-budget cut.

Let $d=|y_i-y_j|$. For $g\ge37/200$ and $d\le r_0/22000$, the exact comparison satisfies
$$
 |\mathcal P-\mathcal P_0|\le11d,
 \qquad \mathcal P\le-r_0/2000 .
$$
The off-diagonal filtered kernel changes by at most $3d/2$, since the sum of the two moved distances is $d$. The diagonal tail has Lipschitz constant $18\sqrt2/\sqrt{42000}<3/2$. Thus $\|\Delta X_9\|\le(3/2)\sqrt2 d$ by the Frobenius norm of $uu^*-vv^*$. Also $\|\Delta w\|\le2d$, and both witness vector norms equal $\sqrt{s}\le\sqrt{2/3}$. Telescoping the cubic and quadratic powers yields $|\Delta F_9|\le10d$.

For the signed defect, before gauge reset the moment $m_g$ changes by at most $d$. With $g\ge37/200$ and the stated $d$, the new moment is nonzero and the phase multiplier changes from one by at most $2d/g$. The centered disk bound controls the corresponding cross-term cost by $(21/100)(2d/g)$. The changes in the other contributions to $D$ cost at most $(8/9+4+1)d$, by the derivative bounds and exact preservation of $s$. Hence $|\Delta D|<9d$ and $10+9\kappa<11$. If $g<37/200$, the low-gauge sign already applies. The exact collision uses the lower-support theorem also when $r_0=0$. The collar with $d>0$ retains its dependence on $r_0$.

## A vanishing-mass comparison

Delete the negative amplitude at a level $i$ by normalizing the projection $v'$ of $v$ off its negative axis. Project $u$ off $v'$ and renormalize to obtain $u'$. The comparison leaves $G$ fixed. It has three occupied negative levels and overlap
$$
 s'=\frac{s-b_i|c(y_i)|^2}{1-b_i}.
$$
Put $\lambda=|\langle v',u\rangle|=|u_i|\sqrt{b_i/(1-b_i)}$. The comparison spare mass is
$$
 r_0=\frac{r+|u_i|^2}{1-\lambda^2}.
$$
If $s'\in[1/2,2/3]$, $g\ge37/200$, and $\sqrt{b_i}\le r_0/30000$, then
$$
 |\mathcal P-\mathcal P_0|\le15\sqrt{b_i},
 \qquad \mathcal P\le-r_0/2000.
$$
In this range $b_i\le1/16$. The two amplitude changes before gauge reset are bounded by $\sqrt{2b_i}$ and $\sqrt{32b_i/15}$ for $v,u$ respectively. Their sum is at most $3\sqrt{b_i}$. Comparing the rank-one projectors uses the Frobenius bound $\sqrt2$ times the amplitude change, and gives $\|\Delta X_9\|\le3\sqrt{2b_i}$. The change in $w$ is at most $\sqrt{2b_i}$, giving $|\Delta F_9|<14\sqrt{b_i}$ by the same telescoping. The moment variation is at most $3\sqrt{b_i}$ and its phase change at most $6\sqrt{b_i}/g$. Both coherent cross sums have zero total coherence before subtracting the center, so their change costs at most $(21/100)3\sqrt{b_i}$. The phase reset costs at most $(21/100)6\sqrt{b_i}/g$. The diagonal positive contribution changes by at most $\sqrt{b_i}/2$, using $L\le1/6$ and the bound on the positive amplitude change. The remaining $4s/3$ and $-8g/9$ terms change by at most $[(8/3)\sqrt{2/3}\sqrt2+8/3]\sqrt{b_i}$. Together $|\Delta D|<15\sqrt{b_i}$ and $14+15\kappa<15$. The comparison overlap condition is explicit and is needed to invoke the closed three-level margin.

## Boundary slack when the merge creates no spare mass

The three-level saturation proof actually gives more than the bare sign. For a normalized core direction with gauge $\widehat g\ge37/200$, its bound $F\le-2\kappa\widehat D_3$ and the majorant slack $\widehat D_3-D\ge(1-\widehat g^2)^3/225$ imply
$$
 -\mathcal P(1)\ge c_0(1-\widehat g^2)^3,\qquad c_0=11/303750.
$$
The low-gauge cut gives the same weaker bound for smaller $\widehat g$, since $c_0<1/6000$. The full three-level chord keeps the term $(2\chi-1)[-\mathcal P(1)]$ for $\chi\ge1/2$. Consequently both comparators above have the certified slack
$$
 \Sigma_0=\frac{r_0}{1000}+
 \begin{cases}
 c_0(1-2r_0)\bigl(1-g_0^2/(1-r_0)\bigr)^3,&r_0\le1/2,\\
 0,&r_0>1/2.
 \end{cases}
$$
Here $g_0$ is the comparison gauge, and the second branch uses the low-budget cut. The quotient only occurs with $1-r_0\ge1/2$. One may replace $g_0$ by the upper bound $g+d$ for the collision or $g+3\sqrt{b_i}$ for the deletion, clipping the bracket to its positive part. Holding the same overlap and original gauge hypotheses, the weaker collision condition $11d\le\Sigma_0/2$ or deletion condition $15\sqrt{b_i}\le\Sigma_0/2$ gives $\mathcal P\le-\Sigma_0/2$. These conditions still imply the smallness needed for the phase reset and projector estimates since $\Sigma_0\le1/1000+c_0$. In particular the comparison also has a nonzero allowable displacement when $r_0=0$ and $g_0<1$. At $r_0=0,g_0=1$ it retains the exact equality face.

## Scope and replay

At the fixed symmetric half-spacing $1/12$, the filtered test with margin $m/100000$ passed all 39 mass boxes at depth 10. The wider spectral run at mass subdivision depth 7 was initially inconclusive at its first spectral control. That control is a mass certificate for the fixed $1/12$ spacing. Increasing mass subdivision depth to 10 closed the entire interval.

The general four-negative-level saturated domain and its positive-spare complement remain open outside the established regions. The exact Gram or its lifted version remains an available sufficient test. Four floating searches of the actual saturated quartic, including equality-scaled and collision approaches, found no positive value on the tested domain. Their limiting values near the endpoint equality configuration are not sign certificates.

Run the following commands from the repository root.
~~~sh
.venv/bin/python engine/coherent_bridge/verify_critical_four_saturated_gram.py --identities-only
.venv/bin/python engine/coherent_bridge/verify_critical_four_saturated_gram.py --symmetric 1/12,7/8 --symmetric-filtered --depth 10 --spectral-depth 2
.venv/bin/python engine/coherent_bridge/verify_critical_four_saturated_gram.py --symmetric 1/12,7/8 --core --margin 1/500 --depth 6 --spectral-depth 2
.venv/bin/python engine/coherent_bridge/verify_critical_four_saturated_gram.py --inner=-1/2,1/2 --depth 7 --margin 1/1000
.venv/bin/python engine/coherent_bridge/verify_critical_four_saturated_gram.py --inner=-1/3,1/2 --depth 6
~~~

The collision and vanishing-mass comparisons were also spot-checked in exact field arithmetic. With $Z=1/2,T=-1/2$, collision gap $10^{-6}$ centered at zero and raw ratios $(3/20,3/20,1)$, the comparison produces $r_0=1/5$ and preserves the overlap exactly. The original and merged quartics are approximately $-0.007957839635$ and $-0.007957836074$. On levels $(-1,-1/4,2/5,1)$ with raw ratios $(10^{-6},3/20,1)$ and the same $Z,T$, deletion gives $r_0\simeq0.106129$. The original and deleted quartics are approximately $-0.010747965503$ and $-0.010747956681$. Both perturbations satisfy their stated collar conditions.

The identity replay independently checks the filtered, unfiltered and half-budget numerators at rational complex port inputs. It reports $\mathcal P,F_9,F$ separately at an off-node symbol. The checker SHA-256 is ac76dfd9b04fdd35c3daf8686586604813b0a5897c198986ee1be8b5de71d133. It binds the closed three-level result and its checker. No commits or tags were created.
