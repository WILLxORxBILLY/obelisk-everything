# 54 · Global completion of closed demicube contacts and a cost bound for split clouds

[Sign fixture and hinge](../wide/README.md) · [Local boost calculation](../../support/split/README.md) · [Trace normalization](../../support/mixed/README.md) · [Incidence](../../support/triples/README.md) · [Finite checks](check.py) · [Second reader](replay.py) · [Lean controls](Orbit.lean)

## 1. What the hinge can miss

Use the sixteen even five-sign rows $\sigma$ from [the native comparison](../../cross/wide/Modes.obl). Call Hamming distance two an edge, four an opposite pair. There are 80 edges and 40 opposite pairs. At $\kappa=7/172$ the normalized goal is $L=\mathbb E C\ge c_*=47/50$ on the trace-four shape probability. The [preceding hinge test](../wide/README.md) pays a linear premium on the sign fixture, with actual gain $45\rho/32$. Here is a different exact test.

On auxiliary coordinates $(v,z)\in\mathbb R^5\times\mathbb R$ use $[(v,z),(w,t)]=v\cdot w-zt$. Start at $(\sigma/\sqrt2,\sqrt{3/2})$. Put $p=1/400$, $h=2\sqrt3 p/(1-3p^2)$, $c=(1+3p^2)/(1-3p^2)$. Replace $(v_1,z)$ by $(cv_1+hz,hv_1+cz)$, leaving the other four spatial coordinates unchanged. Call the outputs $(v_i,z_i)$. Use actual balanced shapes $I+\Gamma(v_i)$, $a_i=1+z_i^2$, $x_i=.8-2/a_i$, $A=16/\sum 1/a_i$, $\mu_i=A/(16a_i)$. Thus ν of Report 53 is uniform. All $z_i>0$, $|x_i|<1/40$. On edges $1+v_i\cdot v_j=z_i z_j$. On opposites it is $z_i z_j-2$ with $z_i z_j>1$. No distinct pair has positive angular excess. The 64 directed edges across different first signs lie **exactly** at the hinge with unequal radii. Hence
$$
 .14V+E\Pi=.07(x_+^2+x_-^2)-.1(x_+-x_-)^2\in(-6.1,-5.9)10^{-6},
$$
$$
 L-.94=.14(A-1)^2+A/4-.94\in(40,41)10^{-6}.
$$
[Exact fractions](check.log) and [two-mass replay](replay.log) verify both strict signs. This defeats sufficiency of the new test. We now settle **all** closed contacts of this graph under the one-sided hypothesis below, at arbitrary radii.

## 2. A global rigidity theorem

Let $X_i$ be oriented unit simple plane bivectors in $\mathbb R^6$, $z_i\ge0$, $v_i=\sqrt{1+z_i^2}\,X_i$ and $w_i=(v_i,z_i)$, using the same indefinite product with the spatial dimension enlarged. Assume
$$
 [w_i,w_j]\le-1\quad(i\ne j),\qquad
 [w_i,w_j]=-1,\quad X_i\wedge X_j=0\quad(i\sim j). \tag{1}
$$
For balanced shapes use $z_i=\sqrt{a_i-1}$. The first condition says $m\le l$ on distinct pairs. Requiring zero excess at the upper hinge $m=l$ on edges forces the wedge condition by the two-block formula. There is no closeness assumption on any opposite pair or restriction on the radius range.

**Theorem.** The planes lie in one star and the entire Gram matrix is forced. Every opposite entry is $-3$. In star coordinates the sixteen $w_i$ are a single Lorentz transform of $(\sigma_i/\sqrt2,\sqrt{3/2})$. Allowing any boost direction and magnitude and spatial orthogonal changes of coordinates in §1 therefore includes every possibility. The indefinite product is auxiliary, with no new physical or native operation.

**Star reduction.** For any vertex the five opposite labels form a clique. Their spatial Gram matrix is $2I-\mathbf1\mathbf1^\top+zz^\top$, of rank at least four. Pairwise incident two-planes either share a line or all lie in one three-space. Indeed fix two intersecting planes. Any third missing their common line must lie in their sum. A plane through that line leaving the sum cannot meet that third plane. The three-space option has bivector span at most three. The common line is unique since an incident clique of five has no repeated planes. Equal orientations contradict (1) and antipodes on an edge would require both z zero, impossible against another clique member. Two adjacent vertices have two common opposite labels. Their cliques thus share the same line. Connectivity gives a common star. Identify its bivector span with $\mathbb R^5$.

**Eight labels at a time.** Fix one coordinate and one sign. The eight rows in this class form four opposite pairs with all cross pairs adjacent. Write each pair as $s_r\pm d_r$ in the indefinite space. The differences $d_r$ are mutually orthogonal positive vectors with $[d_r,d_r]\ge1$ and orthogonal to all four centers $s_t$. Hence the centers lie in a space of signature $(1,1)$. Their Gram matrix is
$$
 \operatorname{diag}(a_r)-\mathbf1\mathbf1^\top,\qquad
 a_r=1+[s_r,s_r]=(3+[w_r^+,w_r^-])/2 .
$$
If all four $a_r$ are nonzero the rank is at least three. With a zero, subtract its row and column from the others to see rank $1+\#\{a_r\ne0\}$. Thus at least three centers have norm squared $-1$ and coincide, since their differences are null and orthogonal to a timelike center. At most one opposite pair is exceptional per class. Its center differs by a spacelike vector, so any exceptional entry is strictly above $-3$.

**The exceptional graph.** Each opposite pair belongs to one of these ten classes, at the unique common coordinate. Mark an opposite pair bad if its entry differs from $-3$. There are at most ten bad pairs. At a vertex i and for any coordinate r look at the eight rows with r sign different from i. In each opposite pair one endpoint is adjacent to i and one opposite. These four opposites are exactly the opposites of i indexed by coordinates other than r. Since three centers coincide, at least three of those four opposite entries in row i are equal. This holds after deleting any one of the five entries. At least four of the five are therefore equal (if the largest multiplicity were three, delete one of those three).

Bad degrees can only be 0, 1, 4 or 5. Moreover if i has degree one, its unique bad partner j has degree five. Indeed, for each of the four coordinates on which i and j differ, j's pair in the corresponding class must be the exceptional one, by the unequal sums against i. These give the other four bad pairs at j.

Let H consist of vertices of bad degree at least four. Each bad pair meets H. There are at most five vertices in H by the degree sum. The opposite graph is triangle free (two distinct opposites of a vertex are adjacent), so four or five high vertices would force at least $16-4$ or $20-6$ bad pairs by the triangle-free edge bound. Three would force at least $12-2=10$, with all three degrees four in the equality case. Each then has a degree-one neighbor, a contradiction. Two high vertices must each have degree five and must be opposite, since otherwise their two common opposites would be of degree at least two. Thus deleting at most two mutually opposite labels removes every bad entry.

**Closing the last row.** The remaining rows have the canonical Gram and span the full six-dimensional indefinite space. Indeed after deleting two labels the remaining sign rows with a constant column have rank six. The full column Gram is $16I$ and each removed row costs at most 6 in operator norm. A basis maps isometrically to the canonical one and its inner products determine every other remaining row. For each deleted i all ten adjacent labels remain. Their spatial vectors span the affine hyperplane $v_i^0\cdot v=1/2$ where $v_i^0=\sigma_i/\sqrt2$, since the differences of two-subset indicators span the sum-zero hyperplane up to coordinate signs. Hence the missing point has spatial part $a v_i^0$ and time $(1+a/2)/\sqrt{3/2}$. Its unit norm gives $(a-1)(7a+5)=0$. Against any remaining opposite its entry is $-1-2a\le-1$, forcing $a=1$. This proves the theorem. [Independent enumeration](replay.py) recovers just 1, 16, 40 possible exception patterns before this last step.

For W use five opposite pairs with all cross entries $-1$. Choose one from each pair to obtain a five-clique of spatial rank at least four. Changing one choice keeps four common planes. Thus all ten belong to one star. The five differences leave only a timelike line for the centers, forcing all centers equal of norm squared $-1$. The model is $(\pm\sqrt2 e_j,1)$.

## 3. Conditional payment at one orientation, with arbitrary spectra

Here X denotes a trace-four shape rather than its plane. Put $g=\sqrt{\det X}$, $\beta=.14$ and $F=C-\beta gg'\ge0$ by AM–GM. On an arbitrary conditional probability with one fixed sign plane, choose the corresponding two-dimensional complex blocks. The positive and absolute negative blocks are
$$
 u I+P\cdot\sigma,\quad v I+Q\cdot\sigma,\qquad u=R+1,\quad v=R-1
$$
with the three Pauli matrices, $|P|\le u, |Q|\le v$. Zero padding is allowed. For **independent** draws from this law we have
$$
 \boxed{E F\ge 2+2E g+2(ER)^2+.07 E|P|^2+.08 E|Q|^2.} \tag{2}
$$
Use finite second moments, automatic at finite price by [Report 19](../../support/rank/README.md). For balanced shapes the estimate is exact even at mixed radii.

**Proof.** The two blocks of the product have nonnegative roots (by PSD congruence and continuity). Let their half-sums and half-gaps be $m=uu'+P\cdot P', n=vv'+Q\cdot Q'$ and $h,k$. Since $mn\ge gg'$,
$$
 F\ge (m-n)^2/4+.43(h^2+k^2).
$$
Indeed the difference is $.14(mn-gg')$. Expanding the first square and dropping only the quadratic term in the two dot products gives after integration
$$
 2ER^2+2(ER)^2+2E(RP)\cdot EP-2E(RQ)\cdot EQ .
$$
For a block $(u,P)$,
$$
 E h^2=2Eu^2\,E|P|^2-(E|P|^2)^2+2|E(uP)|^2+
 \operatorname{tr}\big((E PP^\top)^2\big).
$$
This is the half-sum square minus the product of the two block determinants. The last term is at least $(E|P|^2)^2/3$. Completing the square in $EP$ bounds $2E(RP)\cdot EP$ from below by $-\operatorname{Var}(R) E|P|^2/(2ER)$ via centered Cauchy. Since $ER\ge1$ and $\operatorname{Var}(R)\le Eu^2$, the positive block leaves at least $(.43\cdot4/3-.5)Eu^2\,E|P|^2$.

For the negative block use $Ek^2\ge Ev^2\,E|Q|^2+2|E(vQ)|^2$. Completing the square in $E(vQ)$ gives
$$
 .43 Ek^2-2E(RQ)\cdot EQ\ge .43s^2E|Q|^2-(2+50/43)|EQ|^2,\qquad s=\sqrt{Ev^2}.
$$
By AM–GM applied to $1-|P|^2/u^2,1-|Q|^2/v^2$,
$$
 2(R^2-1-g)\ge (v/u)|P|^2+(1+2/v)|Q|^2 .
$$
Set the quotient involving Q to zero for $v=0$. When $s>0$, $E(|Q|^2/v)\ge|EQ|^2/s$ by Cauchy. The two coefficients, tested at $|EQ|^2=0$ and $E|Q|^2$, leave at least $.08E|Q|^2$ because
$$
 1+.43s^2+2/s>2+50/43+.08.
$$
Use $2/s\ge3-9s/8$ and minimize the quadratic. At $s=0$ there is no negative split. This proves (2).

## 4. A test on the whole list

Use N labels of arbitrary probabilities $p_i$. Let each label be any cloud from §3, in an arbitrary orientation specific to that label. A sufficient test requires only numbers
$$
 0\le g_i\le \min\big\{E_i g,\ (E_i g+(E_iR)^2-1)/2\big\}.
$$
One can further raise the second ceiling by $(.07E_i|P|^2+.08E_i|Q|^2)/4$. Empty labels can use any numbers. In particular **one arbitrary shape per label** allows its actual g. By (2), within labels $E_{ii}F\ge4(1+g_i)$, and across labels use only $F\ge0$. Consequently
$$
 L\ge p^\top M p,\qquad M=4\operatorname{diag}(1+g_i)+\beta gg^\top .
$$
For the original ceiling (without raising it), retain the extra $.07,.08$ split terms weighted by $p_i^2$. There are no restrictions on angular positions for this bound. More generally use arbitrary clouds and arbitrary $0\le g_i\le E_i g$, subtracting $\sum_i p_i^2(4(1+g_i)-E_{ii}F)_+$ and keeping $\sum_{i\ne j}p_i p_j E_{ij}F$, for which [52 §2](../split/README.md#2-a-nonperturbative-pair-inequality) gives a direct pencil lower bound.

Put $U=\sum(1+g_i), H=\sum1/(1+g_i), t=H/N$. By completing the square at $p=M^{-1}\mathbf1/(\mathbf1^\top M^{-1}\mathbf1)$ the reciprocal minimum over signed masses summing to one is
$$
 \mathbf1^\top M^{-1}\mathbf1=
 \frac{H(4+\beta U)-\beta N^2}{4(4+\beta(U-2N+H))}.
$$
This follows directly by inversion of a rank-one update. It is exact for the quadratic relaxation on signed weights. For the simplex use the face of the minimum, equivalently take the least of the face minima with nonnegative minimizing weights. In the two cases of interest write bars for **uniform label** averages. The signed test $p^\top Mp\ge c_*$ for all such weights is equivalent to
$$
\begin{array}{l|l|l}
 N &\bar g &\text{condition}\\ \hline
 16 & 3/2+2y &(2645+1316y)t\le1058+350y\\
 10 & 1+7y/5 &(7290+2303y)t\le3645+980y .
\end{array} \tag{3}
$$
These conditions apply even without a contact graph. For example in the first row with $y\ge0$ it suffices that $\operatorname{Var}(\sqrt g)\le(25/94)(\bar g-3/2)$. Indeed for any signed roots $z_i^2=g_i$, Cauchy gives
$$
 (\bar z)^2\le(1+\bar g)(1-t),\qquad
 (1+\bar g)t\le 1+\operatorname{Var} z.
$$
Substituting reduces the first row to the sufficient inequality $(2645+1316y)\operatorname{Var}z\le1675y+700y^2$.

## 5. Price of every completed contact configuration

Take $g_i=z_i^2$ satisfying the original ceilings of §4. If the planes with these marks satisfy (1), or even if just the **list of marks** has the form below in any orientations, the crossing holds. By §2 the possible time coordinates are
$$
 z_i=\sqrt q\sqrt{1+h^2}+h(v_i^0\cdot d),\qquad |d|=1,\quad h\ge0 ,
$$
with $q=3/2,1$ respectively. Indeed the time row of an isometry has norm squared $-1$ and its sign is fixed by the nonnegative mean time. The remaining rows differ from a boost only by a spatial orthogonal map. For the list test arbitrary signs of these z are allowed. Uniform means of the canonical vectors vanish and their covariance matrices are $I/2,2I/5$. Thus $y=h^2$ in (3), and $\operatorname{Var}z=y/2,2y/5$ respectively. After multiplying the right-minus-left slack in (3) by $1+\bar g$, lower bounds are
$$
 (705/2)y+42y^2,\qquad 1844y+(2254/5)y^2 .
$$
Both are strictly positive off zero, on the entire unbounded interval. The angular lower clipping hinge may turn on far along a boost. It can only improve the determinant floor used here.

At zero, equality forces uniform masses by strict convexity and zero splits by (2). The positive determinant term then requires $E_i g=q$ on every label. The ceiling demands $(E_i R)^2\ge 1+q=E_iR^2$ so each radius is constant. [Report 14](../../support/triples/README.md) gives exactly W or D up to a common unitary. This includes arbitrary split clouds at a fixed determinant per label. It also covers arbitrary split clouds on those projected directions with determinant varying inside the explicit ceilings. For the original physical problem apply the squared positive trace normalization, which requires trace one at equality.

One can even impose (1) almost surely on independent transversals of sixteen (or ten) labels carrying their own plane and $z=\sqrt g$. Every such transversal has the completed Gram. Fix all other labels, using Fubini. The other planes determine the common star, and the remaining vectors span its six-dimensional indefinite space by the canonical model. Thus the last vector is unique. Independence forces deterministic planes and determinants per label, reducing to (2)–(3). This step would fail for a jointly rotated hidden frame.

This proves global rigidity on a specified graph and a price theorem on a larger class of label laws. A law with many *nearly* closed contacts need not start with this exact graph. Nothing here forces every candidate into sixteen labels. [Report 51](../width/README.md) separately handles quantitative neighborhoods. [Lean](lean.log) checks scalar implications including the final missing-row alternative. The geometric and conditional-law proofs are mathematical arguments.
