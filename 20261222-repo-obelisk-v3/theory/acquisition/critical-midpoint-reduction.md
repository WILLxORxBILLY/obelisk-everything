---
title: Measurement factors and the reduced critical midpoint completion
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-negative-stratum.md
  - engine/coherent_bridge/verify_critical_measurement_factors.py
  - engine/coherent_bridge/verify_critical_midpoint_completion.py
  - engine/coherent_bridge/critical_midpoint_query.py
---

# Measurement factors and the reduced critical midpoint completion

At $\eta=2\sqrt2$, the rank-three endpoint–midpoint family is the first singular family under study. The zero-middle-coherence subbranch is certified for arbitrary positive negative masses and all positive completions. A neighborhood of small complex middle coherence and the entire range of gauge moment $0\le g\le1/5$ are also certified. The full midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), while the full three-negative-level stratum remains open. The [exact coherence branches and two earlier regions](critical-three-negative-stratum.md) are preserved.

## Determinant factors and exact singularity test

Let $\mathsf A$ be the real four-row measurement map from the preceding checkpoint with $\Im Y_{12}/\sqrt2$ and $\Im t_1/\sqrt2$ as the imaginary coordinates. Use ordered normalized negative levels $(y_1,y_2,y_3)$ and positive masses $(a,b,c)$. The determinant denominator consists only of $abc$ and strictly positive level-kernel denominators. Clearing these denominator factors, the numerator contains
$$
 \prod_{i<j}(y_i-y_j)^2.
$$
To see divisibility for a given pair, change the fixed zero-sum coherence basis so that its first vector has entries $+1,-1$ on that pair and zero on the third level. Its evaluation under $C$ is the difference of the two filter outer products, hence a multiple of $y_i-y_j$ after clearing denominators. In each of the first three measurement rows, the column weights in the coordinates of the Hermitian lift are at least $(2,0,1,1)$ in this factor. The determinant uses three of those columns for the three rows, so it has order at least two. The basis change is constant and invertible. Distinct pair factors are relatively prime as polynomial factors, giving the product.

For the endpoint family $(-1,j,1)$ set
$$
 J(j)=4j^4-4j^2+9,\qquad A(j)=\prod_{r\text{ node}}(1+2(j-r)^2).
$$
Here the only entry of the core level kernel affected by the tail is its middle diagonal. Rationalizing the kernel and substituting that entry gives the exact factorization
$$
 \det\mathsf A=
 \frac{j(j^2-1)^3\,W(j,a,b,c)}
 {316248778897380864\,abc\,J(j)^3 A(j)^3}.
$$
The [checker](../../engine/coherent_bridge/verify_critical_measurement_factors.py) constructs $W$ by exact division, with degree 59 in $j$ and homogeneous degree four in the masses. It verifies that this joint polynomial is irreducible over the rationals. Specializing the gap can produce further factors. Thus for distinct endpoint support the singular branches are $j=0$ and the positive-mass roots of $W=0$. At $j=1/2$, the mass factors of the determinant numerator are, up to a nonzero scalar,
$$
 (11a+48b-11c)
 (11a^2b-242a^2c-153ab^2+242ac^2+45b^2c-11bc^2).
$$
In particular $(a,b,c)=(11,11,59)/81$ is a singular symbol at an off-midpoint filter node.

For general fixed distinct gaps there is a complete root test for singular masses, which does not require factoring the entire joint multivariate numerator. The [mass polynomial](critical-three-negative-stratum.md) is homogeneous of degree four and has degree at most three in each individual mass: the two projected rows are linear in masses and the budget row after multiplying by $abc$ is a sum of products of two distinct masses. Set $b=1$ homogeneously. For each $a/b>0$, take **all positive roots** in $c/b$ of this polynomial of degree at most three. Keep that entire positive ray if every coefficient in $c/b$ vanishes. Divide by the sum to restore unit mass. This identifies the exact singular set, including multiple roots, degree drops, and identically zero mass polynomials. The executable factors the fixed-gap mass polynomial at any rational triple. A further joint factorization of its residual numerator for arbitrary three gaps is undetermined. On all singular loci, the rank of the projected rows gives the applicable sphere intersection, with the full complex lift and norm budget retained. The midpoint is rank three with projected rank two for every positive mass triple by the earlier exact result. All feasible regular quadratic roots are retained; zero masses and collisions use the lower-support certificates.

## Exact reduced polynomial on the full midpoint family

Use one common set of PSD level effects from the two moment pencils and unit orthogonal ports. In increasing level order $(-1,0,1)$ the constraints $\sum\gamma_i=0$ and real nonpositive first coherence moment give exactly
$$
 \gamma_- = x+g/2+i\sqrt2 k,\qquad
 \gamma_0=-2x-2i\sqrt2 k,\qquad
 \gamma_+=x-g/2+i\sqrt2 k,qquad g\ge0,
$$
for real $x,k$. The negative masses are $b_i>0$, $\sum b_i=1$, and $b_0\le3/4$ because $s=2/3-2b_0/9$. Set $a_i=|\gamma_i|^2/b_i$, $r=1-\sum a_i\ge0$. The three $a_i$ are minimum positive masses. By the exact positive-marginal argument, maximizing the quartic over all spare positive mass reduces to one perpendicular axis of mass $r$ at a location $Y\in[-1,1]$, possibly coincident with a core level. This includes $r=0$. The case $g=0$ retains the entire free phase of $x+i\sqrt2 k$.

Use the core physical kernel $K_{ij}=1/(1+i\sqrt2(y_i-y_j))$, $c_i=c(\sqrt2y_i)$ and set
$$
 \ell=K(\gamma\odot c),\qquad m=K(b\odot c),\qquad
 p=a\odot\ell-\gamma\odot m,\qquad n=\bar\gamma\odot\ell-b\odot m .
$$
Here $\odot$ is entrywise product. The physical form on the uncompleted core equals
$$
 F_c=p^*Kp-n^*Kn
       +\tfrac13\sum_i(a_i|\ell_i|^2+b_i|m_i|^2-2\Re(\bar\ell_i\gamma_i m_i)).
$$
The core defect simplifies **before any sign test** to
$$
 D_c=\tfrac89(1-g)-\tfrac4{27}a_0-\tfrac8{27}b_0-\tfrac{32}{27}k-\tfrac49r .
$$
In particular the imaginary coherence term survives even though $\Im t_1=0$. At the chosen completion level $D=D_c+r d_u(Y)$, where
$$
 d_u(Y)=\frac49-\frac{4(Y^2-1)(2Y^2-3)}{9J(Y)} .
$$
This expression is the actual defect.

Put $t=1+i\sqrt2 Y$, $Q=t(t^2+2)$ and $N=|Q|^2=(1+2Y^2)J(Y)>0$. The positive-channel paths from the core to the completion axis are $\ell_Y=L(Y)/Q$ and $p_Y=P(Y)/Q$, where after the coherence reduction their numerators are
$$
 \begin{aligned}
 L(Y)&=\tfrac{t-2}{3}\big(i\sqrt2,g t+4(x+i\sqrt2 k)\big),\\
 P(Y)&=t(t-i\sqrt2)p_-+(t^2+2)p_0+t(t+i\sqrt2)p_+ .
 \end{aligned}
$$
In particular $1+2Y^2$ divides $|L(Y)|^2$ as a polynomial. The exact physical cubic contraction with the completion is
$$
 F=F_c+2r\Re(\bar p_Y\ell_Y)+r(r+1/3)|\ell_Y|^2 .
$$
Since the three negative levels are filter nodes, the truncated kernel only changes the fourth diagonal. The pullback $X_9w=Xw$ is unchanged. With $L_{\rm tail}(Y)$ the nine-factor product, the physical-to-filtered identity is exactly
$$
 F_9=F-|L_{\rm tail}(Y)|^2r^2|\ell_Y|^2 .
$$
Thus the degree-at-most-six polynomial
$$
 H_6(Y)=-(F_c+\kappa D_c)N-2r\Re(\bar P L)
           -r(r+1/3)|L|^2-\kappa r d_u(Y)N
$$
equals $-N(F+\kappa D)$ with $\kappa=11/2700$. Put $A_{\rm tail}(Y)=\prod_{r_i\text{ node}}2(Y-r_i)^2$. The exact reduced filtered completion polynomial is
$$
 H_{24}(Y)=A(Y)H_6(Y)+r^2|L(Y)|^2 A_{\rm tail}(Y)
          =-\mathcal P(Y)N(Y)A(Y).
$$
The factors $N,A$ are strictly positive throughout the closed interval. These formulas include both endpoints and the midpoint, and use the actual completion underlying $E$. The [checker](../../engine/coherent_bridge/verify_critical_midpoint_completion.py) compares them with the prior independent completion polynomial on exact complex, zero-mean, and saturated examples.

The exact midpoint violation query now uses the coherence coordinates above and $a_i b_i=|\gamma_i|^2$, rather than unreduced independent complex port entries. Run `python engine/coherent_bridge/critical_midpoint_query.py output.smt2 --audit` with z3-solver installed. Its nine rational substitution checks pass. A twelve-second solve of the reduced query timed out. No negative $H_{24}$ value at a feasible point was found.

## A uniform subbranch and its complex neighborhood

For $\gamma_0=0$, gauge and orthogonality force $\gamma_-=-\gamma_+\ge0$. On this **entire subbranch** and for every positive completion,
$$
 F\le-D/25,qquad \mathcal P\le-(1/25-\kappa)D .
$$
Here is the exact coefficient certificate. Reflect the endpoint coordinates and conjugate the ports if necessary to put the ratio of negative endpoint amplitudes $U\ge1$. Use charts $U=1+X$, $t_c=k_c/(1+k_c)$, $\alpha=1/(1+d)$ and $Y=\pm Z/(1+Z)$, with nonnegative $X,k_c,d,Z$. Put $e_c=(1-t_c^2)/(1+t_c^2)$ and $c_c=2t_c/(1+t_c^2)$. The masses and coherence are
$$
 (b_-,b_0,b_+)=\left(\frac{e_c^2}{1+U^2},c_c^2,
                           \frac{U^2e_c^2}{1+U^2}\right),\quad
 \gamma_-=\frac{\alpha U e_c}{1+U^2},\quad
 (a_-,a_0,a_+)=\left(\frac{\alpha^2 U^2}{1+U^2},0,
                                      \frac{\alpha^2}{1+U^2}\right).
$$
They cover all positive masses and all feasible endpoint coherences. Limits cover $\alpha=0$, $Y=\pm1$, or any other boundary in the closed parameter domain that stays admissible. The checker forms the physical expression $-F-D/25$ from the rational kernels on four axes. After clearing its common mass denominator to power four and its completion position denominator, it cancels the other two copies of that position denominator by exact division. The resulting polynomial has degree at most six in $Z$. For the positive completion chart every nonzero coefficient is positive. The negative completion chart has 15 negative coefficients. Each is grouped with positive neighboring coefficients along one variable, using $a+b t^2+c t\ge0$ when $a,b>0$ and $c^2\le4ab$, with exact debiting before the next group. This proves the sign despite the failed raw coefficient ansatz. Independent rational evaluations check the polynomial scale and sign in each chart.

A phase-compatible neighborhood follows with an explicit cutoff. For an actual midpoint symbol project the coherence onto the endpoint-only line by first taking $(g/2,0,-g/2)$. If its $b_i^{-1}$ weighted norm exceeds one, project radially onto that unit ball. Radial projection is nonexpansive in the weighted norm and fixes the admissible actual $\gamma$. This gives an admissible endpoint-only comparison within weighted distance
$$
 \epsilon_c=\frac{|\gamma_0|}{2}\sqrt{1/b_-+4/b_0+1/b_+}.
$$
Keep the negative masses fixed and match the actual spare positive mass distribution with the comparison's spare mass. The minimum positive masses change by at most $2\epsilon_c$ in $\ell^1$, using the difference of their squared weighted coherence magnitudes. The spare mass changes by at most the same amount. Therefore $\|\Delta H\|\le5\epsilon_c$ in the common filtered Gram block and $|\Delta D|\le(27/5)\epsilon_c$. The quartic contraction has Lipschitz coefficient five in the Gram block. Consequently
$$
 \mathcal P\le-(1/25-\kappa)D+26\epsilon_c.
$$
This covers arbitrary complex middle coherence satisfying $26\epsilon_c\le(1/25-\kappa)D$, with the original actual defect. The comparison leaves the positive completion variable and uses the same exact completion reduction.

## A full complex subbranch by the gauge moment

In the same notation, assume $0\le g\le1/5$. All complex coherences and all positive completions in this range satisfy $-\mathcal P>E+1/1000$. In particular the entire zero-gauge-mean branch is certified, with the stronger bound $-\mathcal P>E+1/60$.

Indeed put $b=b_0$, $\omega=x+i\sqrt2 k$ and $j_b=b_+-b_-$. The normalized gauge and zero-sum identities give
$$
 t_0=\frac29g^2+\frac{16}{27}g k+\frac{32}{27}|\omega|^2,\qquad
 \mu_2=\frac{2}{27}(4b^2-4b+3j_b^2+6),
$$
as checked by the exact core kernel. The same coherence budget bounds
$$
 1\ge\sum_i|\gamma_i|^2/b_i
 \ge|\gamma_0|^2\left(\frac1b+\frac1{1-b}\right)
 =\frac{4|\omega|^2}{b(1-b)} .
$$
The second inequality is Cauchy–Schwarz on the two endpoint coherences, whose sum is $-\gamma_0$. In particular $|k|\le\sqrt{1/32}<9/50$. Substituting these constraints in $h=t_0-\mu_2+2s/3-2/9$ gives
$$
 -h\ge\frac{2}{27}(8b^2-6b+3)-\frac8{75}g-\frac29g^2 .
$$
The right side is positive throughout $0\le b\le3/4$, $0\le g\le1/5$. The exact checker substitutes the upper endpoint of the $g$ interval. After squaring and doubling the lower bound, it subtracts $8b/243$, the upper allowance $11/1500$ from $\kappa D\le\kappa(9/5)$, and the claimed margin. The resulting quartic in $b$ has strictly positive Bernstein coefficients on all twelve intervals of length $1/16$. For the zero-mean result it substitutes $g=0$ and uses the same coefficient test. The proof retains the actual $D$ in $2|h|^2+E-T$ and uses its uniform bound only to state a numerical margin. No completion dependence is assigned to $t_0$ or $\mu_2$, and the actual complementary energy is retained.

## What remains

The entire midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md). For the other singular mass roots and for every remaining feasible regular quadratic root, the exact completion interval condition from the previous checkpoint is still required. No admissible realization with positive sufficient quartic was obtained.
