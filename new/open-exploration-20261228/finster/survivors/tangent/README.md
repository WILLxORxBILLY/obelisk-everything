# 86 · A first-order obstruction on genuine independent populations

[Joint certificate, 82](../union/README.md) · [Original gap domain, 79](../../realization/competitors/README.md) · [Local price, 60](../../closure/sharp/README.md) · [False pair statistics, 64](../../bridge/obstruction/README.md)

There is a structural reason a uniform fractional charge of the missing terms fails. It occurs **even for actual independent populations**, even with no splitting, inside one Clifford star. We give a single explicit path working for every comparison in the class. The path is more expensive than D. This separates failure of the proof strategy from a counterexample to the crossing.

## 1. Statement

Use the compact variables of 82 on a common star, hence $d=0$. For $n,n'\in S^4$, $m=n\cdot n'$, let
$$
 f(s,t,m)=.14(1-s)(1-t)-.94st+[s+t-1+m^2+2\sqrt{st}\,m]_+ .
$$
The star formula in [16](../../support/codes/README.md) gives equality $(L-.94)/A^2=E_{\nu^2} f$. Suppose a real symmetric PSD kernel $K(s,t,m)$ is continuous on a closed interval about $.4$ together with the isolated radius mark $.6$ (in both variables and all angles). Assume
$$
 K\le f \quad\text{on}\quad \{-1\}\cup[-.6,.2]\cup[.9,1]
$$
for these marks. No assumption off those angles, no polynomial degree cap and no radial derivatives. This includes the kernel in 82 by taking the interval sufficiently small. Let $r=f-K$, $N=E_{\nu^2}[-r]_+$ and $C_*=E_{\nu^2} K+E_{\nu^2}[r]_+$. The measures in §3 satisfy, as $u\downarrow0$,
$$
 \liminf N/u\ge2539/265200,\qquad C_*-N=(L-.94)/A^2=O(u^2)>0 .
$$
In particular $N/C_*\to1$. No fixed fractional reduction $N\le(1-\epsilon)C_*$ can prove the comparison on all populations, even if the entire Gram contribution is available. This leaves possible exact cancellation with a positive second-order remainder, or a different joint comparison. A noninvariant continuous kernel purporting to give such a **uniform** improvement on every rotation also fails. Average it over common rotations. PSD and the pointwise hypothesis survive. Convexity bounds the new N by the average old N, and $C_*-N$ is rotation independent, preserving the proposed fractional bound.

## 2. Both slopes are forced

Here are the harmonic details used in the proof. Expand $K=\sum_{j\ge0} k_j(s,t)P_j(m)$ in normalized Gegenbauer polynomials of index $3/2$. For any finite list of radii, integration against a common degree j spherical harmonic and arbitrary weights on that list gives a positive semidefinite coefficient matrix, by the addition formula. Positive scaling by the dimension gives the displayed normalization. The coefficients are continuous by integration. For clarity, convolving one angular variable with the unit-ball Poisson kernel multiplies the j-th term by $\rho^j$ for $0<\rho<1$. At $m=1$ on a diagonal mark the nonnegative series therefore sums in the limit to $K(s,s,1)$ by the approximate identity. Cauchy for each coefficient and $|P_j|\le1$ give absolute convergence and recover K everywhere by the same limit.

Inside any compact angular subinterval of $(-1,1)$ the m derivative is continuous jointly, including in the radial marks. Indeed the Gegenbauer integral
$$
 P_j(m)=E(m+i\sqrt{1-m^2}T)^j,\qquad
 d\Pr(T)=2\sqrt{1-T^2}\,dT/\pi,\quad -1<T<1
$$
follows also by expanding with moments $E T^{2k}=\mathrm{Catalan}_k/4^k$ and zero odd moments. Differentiation costs at most a constant times $j E\exp[-c(j-1)(1-T^2)]$, $c>0$. The expectation is $O(j^{-3/2})$ by bounding $1-T^2$ between $1-|T|$ and $2(1-|T|)$ in the integral. The derivative tail is thus uniformly small by the bounded sum of absolute coefficients. This is where radial continuity suffices.

At $s=t=.4$, D has cosine rows $1,5\times(-.6),10\times .2$. The corresponding prices f are $1.5,-.1,-.1$. Since their row sum is zero and K is PSD, contact holds at all three. The nonnegative harmonic row sums $1+5P_j(-.6)+10P_j(.2)$ vanish exactly at $1,2,3,7$. Direct evaluation through 9 and the integral bound for $j\ge10$ suffice. With $q(m)=E(m^2+(1-m^2)T^2)^5$, $5q(.6)+10q(.2)=.893318656<1$. Thus every other degree has $k_j(.4,.4)=0$ and also $k_j(.4,t)=0$ by PSD.

Write $K_D=K(.4,.4,\cdot)$ with coefficients $(a,Y,b,T_7)$ in these four degrees. Contact gives
$$
 a=.5-4b/25-1046T_7/3125,\qquad
 Y=1-21b/25-2079T_7/3125 .
$$
The extra mark $.6$ is decisive. At $(.4,.6,0)$ only degree two survives since degrees 1,3,7 are odd. Hence $-k_2(.4,.6)/4\le-.192$. At $(.6,.6,\pm1)$ averaging cancels the odd terms and all even coefficients are nonnegative, so $k_2(.6,.6)\le.884$. Consequently $Y\ge.768^2/.884=18432/27625$. Define
$$
 a_0=-K_D'(-.6),\qquad b_0=K_D'(.2)-.536 .
$$
Exact elimination gives
$$
 b_0=\tfrac43(Y-.652)+858T_7/3125\ge1682/82875,\qquad
 a_0-2b_0=.072+3432T_7/3125.
$$

At equal marks s put $\ell=1-2s$, $K_s=K(s,s,\cdot)$, $r_s=f(s,s,\cdot)-K_s$. The hinge input is $(1+m)(m-\ell)$. Apply PSD on the **unchanged** D directions at this new mark. Writing $E_s=.14(1-s)^2-.94s^2$, we have
$$
 r_s(1)+5r_s(-.6)+10r_s(\ell)
 \le16E_s+4s-10(K_s(\ell)-K_s(.2)).
$$
This compares the D kernel row with the zero hinge at the displaced kink. The right side is $-10b_0(\ell-.2)+o(|\ell-.2|)$ by angular derivative continuity. If $\ell=.2+u$, the first two residuals are nonnegative. Thus $r_s(\ell)\le-b_0u+o(u)$. If $\ell=.2-u$, the first and last residuals are nonnegative. Thus $r_s(-.6)\le2b_0u+o(u)$, and moving to $-.6-2u$ gives $r_s(-.6-2u)\le-2(a_0-b_0)u+o(u)$ since the hinge stays inactive. Both missing angular sectors must incur a linear loss.

## 3. One common law sees both gaps

Take all 16 even-parity five-sign vectors $\sigma$. With $i=\sigma_1$ put
$$
 s_i=.4+i u/2,\quad p_i=.5+i k u,\quad
 n_\sigma=(i\sqrt{1-2s_i},\sqrt{s_i/2}(\sigma_2,\ldots,\sigma_5)).
$$
Use mass $p_i/8$ on $(I+s_i^{-1/2}\Gamma(n_\sigma))/4$ in a common five-generator Clifford star. These are trace-one admissible matrices for small positive u and fixed real k. Each vector has length one. Within a layer the suffix differs in 0,2,4 positions with counts $1,6,1$, giving cosines $1,\ell_i,2\ell_i-1$. Across layers it differs in 1 or 3 with four of each,
$$
 m_\pm=\pm\tfrac12\sqrt{.64-u^2}-\sqrt{.04-u^2}.
$$
The within-layer hinge is paid only on the diagonal. Across layers only $m_+$ pays, with
$$
 h=(\sqrt{s_+s_-}+m_+)^2-(1-s_+)(1-s_-)=5u^2/2+O(u^4).
$$
Therefore with $A=\sum_i p_i/s_i$,
$$
 L=.14(A-1)^2+\sum_i p_i^2/(2s_i)+p_+p_-h/(s_+s_-)
 =.94+u^2\{2059/640+\tfrac52(k-23/20)^2\}+O(u^4).
$$
Use $k=23/20$. This is optimization of the masses on the displayed path only, a different freedom from the relaxed coefficient in 60. Each layer has limiting $\nu$ mass $1/2$. Its one negative contact or six positive contacts contribute to N with limiting weights $1/32$ and $6/32$, respectively. The resulting lower coefficient is
$$
 [2(a_0-b_0)+6b_0]/32=(a_0+2b_0)/16\ge2539/265200 .
$$
This proves §1. The argument does not assume that a negative price can be realized by choosing the two favorable pair rows and dropping the others.

## 4. Reproduction

[Exact harmonic test and Arb computation](check.py) · [independent interval replay](replay.py) · [formal controls](Debt.lean) · [path ledger](path.csv) · [generator log](check.log) · [replay log](replay.log) · [Lean log](lean.log)

The ledger uses K of 82 alone. At $u=1/\mathrm{den}$ the five stored integers are strict lower endpoints in units $10^{-24}$, with width three units. In order these enclose $(L-.94)/u^2$, $EK/u^2$, the parts of $N/u$ at negative then positive cosine, and $C_*/u$. The second computation constructs all 13,056 ordered pairs over 51 laws using suffix dot products, a Gegenbauer recurrence and 94-decimal interval arithmetic. It also verifies the exact price series. The asymptotic proof is independent of those samples. The [shared replay](../verify.sh) includes four Lean scalar lemmas, without formalizing the harmonic analysis.
