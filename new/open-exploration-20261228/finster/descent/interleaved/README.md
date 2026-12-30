# 30 · The symmetric cube charges even the empty caps

[Stationary reduction](../../support/rank/README.md#reduction-to-stationary-supports) · [Cap count](../../joint/cutoff/README.md#3-a-cap-for-each-shape-including-split-spectra) · [Earlier symmetric square](../../range/README.md) · [Cube polynomials](check.py) · [Integer verifier](verify.py) · [Independent reader](replay.py) · [Lean controls](Power.lean)

**Theorem.** At the supplied crossing $\kappa=7/172$, measure the price by $L=64(S+\kappa T)/(1+4\kappa)$, so W and D have price $47/50$. Take any admissible law with arbitrary splitting, orientations, traces and weights. Among positive-trace points use the probability law weighted by squared trace and rescale each point to trace four. With zero padding to two slots of each sign let $\alpha$ be the smaller positive magnitude, $\gamma$ the larger negative magnitude. Put $d_X=(\alpha-\gamma)_+/(\alpha+\gamma)$ with $0/0=0$ as in [Report 26](../../joint/cutoff/README.md).

* If $d_X\le1/5600$ almost surely then **$L>471/500$**. This excludes the entire interleaved class $\alpha\le\gamma$ with an explicit price premium.
* Every law with $L\le47/50$ therefore has **more than $1/471$** of the weighted probability on $d_X>1/5600$. For a normalized law with constant potential on its support at this price or lower, the fraction is **more than $1/250$**.
* In a positive definite stationary witness at least this latter mass must be carried by fewer than $25600\cdot5600^8$ points, by Report 26 and $(1-\sqrt{1-d^2})/2\ge d^2/4$. This leaves the number of points in the rest of the support unrestricted. **The global crossing remains open.**

The argument supplies a common-law constraint valid for every stationary normalized law. A shared pair of scalars must work for the entire distribution of shapes, including shapes with zero cap volume. The last scalar inequality below is computer-assisted. All constants written as decimals are exact.

## 1. A cubic estimate on four root moduli

For normalized trace-four X,Y let $r_i$ be the moduli of the four eigenvalues of XY with algebraic multiplicities. Write $M=\sum r_i/4$, $Q=\sum r_i^2/4$, $w=(\prod r_i)^{1/4}$. The pair price and its excess are
$$C=.86Q-.72M^2,\qquad F=C-.14w^2=.86(Q-M^2)+.14(M^2-w^2)\ge0.$$
Write $e_2$ for the elementary symmetric quadratic and $h_3$ for the complete homogeneous cubic (all unordered triples allowing repetition). We claim
$$
 h_3(r)-20w^3 \le (24M+\tfrac{29}2\sqrt{e_2(r)}) F. \tag{1}
$$

By homogeneity assume $M=1$, the zero case being immediate. Then $1\le Q\le4$, $e_2=8-2Q$. For $Q\ge2$ use $\sqrt{e_2}\ge4-Q$, $w^2\le e_2/6$ by AM–GM on the six pair products, and $h_3=(64+48Q+2\sum r_i^3)/6\le(64+80Q)/6$. The resulting lower bound on the slack is
$$
 (24+\tfrac{29}2(4-Q))(.86Q-.72-.14(4-Q)/3)-(64+80Q)/6\ge32/25
$$
by concavity and the two endpoints.

Suppose there is a negative minimum at fixed sum and product, on the compact nonnegative simplex slice. Then $Q<2$. With sum and product treated as constants, the derivative in coordinate i of the right minus left of (1) is $B r_i/2-r_i^2$ where
$$
 B=.86(24+\tfrac{29}2\sqrt{e_2})-\tfrac{29}2 F/\sqrt{e_2}-8 >8
$$
since $F\le1$ and $\sqrt{e_2}>2$. For positive roots the all-equal case is immediate, and otherwise the gradients of sum and log product are independent. Thus each positive slot solves $B r_i/2-r_i^2=\lambda+\mu/r_i$. Three distinct positive values would sum to $B/2>4$ by the cubic, impossible. With zero slots, hold them fixed and optimize on the positive slots with only the sum fixed. Two distinct positive values would already sum to $B/2$. Thus all positive values agree and $Q<2$ requires three of them.

Up to scaling and permutation this leaves $r=(x^4,\ldots,x^4,1,\ldots,1)$ with i copies of $x^4$, $i=1,2$, $x\ge0$. For i=1 it suffices to consider $x\le2$ since $8(Q-2M^2)=x^8-6x^4-3>0$ above 2. Now M is the actual mean after scaling. The [coefficient file](roots.csv) proves
$$ P_i(x)=40000\left[(29/2)^2 e_2 F^2-(h_3-20w^3-24MF)^2\right]/(x-1)^4>0 $$
after polynomial cancellation. Columns 1–3 are i, left and right endpoints. The rest are ascending coefficients of $(1+y)^{20}P_i((l+hy)/(1+y))$ on $[l,h]$ for i=1, or of $P_i(y)$ itself for i=2. All are positive, covering endpoints by continuity of the original inequality. [Independent interpolation](replay.py) checks the homogeneous identities of degree at most 24 at 25 integer arguments via multiset enumeration. This proves (1), including zero, repeated and nonreal source eigenvalues.

## 2. The whole-law dual

Let $a=\operatorname{tr}(X^2)/4-1$, $g=\sqrt{\det X}$, $H=\operatorname{tr}(\mathrm{Sym}^3 X)$ and
$$
 D=24(1+a)+\tfrac{29}2\sqrt{e_2(X^2)},\qquad N=20g^{3/2}.
$$
Here $e_2$ on matrices uses the spectrum. We use the symmetric power of the linear map, so it preserves multiplication and adjoints. Triangularization gives $\operatorname{tr}(\mathrm{Sym}^3(XY))\le h_3(r)$, with real trace because both factors are Hermitian. Also
$$
 M\le\sqrt{(1+a_X)(1+a_Y)},\qquad
 e_2(r)\le\sqrt{e_2(X^2)e_2(Y^2)} .
$$
Indeed the sum of absolute eigenvalues of a product is bounded by the product of the two Hilbert–Schmidt norms. In a Schur basis, apply Cauchy–Schwarz to the diagonal entries of the product summed in absolute value. Apply this also to the exterior-square maps. Another two-coordinate Cauchy–Schwarz bounds the factor of F in (1) by $\sqrt{D_X D_Y}$.

Use one probability law in both slots, with constant potential c on its support and finite second moment. This includes every minimizing law on a closed normalized class by [Report 19](../../support/rank/README.md#reduction-to-stationary-supports). The same compactness proof there applies given constant potential alone. Put $G=\mathbb E g$. The row average of F is $z_X=c-.14g_XG$ since $w^2=g_Xg_Y$. It is strictly positive on the support. Indeed $F(X,X)>0$ by the inertia and trace constraints ruling out four equal absolute eigenvalues, then use continuity and the definition of support.

For any bounded nonnegative function f of the root point X, multiply (1) by $f_X f_Y$ and integrate. On the right use $2f_X f_Y\sqrt{D_X D_Y}\le f_X^2D_X+f_Y^2D_Y$. On the left independence yields the squared Hilbert–Schmidt norm of $\mathbb E[f\mathrm{Sym}^3 X]$, bounded below by its squared trace divided by the symmetric cube dimension 20. Thus
$$
  (\mathbb E f H)^2\le\mathbb E(20Dz f^2)+(\mathbb E f N)^2. \tag{2}
$$
It follows that **there is one $0\le b\le1$** with
$$
 b^2+\mathbb E\frac{(H-bN)_+^2}{20Dz}\le1. \tag{3}
$$
Indeed minimize the left over $b\ge0$. The function is coercive and differentiable, with denominator bounded away from zero by compactness. At the minimizer take $f=(H-bN)_+/(20Dz)$. Then $b=\mathbb E f N$, including the boundary case since the derivative at zero is nonpositive. Consequently $\mathbb E f H$ equals the minimized expression and (2) bounds its square by itself. This proves (3).

## 3. Split geometry and two scalar budgets

Use the ordered sign groups $1+R\pm p,1-R\pm q$ with $R\ge1,0\le p\le R+1,0\le q\le R-1$. Put $t=(p+q)/2$, $s=(p-q)/2$. Direct [expansion](check.py) gives
$$\begin{aligned}
 a&=R^2+t^2+s^2,& g^2&=(a-1-2t^2)^2-4(Rs-t)^2,\\
 H&=20+12a+8Rts,& e_2(X^2)&=4a^2+104a+2g^2-8H+164.
\end{aligned}$$
Here $a-1-2t^2=(R+1)(R-1)-pq\ge0$, so $a\ge1+2t^2+g$. Interleaving is exactly $t\ge1$.

Set $\delta=1/400$ and call a point exceptional if $t^2<1-\delta$. Let its probability be $\chi$. On ordinary points put $u=a-3-g+2\delta$, on exceptions $u=a-1-g$, always nonnegative. On ordinary points $j=t^2-1+\delta$ satisfies $0\le2j\le u$ and
$$
 4(Rs-t)^2=(u-2j)(u+2g-2j).
$$
Bound $(1+j)(u-2j)$ by $m(u)=u+(u-2)_+^2/8$ by completing the square. Since $Rts=t^2+t(Rs-t)$, on ordinary points
$$\begin{aligned}
 a_*&=3+g+u,\qquad
 H\ge h=28+12a_*-32\delta-4\sqrt{m(u)(u+2g)},\\
 D&\le D_* =24(1+a_*)+\tfrac{29}2\sqrt{4a_*^2+104a_*+2g^2-8h+164}.
\end{aligned}$$

Let $A=\mathbb E a$. The [four-root inequality](../../support/rank/README.md#split-spectra-with-determinant-no-larger-than-the-word-value) gives $4M^2\le3Q+w^2$, hence $C\ge .08(Q+4M^2)-.26 w^2$. The same Gram argument as (2) with the symmetric square gives $2\mathbb E(Q+4M^2)\ge(10+2A)^2/10$. Thus
$$
 c\ge .016(5+A)^2-.26G^2,\quad
 \mathbb E u\le V_c(G)+2\delta+2\chi,\quad
 V_c(G)=\sqrt{62.5c+16.25G^2}-8-G. \tag{4}
$$

We now rule out either of these stationary situations

1. $c\le .942$ with $d_X\le1/5600$ on the support.
2. $c\le .94$ with probability at most $1/250$ on $d_X>1/5600$.

For an exceptional point, $p,q<2$, $\alpha-\gamma=2-2t>\delta$ and $\alpha+\gamma=2R-2s<2R+2$. Hence $R<6$ forces $d_X>1/5600$. For $G\le .6$, (4) gives $A<4$, so $\chi\le1/250+4/36$ by Markov. This contradicts (4) since $V_{.942}<- .32$ throughout this interval by convexity and endpoints. For $G>.6$, $z_X>0$ forces $g<.942/(.14\cdot .6)<12$. An exceptional point with $R\ge6$ would have $g^2>((7)^2-4)((5)^2-4)>144$. Thus all exceptions have large caps, so $\chi=0$ in case 1 and $\chi\le1/250$ in case 2. Now $G>1.3$ follows from (4) since $V_{.942}(1.3)<-.008$ and $V_{.94}(1.3)<-.014$, again using convexity and endpoints. Finally $.14G^2\le c$ forces $G<2.6$ and $g<5.2$ everywhere.

## 4. A finite certificate with unbounded spectral tails

Put $V=V_{.942}$. For each $1.3\le G\le2.6$, $0\le b\le1$, there are numbers $|P|\le .4$ and $0<J\le .35$ such that for **all** $u,g\ge0$ with $.942-.14gG>0$,
$$
 b^2+\frac{(h-20b g^{3/2})_+^2}{20D_*(.942-.14gG)}
 >1.02+P(g-G)+J(V(G)-u). \tag{5}
$$
This is the computer-assisted part. [Dual data](dual.csv) use integers scaled by $10^4$ for the two G endpoints, the two b endpoints, P and J in that order. [Discovery](discover.py) proposed the coefficients by finite linear programs. Only (5) is used, certified on closed intervals by [integer enclosures](verify.py) and [independently replayed](replay.py).

On a box $[A,B]\times[C,D]$ in $(G,b)$, take an upper bound r strictly above $47.1/(7A)$ for g. Since V increases here, a sufficient upper cutoff for u is any number strictly above
$$
 V(B)+(1.02-C^2+\max(P(r-A),-PB))/J.
$$
Beyond it the right side is less than $b^2$. Within the resulting rectangle, bisect the longer side (u on ties), rounding the midpoint down on the grid of step $10^{-12}$. Each [ledger](ledger.csv) word has the binary child path then a terminal sign. For a subrectangle $[l,r']\times[i,v]$, bound the right minus $b^2$ above by
$$
 W=1.02-C^2+\max(P(r'-A),P(l-B))+J(V(B)-i).
$$
A negative upper bound closes the cell with sign s. If $Z=47.1-7Al\le0$, the cell is infeasible (sign z). Otherwise bound h below by using $a_*=3+l+i$ outside the radical and $(g,u)=(r',v)$ inside it. With this lower bound $h_-$ and the upper endpoints in the remaining terms compute upper $K\ge2D_*$ and lower $T\le h_- -20D(r')^{3/2}$. A positive T and $5T^2>KZW$ give sign +. All upper roots in the generator use $\lfloor\sqrt{\lfloor x\rfloor}\rfloor+1$ in scaled units. The independent reader instead works in fractions and rounds radicals outward with denominator $10^{20}$, checks slices for full box coverage and binary prefix intervals for full leaf coverage.

The [independent log](replay.log) records 66 boxes, 100,751 leaves and zero open cases. Its minimum certified slack in (5) on + cells exceeds $10^{-7}$ and on s cells exceeds $10^{-5}$. These are enclosure margins, not estimates of the true minima.

For ordinary points, the left of (3) before averaging dominates the left of (5). For exceptions the integrand including $b^2$ is nonnegative and the right of (5) is bounded by $1.02+.4\cdot4+.35\cdot2.4<7/2$ since $|g-G|<4$ and $V(2.6)<2.4$. Average and use (4) to obtain
$$
 1\ge 1.02-\tfrac72\chi-J(1/200+2\chi)>1
$$
for $\chi\le1/250$. Both stationary situations are impossible.

## 5. From stationary supports to arbitrary laws

The class $d_X\le1/5600$ is closed, being given by $\alpha-\gamma\le(\alpha+\gamma)/5600$. A normalized law in this class with $L\le.942$ would yield a minimizing stationary law in the class by Report 19, contrary to case 1. If any normalized law of price at most .94 has mass $m\le1/1000$ outside this class, condition on the class and drop all other nonnegative costs. This gives $L>.942(1-m)^2>.94$. Case 2 gives the stronger stationary conclusion.

**Stronger bound for arbitrary mass allocations.** In fact $m>1/471$. Suppose otherwise and minimize on the normalized class with $m\le1/471$. This is weakly closed because the large-cap set is open and its mass is lower semicontinuous. The tightness and lower semicontinuity proof of Report 19 gives a minimizer of price $c\le .94$. If both groups have positive mass, variations of bounded density preserving the mass in each group show the row potential is constant almost surely within each, say $r_0,r_1$ for small and large caps. Moving mass from large to small is feasible, so $r_0\ge r_1$. Hence every row almost surely satisfies
$$
 r_X\le c/(1-m)\le .942 .
$$
For a single group use $r_X=c$ directly. The bound holds on the support by continuity, so the compactness argument of Report 19 still applies. In (2)–(3) use $z_X=r_X-.14g_X G$, strictly positive on that compact support as before. Equation (4) still uses the actual average c. The entire case 2 argument now applies because it uses only $z_X\le .942-.14g_XG$, $c\le .94$ in (4), and $m\le1/250$. This gives the same contradiction. The weaker deletion argument above needs no two-group first variation.

For general traces the [positive trace reduction](../../support/mixed/README.md#an-unrestricted-compact-test-with-whole-support-constraints) discards nonpositive-trace pairs and divides the remaining measure weighted by squared trace by its mass, finite at finite price and at least one by the mean-trace constraint. Homogeneity bounds the original price below by the normalized price times the square of that mass. This proves the stated claims. No symmetry, angular independence or deterministic choice of orientation was used.

## Reproduction

Run from this directory, with SymPy available for the first command and Lean 4.36 with Mathlib for the last.

~~~sh
python check.py
python verify.py
python replay.py
lean -j1 Power.lean
~~~

The first two commands accept an optional `--write` to regenerate the polynomial and cell files, respectively. The [finite check log](check.log) and [Lean log](lean.log) record results. Lean covers the determinant and square identities used in the bounds, the large-Q estimate, critical-point algebra, row charge, dual conclusion and final probability contradictions. It does not formalize the spectral functors, measure reduction, calculus or ledger. The two Python readers reject disabled assertions. Neither replay needs the discovery step.
