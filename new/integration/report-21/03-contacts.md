# 21.3 · Paying for a common four-mark chart

## The signed comparison

Take independent grades $p,q,r,s$ with alternating comparisons $B(p,q)=B(r,s)=1$. Assume signed involutive parents $x,y,z,w$ and central scalars over $\mathbb Q(\sqrt2)$. Two parents commute up to the sign given by their comparison. Put $U=(a x+b y)/\sqrt2$ and $V=(c z+d w)/\sqrt2$ for nonzero signs. $U^2=V^2=1$. The four distinct mixed grades in $UV$ have nonzero coefficients. Reversal multiplies each by its cross sign. Thus the two orders are proportional exactly when the cross matrix is constant. It is the all-one case that gives minus and $(UV)^2=-1$. The silent matrix gives plus. For all 14 mixed matrices the full conjugations differ since a nondegenerate charge algebra has scalar centre. Indeed a noncentral grade anticommutes with some monomial, so has zero coefficient in any central element. All matrices occur by adjoining conjugate partners to the four-grade matrix $A$, using the invertible alternating block form $[A,I;I,0]$. [Exact fixture](data/cross.json) tests all 16 coefficient choices for each cross pattern, both orders, inverse and all eight generator actions. The table stores the final positive-coefficient case before dividing products by 2.

This agrees with both pinned contact proofs. The graph surcharge in §21.1 applies to a family of pairwise scalar-commuting roles, including the disjoint all-anticommuting chart. Disjointness alone supplies no edge bit. Adjacent braid witnesses have a different calibration problem because the two words need not contain each role equally often. Even the statement $UV=-VU$ is an equation of representatives. The opposite products have the same full signed action. If no occurrence and no matched reference are furnished, there is nothing additional to read.

## A single refinement changes the embedding test

Use the two actual binary matrices specified by their columns

|rank|columns|volume $w$ with $B(w,t)=51\cdot t$|
|---|---|---:|
|6|36,20,11,4,2,1|51|
|8|22,41,73,134,97,146,148,104|204|

Here dot means binary dot product of masks. E is the bit basis. U replaces its first four columns by $14,13,11,7$. To avoid changing conventions between possible worlds, test the following **additional mathematical specification**. Take the E generators as involutions and only real sign choices on their monomials. Then
$$ Q(t)=\sum_{i>j}t_i t_j B(e_i,e_j),\quad
 g_t^2=(-1)^{Q(t)},\quad Q(u+v)=Q(u)+Q(v)+B(u,v).$$
This follows by commuting two copies into sorted order. It is the unique refinement vanishing on E, and vanishes on U in both ranks by substitution. No physical signed register follows. Changing refinement, adjoining independent complex phases or demanding only unsigned comparisons changes this test.

A normalized turn built from two hitting involutions has grade difference $a=p+q$ with $Q(a)=1$. Hence **no E or U resident itself can be such a difference** under this common convention. In particular neither selected actor 32 nor 64 can be identified this way. The consecutive witnessed edges $(7,39),(39,103)$ also share a grade and have cross code 9, so the independent four-term argument would already be inapplicable. Even keeping all four square vertices gives rank three. Ignoring the common refinement, there are 2,048 independent ordered all-one splits of the two actor differences, for instance $(2,34,5,69)$, and as many silent ones, e.g. $(2,34,4,68)$. Existence with new parent conventions therefore cannot be used as a proof about the installed ones.

## Anchored volume theorem

Correspondences 10 imposes the additional requirement $p+q+r+s=w$ so the four-slide question is the volume comparison. Without square restrictions an ordered edge with $B(p,q)=B(w,p)=B(w,q)=1$ and $w\ne p+q$ has $2^{n-3}$ completions by three independent linear equations on $r$. The other vertex is $s=w+p+q+r$. On the selected rank-eight square only $(39,103)$ passes this test, with 32 completions. But $Q(39)=1$. There are **zero** completions of any square edge by four involutive monomials under the common refinement. This sharpens a different question from the unrestricted grade count.

**Theorem.** In even dimension $n\ge4$, for a nondegenerate binary alternating polar form and refinement $Q$, four mutually hitting singular grades ($Q=0$) with volume $w$ require $Q(w)=0$. Given a singular ordered pair passing the preceding edge tests and $Q(w)=0$, the exact number of ordered singular completions is
$$
2^{n-4}-\frac14\sum_{t}(-1)^{Q(t)} .
$$
In particular it can be zero. Four such grades are automatically independent by their invertible Gram matrix.

**Proof.** The six pair contributions to the square of the sum cancel. Split off the hyperbolic plane spanned by $p,q$. Its signed sum is 2. Write $w=p+q+w_0$ with $w_0$ perpendicular to that plane, $Q(w_0)=1$. The candidates are $r=p+q+u$ with $u$ in the perpendicular complement, $B(w_0,u)=1$ and $Q(u)=1$. Then $s=w_0+u$ is singular and has all the required comparisons. On the half-space $B(w_0,u)=1$ the signed sum equals the entire complementary Gauss sum, because translation by $w_0$ cancels the other half in pairs. The half-space size is $2^{n-3}$ and the complementary signed sum is half the full sum. Subtract and divide by two. This proof uses no statistical measure.

## Exact supplement bill

For these fixtures the full signed sums are 8 and 16, so the counts per eligible edge are 2 and 12. The independent enumeration in [volume.py](volume.py) checks **every** eligible pair. There are 8 and 896 unordered singular charts respectively. Without imposing volume there are no complete resident four-cliques in rank six or eight E. Rank eight U has four, equivalently 96 ordered all-one charts. For example $(14,13,64,128)$ gives differences 3 and 192. None of the four sums to 204. Of the 12 unordered difference pairs, only $(27,39)$ and $(29,71)$ have both entries somewhere in the 512-start support. Membership somewhere confers no simultaneous access.

Price one extra *distinct grade made available as an authorized parent* per new entry. No cost-free synthesis or conversion from a measured bit. A chart can reuse all of its resident entries. For a known roster each rank needs exactly two supplements. For one bank of supplements good under **either** roster, the minima are three and two. These remain exact even restricting the extra values to archived profile support.

|rank|charts meeting E in 0,1,2 entries|same counts for U|minimum under unknown roster|attaining common chart, held first|
|---|---|---|---:|---|
|6|2,4,2|2,4,2|3|16, 2,14,47|
|8|696,176,24|696,176,24|2|16,32, 111,147|

For a direct lower bound the induced eligible edges on each roster are $(1,32),(2,16)$ and $(14,16),(13,32)$ at six. At eight they are $(1,2),(1,16),(2,32),(16,32)$ and $(14,13),(14,32),(13,16),(16,32)$. These graphs have no triangle. Any two new entries would have to sum to $w+p+q$ for some eligible roster edge. The two lists of edge sums at six are disjoint. So even choosing a different chart *after* learning the roster cannot rescue two common supplements there. At six, examples for a known E and U are $(1,32,13,31)$ and $(14,16,2,47)$. At eight the common pair works in both. These prices concern the existence of a chart. A separate joint experiment can charge its two pair roles by §21.1 only if the corresponding transformations themselves have been supplied.

**No hidden phase choice.** Index the cyclic archive by $i=0,\ldots,511$. For each fixed minimum supplemental set $A$ for a common chart, compute
$$f_A(i)=\max_{a\in A}\min_{j:X_j=a}((j-i)\bmod512).$$
The table is an exact distance in archived indices, with the start included. It describes how many steps would be required if all these taps were available in order and every matched value could be retained. It does not issue steps, pay capture or certify a physical encounter.

|rank|extra values|best offset|worst offset|
|---|---|---:|---:|
|6|1,13,31|24|471|
|6|2,14,47|12|174|
|6|9,47,53|72|511|
|6|10,31,54|114|511|
|8|103,155|13|511|
|8|111,147|5|511|

These exhaust the minimum common charts with supplemental support. Interchanging minimum and maximum changes 174 to 152 and 511 to 489. Achieving the latter numbers needs selection using the start or a detector watching and retaining enough candidates. No such selection is included in the fixed-chart bill. If a blind issuer can stop, no finite offset is guaranteed.

## Checks on the actual controls

* **Origin.** From the stipulated hits $7\to39$ and $3\to35$ by resident 32, at $(x,y)$ require $B(v,x)=B(v,y)=B(35,v+x+y)=1$. The only candidates in each roster are successively $64,32,64,32$. Updating by $T_v(t)=t+B(v,t)v$ recovers the same oriented pair and hence the square $7,39,103,71,7$. These are conditional proposals. The rule does not offer a free choice of their order, an additional clock or the four-mark coherent circuit.
* **Pooled comparison and PairFold.** For each actual roster pool $d_v=T_v(7)+7$ and $c_v=T_{d_v}(39)+39$. The two sums give $(59,58),(59,48)$ at six and $(118,100),(118,109)$ at eight. Their comparisons give 1 on E and 0 on U. Use that bit in both of the six-bin writer trades. Enumerating all six starts and the four possible unit moves per step, with clamped walls and sorted coordinates, gives 3 versus 4 below cut 3 at age two out of 96. At age three it gives 21 versus 18 out of 384. Both YES and NO occur in each world. These are path counts. Only uniform independent choices would interpret their fractions as the probabilities of the cited model. Even the counts do not identify which resident issued a response.
* **F09 and the archive.** The active masks have offsets $(0,4,2,8,6,10,1,3)$, truncated at six. All eight active names reproduce the same 512 phases and 256 negative four-slide answers. For the declared archive weights let $T$ multiply by that sign and $P$ average on the chosen tap cells. With $L_{\rm leak}=(I-P)TP$, $D=L_{\rm leak}^* L_{\rm leak}=P-(PTP)^2$. On a cell with signed mean $m$ the eigenvalue is $1-m^2$. [Exact data](data/packet.json) give its cell-mass weighted average, e.g. $8151/8192$ for the first two chronological taps at eight. The storage price there uses the maximum fibre 50. In the separate conditional two-rail game take $P$ onto the balanced joint path-marker input after factoring out the through sign, and $T$ exchanging the two paths. Then $PTP=(\operatorname{Re}\langle r,s\rangle)P$ and $D=(1-c^2)P$ on the extremizer. For two histories the squared optimal order bias equals this defect. The original plus-line compression of the diagonal minus operation gives $PTP=0,D=P$ for a different pair of operators. Neither calculation turns an archived sign into an enacted phase.
