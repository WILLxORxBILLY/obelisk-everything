# 59 · From a cheap law to all eighty contacts

[Normalization, 15](../../support/mixed/README.md) · [Plane harmonics, 16](../../support/codes/README.md) · [Third draw and spectral transfer, 47](../../cross/wide/README.md) · [Earlier uniform width, 51](../../hinge/width/README.md) · [Hinge certificate, 53](../../hinge/wide/README.md) · [Cloud rigidity, 56](../contact/README.md) · [Sixteen slots, 58](../rival/README.md)

## 1. An unrestricted support theorem in an explicit band

Take independent draws from one probability $\mu$ on trace-four shapes with eigenvalues $1+R\pm p_0,1-R\pm q_0$ in the allowed sign groups. Use the positive-trace reduction in 15 for variable traces. Write
$$
 a=R^2,\quad e=\max(p_0,q_0),\quad A=E_\mu a,\quad d\nu=a\,d\mu/A,\quad
 x=.8-2/a,\quad V=E_\nu x^2,\quad U=1/20000,\quad v_0=(45/10^8)^2 .
$$
The marks here are those of 53, different from 58. The normalized price is $L=64(S+\kappa T)/(1+4\kappa)$ on the corresponding trace-one points, at $\kappa=7/172$.

**Theorem.** For $|x|\le U$ almost surely and $V\le v_0$,
$$
 \boxed{L\ge47/50+.0004V-6500000000\,E_\mu e^2.} \tag{1}
$$
There is strict slack for $V>0$. Thus the crossing holds throughout this class if $E_\mu e^2\le V/16250000000000$, with equality only at uniform D up to common change of basis. This includes the whole balanced band $|x|\le45/10^8$ and allows larger deviations at small mass. There is no bound on support size, no labeling hypothesis, no preferred orientation and no independence inside a draw. In particular this handles arbitrarily many small continuous clouds at once. The older [51](../../hinge/width/README.md) still covers tails and arbitrary splittings under a different, very small integrated hypothesis.

We prove that **any nonpositive minimum of a penalized relaxation must organize itself into sixteen clouds**, with pointwise control even at pairs of zero product mass in the support. The independent third draw controls the average. A first variation controls each row. Two further independent conditional draws then control each edge. Applying 56 only at the end avoids assigning labels to arbitrary competitors.

## 2. Use a continuous relaxation, even for split spectra

Use the oriented unit simple bivectors X,Y of the two spectral groups with any common measurable choice at ties. Write $m=X\cdot Y,\ d=|X\wedge Y|$, so $|m|+d\le1$. Put $i=.2+x,j=.2+y$ with y the second mark,
$$
 t_i=1/\sqrt a,\quad q_i=\sqrt{1-1/a},\quad l=q_iq_j-t_it_j,\quad b=q_iq_j+t_it_j,\quad
 g(c)=(c+b)(c-l)_+,\quad J_D=(g(m+D)+g(m-D))/2 .
$$
Let $k=25/9,\ G=.1-.23(x+y)+.2xy$, and set
$$
 J_*=\min_{0\le D\le d}\{J_D+10^6(d-D)^2\},\qquad
 L_*=.94+A^2 E_{\nu^2}(J_*-G).
$$
Equivalently the pair cost in $\mu$ is $.14(a-1)(a'-1)+aa' J_*$. Here and below a minimizing D can be chosen continuously in the pair by strict convexity and compactness (or use any minimizing value pointwise). The equilibrium calculation uses only continuity of the kernel. For $s=e+e'<.12$, [47 §5](../../cross/wide/README.md#5-actual-split-spectra) allows $D=(d-40s/\sqrt{aa'})_+$ with error $66s^2$. Restoring the penalty costs at most $1600\cdot10^6s^2$. For larger s take $D=d$ with error $17666s^2$. Thus $L\ge L_*-6500000000 E_\mu e^2$ by $E s^2\le4E e^2$. In particular we never infer balance from small price.

## 3. Quantitative angular slack

Keep exactly the forms C,H,Z, polynomials f,F, caps $L_{ij}$ and coefficient $R_0$ of [53 §3](../../hinge/wide/README.md#3-proof). Define
$$
 K=Cm+H(m^2+d^2/3-.2)+Z(m^3+md^2-3m/7)+R_0((m-l)_+-\sqrt{L_{ij}L_{ji}}).
$$
The first three kernels are positive semidefinite by the corrected lifts in 16 and the positive marked forms in 53. The last has nonnegative integral against every iid pair law by [47 §2](../../cross/wide/README.md#2-a-nonlinear-cap-comparison-without-a-row-error). In particular K is copositive, with $K_{ii}<4.3$ by substitution. Define the slack W (unrelated to the ten-word law) by
$$
 k(J_*-G)=K+.07(x^2+y^2)-.4(x-y)^2+W . \tag{2}
$$
It is pointwise nonnegative by 53 (2), using $d^2\le1.1D^2+11(d-D)^2$ and $F<k$. Write $u=m-l$. The following five estimates hold throughout this smaller band.

| Range | Lower bound on W |
|---|---|
| A, $m\ge.6$ | $.55(1-m)$ |
| $m\ge.95$ | $2.6(1-m)$ |
| B, $-.2\le m<.6$ | $.09(\lvert u\rvert+d)-3\cdot10^{-9}$ |
| $\lvert m-.2\rvert\le.02,\ d\le.05$ | $1.1\max(\lvert u\rvert,d)-.31\cdot10^{-6}$ |
| C, $m<-.2$ | $.1(m+.6)^2+.06d^2-100(x^2+y^2)$ |

Here are details to reproduce the margins. We have $|l-.2|\le U$ by monotonicity. The coefficient sums of C,H,Z,F,f after subtracting the zero-mark values cost less than $.0002,.0003,.0003,.0004,.001$ respectively on the box. Use $1.1 F_+ D^2$ in place of $Fd^2$ as in 53, retaining $10^6(d-D)^2$ in the slack. For the C row make that replacement with $F+.06$ wherever needed.

* Above l, 53 gives chord surplus $u(1-m)[H+Z(1+l+m)-k]$. Subtract at most $.1k(1-m)^2$ for $m>.8$ for the increased spread coefficient. This gives both A rows. On B it gives $.8u$ and within $.02$ of $.2$ gives $1.5u$. For $D>u$ the additional surplus is $k(D-u)(2q_i q_j-D+u)/2$, at least $.27(D-u)$ and at least $1.5(D-u)$ if $D\le.05$. These bounds give the B rows with D replacing d before the stated errors.
* Below l put $v=l-m$. On $[-.5,-.2]$ use $-f-1.1(F+.06)_+v^2\ge.1(m+.6)^2$. On $[-.2,0]$ use $-f-1.1F_+v^2\ge.18v$. At zero marks both branches have margins above $.0018,.003$ respectively by degree-three Bernstein tests at spacing $.01$. Perturbing f,F,v costs less than $.0015$ using the bounds above. For $D>v$ the extra $k(q_i q_j(D-v)+(D-v)^2/2)$ pays the increase in the quadratic term and $.09(D-v)$ since the relevant positive coefficient before the factor 1.1 is below $.735$ and $v\le.701$.
* On $[0,l]$ use the Bernstein bound in 53 with $t=m/l$, giving $v(.5+.3t+.45t^2)$ after allowing $.4(x-y)^2$. The bracket exceeds 1.1 for $m\ge.18$. Again the increment above v pays $1.1(D-v)$ since $k q_i q_j-2.2Fv>1.1$ and $k/2>1.1F$. Passing from D to d costs at most the square of the Lipschitz coefficient divided by $4\cdot10^6$ in either B row.
* On $[-1,-.5]$ both caps are active and $F<-.24$. Drop the nonnegative hinge cost. Put $H_*=R_0(L_{ij}+L_{ji})/2-f$. At zero marks this is $(5m+3)^2(643-5339m)/68400\ge1.2(m+.6)^2$, with each first radial derivative bounded by $6|m+.6|$ by exact division. Each second derivative has magnitude below 60. Indeed $t_i$ and its first two derivatives are bounded in magnitude by $.64,.4,.26$, and $b_i^*=t_i(5/3+1.3x)$ by $1.06,.18,1.5$. For $L_{ij}=(b_i^* t_j-m)^2/(1+(b_i^*)^2)-q_j^2$ these give $.04\le L_{ij}\le1$, first derivatives below 2 and seconds below 20 (use $1.053<b_i^*<1.055$ for the value). The f seconds are below 30. The cost of restoring the geometric mean is at most $R_0(L_{ij}-L_{ji})^2/(8\cdot.04)$ with $|L_{ij}-L_{ji}|\le4(|x|+|y|)$. Taylor's formula, $R_0<.201$ and $6|m+.6|(|x|+|y|)\le(m+.6)^2+18(x^2+y^2)$ give the last row.

## 4. From the total slack to every row

On the compact space of probability laws $\nu$ of marked planes in $|x|\le U$, minimize the continuous functional
$$
 kE(J_*-G)-\delta V+P(V),\qquad \delta=.0002,\quad P(V)=1000(V-v_0)_+^2/v_0.
$$
Every such law comes from some $\mu$ by inverse reweighting. Uniform D gives zero. At a minimum, (2) gives
$$
 EK+EW+P+(.14-\delta)V\le.8\operatorname{Var}_\nu x\le.8 V .
$$
Thus $\operatorname{Var}_\nu x\ge.17V$, $EK+EW\le.661V$, $V<1.03v_0<2.1\cdot10^{-13}$ and $P'\le60$. For the V bound use $1000(.03)^2>.661(1.03)$ and monotonicity of $P(V)/V$ above $v_0$.

Write $E_i$ for integration in the second slot with the first fixed at any support point i. Adding a point mass with infinitesimal probability gives a nonnegative first variation. Its mean is zero, so continuity gives equality **everywhere on the support**. Thus
$$
 k E_i(J_*-G)=k E(J_*-G)+(\delta-P')(x^2-V)/2
 \le .0001 x^2+31V .
$$
Applying copositivity to $\nu+t\delta_i$ for all $t\ge0$ gives $E_i K\ge-\sqrt{K_{ii} EK}$. Hence
$$
 E_i W\le\sqrt{4.3\cdot.661 V}+.4(2U)^2+.0001U^2+31V
 \le s:=8\cdot10^{-7}. \tag{3}
$$
For the first and second harmonic $\Phi$ use its corresponding marked matrix B from 53. The marked vector mean has squared norm at most $.661V$, by positivity of the other contributions. Project the marked factor on its unit constant column. Since $\|\Phi\|\le1$,
$$
 \|E\Phi\|\le\sqrt{.661V/B_{00}}+
 (|B_{01}|\sqrt V+|B_{02}|V)/B_{00}.
$$
Consequently both $|E_i m|$ and $|E_i(m^2+d^2/3-.2)|$ are below $10^{-6}$ for every root.

## 5. Recovering sixteen labels from the measure

All row integrals here are unnormalized, including restrictions to A,B,C. From the table,
$$
 E_{i,A}(1-m)\le s/.55,\quad E_{i,B}(|m-.2|+d)\le w:=(s+3\cdot10^{-9})/.09+U,
$$
$$
 E_{i,C}(m+.6)^2<.000011,\quad E_{i,C}|m+.6|\le.00332,\quad E_{i,C}d^2<.000019 .
$$
For the last row use $E_i(x^2+y^2)\le U^2+V$. Also $E_i d^2<.00004$ by $d\le1-|m|$ on A and $E_{i,B}d\le w-U$.

Compare the indicators of A,C with $(m-.2)(m+.6)/1.28$ and $(m-1)(m-.2)/1.28$. For the first numerator the A error is at most $2.4(1-m)$, the B error at most $1.2|m-.2|$, the C error at most $.8|m+.6|+(m+.6)^2$. For the second use $.8(1-m),1.2|m-.2|,2.4|m+.6|+(m+.6)^2$ respectively. By the two harmonic estimates the masses of A,C in every row are within $.0025,.007$ of $1/16,5/16$ respectively.

For arbitrary support points i,j, choose a support point h in A of j with $W_{ih}+W_{jh}\le2s/.06<.000027$, using (3). Then $|X_j-X_h|<.01$. For i,h the table gives either the same closeness, or $|m-.2|,d<.00036$, or $|m+.6|<.017$. Transfer to i,j by the triangle inequality, using that wedging with a simple unit plane is a contraction. Thus every pair lies in one of
$$
 |X_i-X_j|\le.02,\qquad |m-.2|,d\le.02,\qquad |m+.6|\le.027 .
$$
The first relation is an equivalence by the gaps between the ranges. A pair of different classes has constant B or C designation by the same gaps. Each class has mass in $[.06,.065]$, giving exactly sixteen classes. Each has five C neighbors by the C mass bounds.

To identify the graph, independently draw one representative per class under conditional $\nu$. The expected sum over unordered distinct classes of $W+x^2+y^2$ is bounded by $2.661 V/(2\cdot.06^2)<8\cdot10^{-11}$, so choose a tuple attaining this bound or better. Every cosine between these representatives is within $.0004$ of its designated ideal value by the table and monotonicity of l. Three C edges in a triangle are impossible by the norm of the sum. The five C neighbors of an anchor therefore have mutual B edges. Their sum plus three times the anchor has norm at most $\sqrt{60\cdot.0004}$. Testing against each of the ten remaining representatives forces exactly two C edges to the five, since the possible ideal inner products are $1.6-.8j$ for $0\le j\le5$.

For clarity use the canonical even five-sign vectors divided by $\sqrt5$, anchor all plus. Its five C neighbors form a basis. The other ten canonical rows realize each two-subset once and their coefficients in this basis have absolute sum at most 3, by direct sign expansion. Assign the canonical row with matching subset to each remaining representative. The error of reconstructing it by the corresponding combination of the five actual neighbors is at most $\sqrt{16\cdot.0004}=.08$ in norm, expanding the squared error in the perturbed Gram. Thus for two remaining representatives their cosine differs from that between assigned rows by at most $.08(2+.08)+9\cdot.0004<.4$. Repetition is impossible and all other designations agree. This proves the graph is D, without any assumption on how the orientations were chosen.

## 6. Propagate to every interclass contact

A row estimate alone need not bound a pair of exceptional points. For arbitrary X,Y in adjacent classes, independently draw P,Q from the respective classes using conditional $\nu$ (each symbol includes its own mark). The A bound gives
$$
 E|X-P|^2,\ E|Y-Q|^2\le 2s/(.06\cdot2.6).
$$
Expand $u(X,Y)$ as $u(X,Q)+u(P,Y)-u(P,Q)$ plus $(X-P)\cdot(Y-Q)$ minus the mixed difference of l. The latter is bounded by $10U^2$ directly from its two products, since both univariate derivatives have magnitude below one. Use the same bilinear expansion for the wedge before taking norms. For this last mixed term use $|\alpha\wedge\beta|\le\sqrt6|\alpha|\,|\beta|$ for general bivectors, **or** the sharper bound below. The difference of two simple bivectors lies in a four-space and has at most two orthogonal simple terms, so
$|(X-P)\wedge(Y-Q)|\le\sqrt2 |X-P|\,|Y-Q|$.
In fact for a rank-at-most-four bivector this operator norm is at most its norm: in canonical coordinates $\alpha=a e_{12}+b e_{34}$, the three columns $e_{12},e_{34},e_{56}$ split into the functional $(b,a)$ and the column $(a,b)$ with disjoint outputs. The other basis columns each give a single distinct output with coefficient zero, a or b, disjoint from those outputs. Hence the same product bound as for the dot product applies.

Use (3) on the first two pairings, and the total slack on the third. The refined B bound now gives, for every such pair,
$$
 \max(|u|,d)\le
 \frac{2s/.06+.661 V/.06^2+3\cdot.31\cdot10^{-6}}{1.1}
 +\frac{2s}{.06\cdot2.6}+10U^2<.000038 .
$$
Multiplying by $\sqrt{aa'}\le2.501$ gives both $10^{-4}$ tests in [56 (1)](../contact/README.md). Its opposite inequality follows immediately from the C range. The label masses under $\mu$ lie in $[.059,.067]$ by inverse reweighting.

## 7. Return to the relaxed price

Use independent draws in each class now under **conditional $\mu$**. Put $z=\sqrt{a-1}$ and on an edge write $r=\sqrt{aa'}u,\ b_1=\sqrt{aa'}d,\ b_2=\sqrt{aa'}D$ for the minimizing D. Apply [56 §§4–6](../contact/README.md#4-a-quadratic-bound-on-the-mean-displacement) to each transversal. The determinant and exact self terms contribute at least
$$
 .94+.015\operatorname{Var}_{16} z-.8375\sum r/80-5.5\sum(r^2+b_1^2).
$$
Replacing the self terms by independent within-class pairs costs at most $4.5\sum E(r^2+b_1^2)$ after averaging, since each mass is at most .07. Indeed at $m>.95$ the same bound used in 56 holds for every D by convexity at the active center, $aa' J_D\ge(1+\sqrt{aa'}m)^2-(a-1)(a'-1)$. The geometric displacement estimates of 56 use the actual wedge $b_1$ throughout.

For each undirected edge the retained price above the determinant floor, counting both orders, is at least
$$
 .0067[(r+b_2)_++(r-b_2)_+]+2(.059)^2 10^6(b_1-b_2)^2 ,
$$
using $zz'\ge1.4$. The bracket term less $.8375 r/80$ pays $.0014(|r|+b_2)$ by 56. Together these pay $10(r^2+b_1^2)$ by $b_1^2\le1.1 b_2^2+11(b_1-b_2)^2$ and the pointwise $10^{-4}$ bounds. Opposite terms above the floor are nonnegative. Thus
$$
 L_*\ge.94+.015 E\operatorname{Var}_{16}z .
$$
For the uniform mixture of the sixteen conditional laws the expected transversal variance is at least $15/16$ of the mixture variance, by independence and the variance decomposition. The density of $\nu$ relative to this mixture is bounded by $16(.067)(2.501/2.499)<1.1$, and $dz/dx>1$. Using the pair formula for variance gives
$$
 L_*\ge.94+.015(15/16)(.17/1.1^2)V
 \quad\text{whereas}\quad L_*\le.94+2.501^2\delta V/k
$$
at the minimum. The lower coefficient strictly exceeds the upper one. Hence every minimum has $V=0$, and the minimum is zero by (2) and the D test. On $V\le v_0$ the penalty vanishes. Since $2.499^2\delta/k>.0004$, (1) follows. At $V=e=0$ the actual equality classification is [14](../../support/triples/README.md).

[Direct exact tests](check.py) · [Independent replay](replay.py) · [Lean scalar steps](Force.lean). The analytic argument uses the continuum certificate of 53. The controls do not formalize compactness, integration, the full geometric proof or the older spectral results. The band hypotheses are essential to this proof. It gives no unrestricted lower bound of .94.
