# All shifts of one decoder

[Enumeration](pack.py) · [Local counts](pack.log) · [Corner masks](faces.py) · [Row elimination](test.py) · [Census](all.py) · [Lean](../formal/Pack.lean)

## 1. An exact search with no affine correction guesses

Use either axis of the restricted problem in [Report 26](../../fives26/REPORT.md). Normalize every operand to vanish at the common origin, compensating by XOR in its later uses. Fix n, and for each gate i fix masks $a_i,b_i$ supported on earlier gates. The universal circuit on $2n$ independent bits t computes
$$g_i(t)=(t_{2i}+a_i g)(t_{2i+1}+b_i g).$$
Write $F(t)=(qg,zg)$ for two fixed output masks. Use the graph $C=\{(t,F(t))\}$ as the initial set of eligible offsets. No physical reading of all t is presumed. The two vertical vectors $e_A,e_B$ have zero t part and the respective output bit set.

**Theorem.** For this template, the two-axis decoder exists if and only if the following recursion succeeds separately for A and B, starting with the same C. It allows every triangular dependence, every free linear operand and arbitrary affine output corrections. It is exact on the axes. Full simultaneous inputs have the additional requirements in [the full-bank criterion](../FULL.md).

* For k remaining sites use the appropriate e. At zero sites require $0\in C$. Otherwise choose a multiset $R=(0,r_1,\ldots,r_5)$ in C with XOR e. Only four entries need be chosen. The last is forced and repetitions are allowed.
* Recur with one fewer site on $C:R=\{x:x+R\subseteq C\}$. A successful path is a certificate. Cuts commute, so sort the multisets and the entries inside each multiset without losing a solution.

**Proof.** Each of the six labels has a free operand contribution and two corrected output contributions. Take the latter to be the true sign in its own output plus both output corrections. All contributions at zero vanish. Free columns have even total parity, and the true sign has odd parity, giving XOR e. The sum of any selection of one lifted label at each site must be in the graph. Conversely this sum condition enforces exactly the computation. Restore the named labels in any fixed order with zero first, subtract the true local sign and read each remaining column as a free function. This works since every even pattern zero at zero is a free reading, including after permuting the five other labels. XOR the two independent axes' lists of contributions to define common operand and correction forms on their union. The masks of earlier products have stayed common throughout. The recursive step is exactly the sum condition with one choice exposed. This proves both directions. [Lean](../formal/Pack.lean) proves `step`, `commute`, `origin` and `exactSearch` on an arbitrary abelian group. The identification of the six labels and the interpreter is written.

**All shift compatibility.** In any sumset so obtained, the second output on A is a linear function of t on its attained support. Indeed its free correction is linear in the original label bits and vanishes on the kernel of their map to t, since every vector of label bits is a difference of two legal tuples. Thus it descends linearly. Likewise for the first output on B. More generally for a partial sumset T and local block R, extension inside a graph requires that **every** shared horizontal difference of T and R has a singleton output difference common to both. This follows by crossing the two pairs of endpoints. Conversely these conditions make T+R single-valued. The containment test still uses the *actual* F on those sums. In particular merely checking each single-site value, or even all pairs of sites separately, drops constraints.

## 2. A sharp local loss under every shift

Write M for the size of the current C, always a subset of a graph, and N for the size after a legal cut. Then

$$
N\le M/4\quad\text{if some projected labels repeat},\qquad
N\le 3M/8\quad\text{otherwise}.
$$

The bounds are sharp even for a total graph. They concern the exact number of available offsets, independently of gate count. They apply after arbitrary earlier cuts. Every point in a successful path is retained.

If a horizontal label repeats, the entire vertex repeats. Cancel equal entries in pairs. Exactly four distinct vertices remain, since two different vertices of the graph cannot differ by e. Their four translates of $C:R$ are disjoint. Equality $a+x=b+y$ for distinct vertices would give $(c+x)+(d+y)=e$ using the other two. Both points lie in C, impossible. This is `packedFour` in Lean. The graph of a single product on two bits attains equality by repeating zero twice in the four-row truth table.

Otherwise any four nonzero horizontal labels are independent. Indeed a nonempty proper zero sum among the five, together with its complement, would give a singleton zero or a repeated pair. Work separately in each coset of their four-space, identifying the labels with $\Gamma=(0,e_1,e_2,e_3,e_4,1111)$. On the hard output the six values have odd parity. Subtracting an affine form on this space, they can be taken as the indicator of one vertex. Its derivative $\delta(h)$ at nonzero h is well-defined on the unique unordered pair of labels differing by h. Put $\delta(0)=0$.

Let X be the horizontal coordinates of the available offsets in this coset after the cut. At any $x,y\in X$ the hard output difference of the offsets is $\delta(x+y)$ by crossing. Hence for a fixed $x_0\in X$,
$$\delta(x+y)=\delta(x+x_0)+\delta(y+x_0).$$
The number of horizontal words needed in C here is at least $|X+\Gamma|$. The exact table for nonempty X follows.

| Offset count | Union size | Admissible sets |
|---:|---:|---:|
|1|6|16|
|2|10|120|
|3|13|320|
|4|15|240|
|4|16|80|
|5|16|96|
|6|16|16|

For an analytic check translate $x_0$ to zero. Regard each nonzero vector as an edge of the six labels. Two distinct edges have additive derivative precisely when they meet. Disjoint edges leave the complementary pair which flips the derivative by total odd parity. A pairwise intersecting edge family is a star or a triangle, by looking at two incident edges. With $j=|X|$ a star gives j labels in a translate of $\Gamma$, hence union size $1+15-\binom{6-j}2$. A triangle gives a plane whose four cosets are all hit by $\Gamma$ since three labels are in one and none of the three others collide. Counting the stars or triangles through zero and multiplying by $16/j$ gives the table. [Replay](packing.json) tests all 65,535 nonempty subsets independently. Adding over cosets proves $8N\le3M$. The graph of $(\delta,0)$ on four bits attains the bound using the six vertices above $\Gamma$ as offsets and as R, since each difference of two labels has the prescribed colour. Such a total truth function has a finite shared-product implementation by Boolean polynomial expansion. This sharpness assertion has no seven-gate budget.

Consequently with k sites left at least $4(8/3)^{k-1}$ vertices are necessary. The last block needs four and each earlier cut costs at least the factor $8/3$. If every block has a repetition, the stronger bound is $4^k$. A successful path with r repeated blocks and s distinct blocks satisfies $4^r(8/3)^s\le M$. These are pruning rules, not an optimal formula for many cuts.

**Checks and complexity.** [pack.py](pack.py) uses the exact recursion at two gates with every distinct nonzero output pair and at three gates with masks 5,6 on the free-operand template. Two sites per side first pass at three in this control. At eight gates both actual diagonal paths from [Report 26](../../fives26/native/five.py) pass with 1,024 attained words per axis, with the local free pair readings from [the six-label decoder](../../fives26/probes/README.md). The intermediate offset counts are 16,384, 4,096, 1,024, 64, 4 on A and 16,384, 4,096, 256, 16, 1 on B. Every one of $6^5$ tuples on each axis is covered by the set sum, without sampling. The extra final offsets on A are legal translations and are not counted as observations.

An explicit exhaustive algorithm takes at most $M^4$ child trials per node, M initially $4^n$. Sorting or scanning bitmaps costs polynomial time in M and n per trial. Depth-first space is polynomial in M,n,k. There are at most $2^{n(n-1)+2n}$ ordered templates with output masks. This is an exponential search in the gate parameters. It has not been run to exhaustion at seven.

## 3. Excluding a mask pair at every possible orientation

Here n is seven. Use z for the mask required to be free on the axis under test and q for the hard mask. Exchange them on the other axis. Every gate has four disjoint indicators $uv,u(v+1),(u+1)v,(u+1)(v+1)$ with paid masks
$$e_i,\quad e_i+a_i,\quad e_i+b_i,\quad e_i+a_i+b_i.$$
Their differences from these masks on the paid columns are free. Index all $4^7$ orientations by w, with digit i naming the occupied corner from 0 to 3. This is a bijection with the formal t words since the actual two operands are fixed by that digit and earlier product values determine their free parts. Origin has index 16,383. Formal orientations need not be attainable on the axes.

**Signed condition.** Modulo z, maintain a bound d on how many powers of two a signed score can lose relative to $2^{10}$ on the [five-site integer multiset](../../fives26/zero/README.md), with arbitrary free shifts. Start with d(0)=0, others at the loose bound 99. The hard mask requires $d(q)\ge5$. Two valid relaxations, repeated to stability, are

1. $d(v+e_i)\le1+\max_{h\in\langle a_i,b_i\rangle} d(v+h)$ by the four-term expansion of the product sign.
2. For two distinct corners of one gate with masks c,d, bound any member of $v+\{0,c,d,c+d\}$ by the largest bound on the other three if all four classes are distinct. This is the signed disjointness identity of [Report 26](../../fives26/corners/README.md), multiplied by an arbitrary sign. Shifts by the individual free corrections are covered by the bound.

This is divisibility, with no probability law. A passing score bound need not be achieved.

**Condition at each row.** Begin with the subspace of paid masks known affine on the axis, generated by z. Explore all steps below up to four imposed equations. Each equation uses a free form on the current slice, set to its value at the chosen orientation. Whenever the orientation is actual, its preimage stays inhabited.

* If the occupied indicator is affine, fix it to one. All corners are now constant, so adjoin all their masks.
* If two unoccupied indicators have affine difference, make that difference zero. Both must vanish by disjointness. Adjoin their masks.

Thus every row where q enters the subspace is impossible by the [inhabited-slice theorem](../../fives26/saturated/README.md). Dropping steps with no enlarged subspace only weakens the screen. [faces.py](faces.py) batches orientations by bitmap. This first pass treats the masks abstractly.

**Iterate on actual column values.** On the remaining possible orientations use the span of the unit, formal t columns and $zg(t)$. All are free on actual rows. At each depth through four discard any slice where $qg(t)$ lies in that span restricted to the slice. To split, use every corner and every two-corner union lying in that restricted span, taking both nonempty sides. In the code only the three unions containing corner zero are needed since their complements give the same split. Any such equality remains true on the subset actually occupied. Every attained row in a discarded slice would put the sign on a free slice of codimension at most four. Remove the union of discarded slices and start again until stable or empty. Monotone deletion on a finite set terminates. The rule is independent of how the readings are assigned. In particular computing a new affine dependence *after* deleting impossible rows is sound. The census can stop at the first failure.

Retain the origin. Require rank at least twelve including the unit in t since rank ten for the probes would fill a ten-flat, excluded by [the support bound](../../fives26/zero/CAP.md). Require rank at least six for the paid columns modulo the formal free span, since restriction to actual rows and quotienting by the entire free bank cannot increase it. See [saturation](../../fives26/saturated/README.md). The two axes can use different t maps. No branch of this test forces their actual orientations to coincide except at the normalized origin.

## 4. Exact negative controls

All integers below are masks with the first gate in the low bit. The [case list](sieve.json) includes every surviving bitmap, per-round ranks, depth counts, and the selected pair in both orders for each template.

* Template I is `00,10,00,(2,5),(12,0),(15,16),(27,47)` where 00 and 10 stand for (0,0) and (1,0). With 86,106 both signed bounds are six. The origin survives both first passes. Of 16,384 orientations, 4,160 and 3,968 remain. Neither side retains corner 2 at gate six. Its mask 48 would be free in addition to z, impossible.
* Template II is `00,10,(3,0),(1,2),(4,10),(2,5),(5,18)`. With 59,103 the signed bounds are both five. Both origins and rank tests survive the first passes at 8,224 and 8,560 words. Recalculation on the remainders leaves 3,584 and 3,328. The latter still passes origin and ranks. A second recalculation empties both. This proves a strict gain over the earlier tests taken together.
* Template III has five 00 pairs then (5,24),(27,38). With 51,71 the entire orientation sets survive iteration, yet both signed bounds are three. Signed and row conditions are complementary.

For each template all $\binom{127}{2}=8001$ unordered distinct nonzero mask pairs were checked, using both axis assignments. A swapped assignment is equivalent by symmetry. The count is of syntactic pairs, without identifying all isomorphisms.

| Template | Start | Signed | Both origins after corner pass | Both rank tests | Survive iteration |
|---|---:|---:|---:|---:|---:|
| I | 8,001 | 5,376 | 192 | 82 | 0 |
| II | 8,001 | 2,880 | 185 | 134 | 0 |
| III | 8,001 | 68 | 2 | 0 | 0 |

[Exact totals](pairs.json) · [Row logs](sieve.log). This excludes every choice of free operands and output corrections in these templates. They were selected to exhibit different failure mechanisms. These are **not** random frequencies or exhaustive evidence about the other templates. Run `bash replay.sh` in this directory.
