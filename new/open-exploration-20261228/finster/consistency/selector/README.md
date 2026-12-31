# 69 · The first false triangle and the cost of requiring a common frame

[December 21 experiment](../../../beal/Experiment.md) · [Exact selectors](../../../beal/Proof.md) · [Native frames](../../frames/README.md) · [Prices and clocks](../../structure/transport/README.md) · [Prior arbitrary radial theorem](../../joint/mark/README.md) · [Different triple obstruction](../../bridge/obstruction/README.md)

## The experiment and the theorem

Work on the 30 signed nonidentity Pauli axes in a fixed two-pair bank, at squared radius two. Identify their 15 unsigned profiles with edges of $K_6$ by assigning vertex labels $(0,1,2,7,11,15)$ and adding the endpoint labels in binary. Two distinct edges compare one precisely when incident. Write $W_i$ for the uniform ten signed atoms of star i, i.e. the five edges at i with fair signs. Use **authenticated labels** in one common bank, and allow repeated samples.

Start at frame 0. Use the original independent request count N and iid uniform F18 actors including zero. A nonzero actor exchanges the endpoints of its edge on the six frames. Each off-diagonal transition has probability $1/16$. Thus the terminal frame law is
$$
 d=\lambda e_0+(1-\lambda){\bf1}/6,\quad
 \lambda=E(5/8)^N,\qquad b=1-d_0=5(1-\lambda)/6.
$$
By the [two-pair moment calculation](../../frames/README.md), exact attainment of $(3,3,1)/7$ for the original J record fixes $E(3/8)^N=3/28$, $E(-1/8)^N=1/28$. It leaves precisely $50/203\le\lambda\le4/13$ under the original cap four or $1/7<\lambda\le4/13$ with finite N almost surely. Retain one frame and draw independently in it. This supplies
$$P_j=\sum_i d_i W_i^{\otimes j}.$$
Only the count and actor law are original to Beal. The retained frame, signs, readout and physical price are declared instruments.

**Theorem.** The labelled pair table $P_2$ forces $P_j$ at every order among infinitely exchangeable laws. It forces the exact conditional extremizers $W_i$ and their weights under conditional iid sampling. No finite extension depth $k\ge3$ forces even $P_3$. More sharply, for fixed $j\ge3$ the largest total variation discrepancy of the j-slot law from $P_j$, among exchangeable k-slot extensions of $P_2$, is $\Theta_j(1/k)$.

Here are the exact leading constants for two geometric errors. Put
$$
 h(t)=3/10-t+3t^2/2,\quad f(t)=3t(1-t)^2/2,\quad
 q=\frac{.6}{1+\sqrt{1.2/b-.8}},\quad C=\frac{.8}{h(q)} .
$$
Let X be the probability the k axes have **no common frame** and Y the probability the first three form a triangle. Then
$$
 X\le C/k,\qquad Y\le C f(q) k/((k-1)(k-2)).
$$
Both bounds are strict at every finite k for the exact selectors. One sequence of extensions attains both asymptotic constants simultaneously. A matched occupation clock changes this conclusion to exact finite attainment in §5. All these false extensions have the same entire pair law, hence the identical pair action and size as W.

## 1. What the ordinary variational problem forces

On one signed probability p, let $w_e=p_{e+}+p_{e-}$, $z=\sum w_e^2$, $r=\sum(p_{e+}-p_{e-})^2$, and D be the ordered probability of disjoint edges under iid draws. The [price table](../../structure/transport/README.md) gives, with $\beta=7/50$,
$$
 \delta=L-.94=4(z+D-1/5)+4r+(1-2\beta)D=8A+.72D,\qquad
 A=\sum p_{e\sigma}^2-1/10+D/2.
$$
Indeed the base cost is $\beta$, with increments 8 for identical signed atoms and $5-2\beta$ for disjoint edges. To see $z+D\ge1/5$, maximize distinct incident probability. Move all mass of any two disjoint positive edges onto whichever has larger incident mass. This cannot decrease the objective and removes one edge. A pairwise incident family is a star subset or a triangle, since a third edge away from the common vertex must join the two other ends and no fourth can meet all three. Cauchy now suffices. Thus $\delta\ge0$ and equality requires D zero, exactly five equal incident axes and fair signs, hence $p=W_i$. For conditional iid equality the same holds almost surely. The total mass of ordered distinct pairs meeting at i is $4d_i/5$, recovering the weights. Iid draws directly from $P_1$ instead have the positive mismatch price of [09 §1](../../structure/transport/README.md).

**Quantitative stability.** For some i, $m=p(\text{outside star }i)\le42\delta$ and $\operatorname{TV}(p,W_i)\le8\sqrt\delta$. Take i minimizing m. The probability of four distinct axes is $1-6z+3z^2+8s_3-6s_4$, $s_j=\sum w_e^j$. For $z\le.3$ it is at least $(1-z)(1-2z)(1-3z)$. Indeed the random value $U=w_e$ under w has mean z and $s_4-z^3=E[(U+2z)(U-z)^2]\le(\sqrt z+2z)(s_3-z^2)$, with multiplier at most $4/3$. A global lower bound is $.192-2.32(z-.2)$ by the tangent identity in [Lean](Selector.lean), using nonnegativity above $.3$. Subtract $6D$ to require a four-edge star, giving probability at least $.192-4.64 A-3.68D$. A fifth independent edge outside this star is disjoint from at least two of the four. Thus $.192m\le4.64A+5.68D$. This gives the claims using $\operatorname{TV}^2\le(30/4)\|p-W_i\|_2^2\le(30/4)(A+m/5)$. The square-root order is necessary by shifting opposite signed masses on one axis.

## 2. A sharp pair-to-triple bound

For an exchangeable k-sample let p now denote its empirical signed frequencies. Disjoint edges are absent almost surely. Only a triangle can fail to have a common center. Let u be the frequency of spokes at 0. Define
$$
 D_0=z-.2,\quad H=\frac43\sum_{e\not\ni0}w_e^2-\frac13(1-u)^2,\qquad R=(u-.2)(1-u).
$$
These first and second moments are prescribed:
$$
 E(1-u)=.8b,\quad E D_0=.8/k,\quad EH=.8b/k,\quad ER=-.16b/k .
$$
For instance the off-diagonal law is $P_2$ and diagonal positions have probability $1/k$ in the empirical square. A low star (center different from 0) has four leaf edges and one spoke. Under its uniform law H and R vanish. The diagonal contribution to H is one on a leaf draw and zero otherwise. For a law symmetrized over the five nonzero vertices these four constraints suffice for the unsigned pair table. They determine the probability of a leaf, two leaves, equal leaves and all equal edges. Together with normalization this fixes the five possible unordered pair types.

On stars $D_0,H\ge0$ by Cauchy. On triangles through 0 with leaf-edge frequency t, $H=t^2$, $D_0\ge h(t)$, and six times the product of the three frequencies is at most $f(t)$. For triangles avoiding 0 the same inequalities hold with $H\ge t^2$, $t=1/3$. In each case balanced remaining frequencies give the bounds. Now $q^2=b h(q)$ and $q<1/3$. Two supporting identities suffice:
$$
 2q h(t)+(1-3q)t^2 -[2q h(q)+(1-3q)q^2]=(t-q)^2,
$$
$$
 30q^2(1-q^2)h(t)+3(1-q)(1-3q)(5q^2+3)t^2-4q(3-5q)f(t)
 =3(q-t)^2[3-3q^2-2q(3-5q)t].
$$
The bracket is positive. Average with $D_0,H$ in place of $h(t),t^2$. Since the budget ratio is $b=q^2/h(q)$ the two claimed upper bounds follow, including the without-replacement multiplier $k^2/((k-1)(k-2))$ for Y. Equality in either needs uniform stars and triangles through 0 with t equal to q. These all have $R\ge0$, contradicting the last moment.


## 3. Matching integer construction with a uniform remainder

Let $k\ge800$. Draw an edge multiset, uniformly permute the five nonzero vertices and slot order and use independent fair signs. Balancing n occurrences over r edges means counts differing by at most one. Their sum of squares exceeds $n^2/r$ by at most $r/4$. The selector range gives $15/26\le b\le5/7$ and $.28<q<.32$ (in fact $q<.31$). Set $t=(\lceil kq\rceil+24)/k<.35$.

Give weight X to a triangle through 0 with $kt$ occurrences on its leaf edge, balancing the remaining two counts. Put the rest on stars. Two low stars have spoke frequencies $u_-=(\lfloor k/5\rfloor-5)/k,\ u_+=\lceil k/5\rceil/k$, their other counts balanced. The final star is centered at 0. For $0\le X\le X_0=.8b/(kt^2)$ let $m_\pm$ be the respective low star masses times $1-u_\pm$. Determine them by
$$
 \sum m_\pm=.8b-Xt,\qquad \sum (u_\pm-.2)m_\pm=-.16b/k-Xt(.8-t).
$$
These weights are nonnegative. The ratio of right sides lies in $[-2.1/k,0]$, since its magnitude times k is at most $(.2+(.8-t)/t)/(1-1/(kt))$. The central weight exceeds $1/4$ by $X\le X_0$ and total low mass at most $.8b/(.8-1/k)$.

For each low star $H\le4/(3k^2)$ by balancing, and for the central star H vanishes. Thus EH, affine in X, crosses its target between zero and $X_0$. At this choice
$$
 X_0-\frac4{3k^2t^2}\le X\le X_0,\qquad X\ge C/k-1320/k^2,
$$
using $t-q\le25/k$, $q>.28$ and the derivative of $1/t^2$. Initially balance the central counts too. The triangle has $D_0\le h(t)+1/(2k^2)$, each low star has $D_0\le1.25(u-.2)^2+1/k^2\le46/k^2$ and the center has $D_0\le1.25/k^2$. But
$$
 E D_0\le \frac{.8 b}k\,\frac{h(t)}{t^2}+\frac{46}{k^2}<\frac{.8}k.
$$
Indeed $(h(t)/t^2)'=(t-.6)/t^3<-5$ on the indicated interval and $.8 b\cdot5\cdot24>46$. Moving the central counts entirely onto a single edge raises this mean above the target. Interpolate these two central patterns to attain all four constraints. This is an actual finite exchangeable law. It has $kX\to C$ and $kY\to Cf(q)$ by balancing. For any smaller depth take the first k slots of such a larger experiment to obtain $Y>0$.

## 4. The whole hierarchy, including signed readings

Here is an explicit bound for any extension with the exact signed pair table. On star outcomes choose a compatible center i and write $p=W_i+\Delta$. Put $b_i=P(\text{chosen }i)$, $A_{iu}=E[1_i\Delta_u]$ with u now a signed atom, and $B_{iu}=A_{iu}+(b_i-(1-1/k)d_i)/20$ on that star. The pair table gives $E(\|p\|^2-.1)=.9/k$. This integrand is nonnegative even on triangles, since they use at most six signed atoms. Hence $\sum_i E[1_i\|\Delta\|_1^2]\le9/k$.

For two signed atoms u,v on different axes of star i no other center is possible. The empirical matrix entry satisfies
$$
 (B_{iu}+B_{iv})/10=-E[1_i\Delta_u\Delta_v]-E[1_{\rm triangle} p_up_v].
$$
Summing absolute values over ordered entries gives $\sum|B_u+B_v|\le10(9/k+X)$. Using three uniformly sampled signed atoms on distinct axes in each star, $2|B_u|\le|B_u+B_v|+|B_u+B_w|+|B_v+B_w|$. There are eight possible v per u, so $\sum|B|\le(15/8)(9/k+X)$. Both $\sum|A|$ and $\sum_i|b_i-(1-1/k)d_i|$ are at most $2\sum|B|$ by summing each row first.

Sampling j positions from p with replacement costs at most $\binom j2/k$ in total variation compared with the given j slots. Expand $p^{\otimes j}$ on stars around $W_i$. The linear term uses $A_i$, and the remaining one-norm is at most $\binom j2\|\Delta\|_1^2$ by integrating the second derivative along the segment of probabilities. Counting the triangle part at full mass now gives
$$
 \operatorname{TV}(\text{j slots},P_j)
 \le \frac{\frac{15}8(9+C)(1+j)+(1+C)/2+\frac{11}4j(j-1)}{k}.
$$
For every fixed $j\ge3$ the event in §3 gives the matching order. Taking $k\to\infty$ proves uniqueness of every finite marginal even if the sequence of extensions uses unrelated larger experiments.


## 5. Which clock and which geometry?

Use the [occupation theorem of entropy 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/clocks/README.md#11-the-general-clock-theorem) on the actual [reciprocal frame experiment](../../structure/transport/README.md). Start iid blocks with frame law d, retain this name until an independent fresh d-draw matches and credit every attempt including the successful one. The conditional exposure $1/d_i$ cancels the entry mass $d_i$. In the stationary occupation reading pick **one held name** and make independent atom reads in it. This gives precisely the same pair problem with effective $\lambda=0$. More generally for persistent names this uniformization holds exactly when entry masses times mean credits are constant. Success-only credit gives the original d. Different temporal attempts need the transition law. No zero bias is achieved by changing the a.s. finite Beal count alone.

At uniform occupation $b=5/6,\ q=1/3,\ C=6$. Both upper bounds of §2 are now attained **exactly** for $k=6$ and all positive multiples of 15. Give mass $6/k$ to equally balanced triples of triangle edges and the rest to equally balanced stars. Uniformly relabel all six vertices. The equal-edge probability is $1/5$ by the $D_0$ equation and the remaining pairs are incident, so symmetry and independent signs give the entire labelled table. These k are necessary since equality requires uniform three-edge triangles and, when $k>6$, uniform five-edge stars. Thus the entry and occupation experiments have different exact finite extendibility behavior despite identical W price.

[Geometry identifiability](https://github.com/WILLxORxBILLY/obelisk-everything/blob/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability/Path.md) distinguishes authenticated sites from agreeing contact tables. The distinction can be tested here on the original binary bank. Every proper subset of a pairwise incident triple extends to some star. The three scalar comparisons themselves all return one on both shapes. The **sum** of the three profiles vanishes exactly on a triangle, since a triangle uses each endpoint twice while the three spokes have four odd endpoints and the only nontrivial relation among the five nonzero labels uses all five. Four basis probes suffice to determine vanishing. In fact, under the pairwise comparing promise every nonzero sum occurs among the stars (the complementary two omitted endpoints give that profile). On the zero transcript fewer than four adaptive scalar probes of this sum leave a nontrivial kernel. Thus four are necessary in that restricted query model. This does not price access to the three inputs. When labels are authenticated the sum is already computable. F18 transport preserves it being zero.

The pair price does not choose the geometry. In the fixed bank and spectrum, **a common iid law plus the price** forces W. With a shared latent law the same statement holds componentwise. With only finite exchangeability even the complete labelled pair table fails to force a common star. None of this identifies the eight-place geometry, the selection entropy, an elapsed occupation, or an event law from the functional.

## Checks

[Construction](check.py) · [Integer patterns](construction.csv) · [Independent reader](replay.py) · [Triple instrument](Triple.obl) · [Scalar lemmas](Selector.lean) · [Native](check.log) · [Replay](replay.log) · [Lean](lean.log)

With B and Mathlib configured as in the [native replay notes](../../../REPLAY.md), run from this directory:

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Selector.lean
~~~

Use the optional flag --write on the first program to regenerate the ledger and native file. The second reader reconstructs all ordered edge pairs by direct sampling without replacement and relabeling. It verifies examples, while the proof above treats every k. Native controls reverse each assertion separately. Lean covers the algebraic steps. The combinatorial and limiting arguments are written proofs.
