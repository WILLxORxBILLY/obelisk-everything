# Fault separation and unlabelled inversion in one receiver

## Experiment

Use [Contract](Contract.md). The installed nine remain occupied. Buy k additional ordered positive product children before service. Both parents remain, chains and repeated pairs allowed. No other recoding of residents. The selected birth list is fixed and public. Every root orientation is possible. Stop after any committed prefix, with arbitrary discrepancy on X and at most one other sign fault anywhere else, including any child. All these choices are possible even immediately before recovery. The rank record and subsequent recovery are trusted. A temporal record of b bits is made using authenticated stable pre-service signs. In the **protected** menu this record is trusted. In the **vulnerable** menu the one other fault may instead flip one of these b bits. The latter menu separates the protected path field, which has only the route information, from the at-risk field. Any registers updated before a final fault count as retained information. No extra logs, timestamps or receipts readable for free.

We require the exact prefix by unlabelled inversion, the stop discrepancy and other fault, and clean recovery of all signs. Only at a complete gate do we report a same-grade relative phase. If the task merely reports net phase, fewer resources suffice (three-child result, source `fault`). The following minima are for this explicit service.

## 1 · Pull back the fault, not just the grade

Execute the recovered labels backwards with current actor inverses, skipping the payload write at the refusal. Suppose the stop target differs by $d$ from the faithful prefix and the other error is at j. The pulled-back target differs from its entry by
$$e=d+[j\text{ is a resident}]\ r_j,$$
where $r_j$ is the parity of uses of j in the prefix. Indeed multiplication by an inverse whose sign is wrong adds exactly that central minus, with no effect on hit permission. Every other sign discrepancy remains in place. This is an invertible relabelling of the promised error set. Earlier persistent actor corruption is allowed insofar as its effect on X is included in d. Time of onset and intervening signed states are not inferred.

The full 44 have $r=0$ at termination. Before reversal their sign is $\theta=P+d$, with formal inversion parity P. Correct the pulled-back X by **e**, never by the formal sign, and correct the one other error if present. At full return the inverse already removed P. With a literal instantaneous terminal test instead of reversal first, the required direct X correction is $\theta$. Confusing these operations can introduce an error on a faithful negative word.

## 2 · Exact retained bits for any panel

Over $\mathbb F_2$, let C have row H and one row per new birth marking both parents and child. Its rows are independent by the newest child, and by rank span all grade relations. Hence $\ker C$ is exactly the eight-dimensional space of orientation changes induced by grade characters. All of it is attainable from the eight independent roots. The faithful signs form a translate, calibrated by multiplying the zero-root-sign bank. A closed product on a row gives the parity of errors on that row after removing its known sign.

Write $c_i$ for columns, $t=c_X$, and add a no-error symbol with zero column. Group every non-X resident and this symbol by $c_i\bmod\langle t\rangle$. Let m be the largest group size, $m_0$ the zero group size and $\delta=[t=0]$.

**Theorem.** The minimum number of protected binary record positions is
$$b_*=\delta+\lceil\log_2 m\rceil.$$
For a vulnerable record take the smallest nonnegative integer b satisfying
$$2^{b-\delta}\ge\max(m,m_0+b).$$

**Necessity, even with every final sign available.** Fix the prefix and one post-pullback signed bank with a given attainable discrepancy syndrome. Each member of its group can account for this very bank after changing the original orientation, since equal syndrome differences are characters. For each member exactly $2^\delta$ choices of e work. These worlds require distinct answers. In group zero the no-other-fault world at each such e may also have any of the b record errors. Their possible received strings must all be distinct, proving the second inequality. A fault after the final pre-stop update makes intermediate sampling powerless against this count.

**Construction.** Give each role a temporal color $u_i$ of b bits. Use $u_X=0$ when $t\ne0$, otherwise the all-ones word. Within each group assign distinct colors modulo $u_X$, with zero for the empty symbol. When vulnerable reserve all b unit colors in group zero. These classes are distinct and nonzero even in the quotient when $t=0$, since then the vulnerable bound implies $b\ge3$. A preliminary XOR of the colors weighted by entry sign bits is retained. XOR it with the corresponding pulled-back value. Together with the closed comparisons the observed column is
$$(c_j,u_j)+e(t,u_X),$$
using $(0,\mathrm{unit}_i)$ for a flip of record bit i. Equality first fixes the group, then the member by the color quotient, then e. This supplies a constructive inverse and matches the lower bound. Temporal parities compare the same orientations at both cuts, not necessarily a single slot. Uncompensated drift invalidates the argument.

## 3 · Coupling to the actual rollback index

Use a trie of admitted prefixes, merging states q of equal target grade and identical sets of (remaining label string, terminal formal sign). Each destination and incoming label determine the predecessor in these fixtures, checked by [joint.py](joint.py). Let $N(q)$ count prefixes there. Partition its rank interval into incoming blocks, one per incoming edge of length $N(\mathrm{source})$, ordered by label. Forward adds the block offset to the previous local index. Inverse locates its block, returns its label and subtracts. Assign disjoint consecutive q intervals within each visible grade. This uses no reverse input or free depth. A stationary E has its own rank transition. For a general acyclic graph with several predecessors on one label, enumerate edges separately, provided the actual forward edge is known. This is the enumerative construction of [81b50c1b](https://github.com/WILLxORxBILLY/obelisk-everything/blob/81b50c1b619ee3ff9ad4831f6b58e4edfcbfe2bf/new/joint-acquisition-frontier/UNLABELLED-ROLLBACK-20270101.md).

| menu | prefixes | q | edges | max N(q) | peak prefixes at one grade |
|---|---:|---:|---:|---:|---:|
| shown pair |13|13|12|1|3|
| strict |75|33|40|8|17|
| broad |231|85|116|28|59|

**Joint lower bound.** For the protected menu let n prefixes share a visible grade, without free cut information. For $m\le8$ the exact number of controller states there is
$$n\,2^{b_*}.$$
This also rules out a nonlinear code that mixes history and orientation. At fixed grade, the non-X values depend only on initial orientation, and the target can be either sign. Thus two orientation choices are confusable exactly when their character difference has weight at most two outside X (two competing single errors). For each orientation all n prefixes are mutually confusable. Each orientation edge gives complete bipartite confusion between its two sets of n copies. Distinct records are needed across every such edge, since a common observed bank would require different outputs or restored roots.

For an explicit lower bound use just a largest group. On its m symbols take even subsets, drop the dummy coordinate if present and add the unique X bit canceling the syndrome if $t\ne0$. If $t=0$, append either X bit independently. The subsets map injectively to character differences by parity, since all columns in a group coincide modulo t. Toggling two symbols gives confusable orientations. The independent X bit doubles each group of n copies. For $m=1,2$ the necessary factors are 1,2. For $m=3,4$ there is a four-clique using the even subsets on three symbols. For $5\le m\le8$ restrict to five. Among the 16 even subsets any independent set has size at most two. Translate one member to empty by XOR. Every remaining member must have weight four and two distinct such sets differ in two positions. Hence at least $16 n 2^\delta/2$ colors are needed. Concatenating the temporal coloring with the grade-local prefix index attains every bound. Larger groups retain the exact fixed-bit law of §2. No general chromatic formula for larger groups is assumed.

The optimum panels below have $m\le8$. For alternative panels with larger m, restricting to eight gives a factor at least eight, sufficient wherever the optimum is at most eight. At k=0 the unique panel has m=5 and $\delta=1$. Thus the protected **optimum** also holds over panel choices. For the broad menu, peaks for 4,3,2,1,0 protected bits are 944,472,236,118,59. When count and rank are exposed jointly, the two-bit solution needs eight fixed control bits including the path field. At a known terminal cut replace 59 by 44. The 28 bound assumes the correct q is already available. A possibly corrupted target sign cannot replace q. The vulnerable results price a separately protected prefix, without claiming optimality for an arbitrary fault code spanning both fields.

## 4 · Exact birth frontier

| k | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| protected b |4|3|2|2|1|1|1|0|
| vulnerable b |4|3|3|2|2|1|1|0|

[frontier.py](frontier.py) exhausts the lower test of §2 for k through four by appending every positive unordered pair in the current list, updating the two columns and appending the child unit. Order changes the calibration only. There are 964,086 E and 1,039,080 U length-four lists including chains and repetitions. [frontier.txt](frontier.txt) records every protected histogram and feasibility at the minimum when vulnerable. [panels.py](panels.py) verifies all upper bounds with only $5-b$ combinations of closed rows, reapplying the coloring to that compressed matrix. [panels.json](panels.json) supplies all 32 actual lists, row supports, base exponents (scaled by 256), columns and lookup tables. One hex digit per address in the generator, so `3a` denotes (3,10).

To exclude zero bits for k through six, repeat the [13 incidence argument](../13/Recovery.md). All columns must be distinct and nonzero and no two non-X columns including empty may sum to t. Of $3k$ birth incidences H needs four. The $k+4$ non-H columns require at least $k+8$ since at most k are units. Thus $k\ge6$. Equality uses every unit, all other non-H columns of weight two and four distinct H roles once each. A weight-two target is a forbidden unit sum. If the target is a unit, another non-H entry in its row would be the target plus a unit. With no such entry, the two H roles in that row coincide as columns. Impossible. This covers chained births. For a single protected temporal sample of X alone the non-X columns still must be distinct and nonzero, giving $3k\ge4+k+6$, hence $k\ge5$, attained by the five-child protected panel. A one-bit parity over several roles is strictly different.

The diagnostic answer needs five binary distinctions on every listed panel since the number of possibilities is $2(9+k+b[{\rm vulnerable}])$, strictly above 16 and at most 32. This is the length of the complete diagnostic code given the route, not five extra retained bits during service. A bit already measured and held can be reused.
