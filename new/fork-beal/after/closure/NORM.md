# 16.3 · A collective bound with an exact switch

[Report 16](REPORT.md) · [Executable](norm.py) · [Raw results](norm.json) · [Replay](norm.log) · [RMS inequality](Polar.lean) · [Report 15 barrier](../lift/SWITCH.md)

## N1. Use the square directly

For a sign $f$ mark $f=1$. Choose a fixed binary linear subspace $S$ of shifts supported on bits not yet fixed. At prefix $v$, with $M_v$ completions, put
$$
 R(v)=\mathbb E_{x\succeq v,s\in S} f(x)f(x+s)
 =\mathbb E_{x\succeq v}\left(\mathbb E_{s\in S}f(x+s)\right)^2 .
$$
Two independent uniform shifts have a uniform difference, and translation preserves the uniform measure on the cylinder. This is the squared norm of projection onto coset-constant functions. Thus
$$
 U(v)=\left\lfloor M_v(1+\sqrt{R(v)})/2\right\rfloor
$$
covers every mark by Cauchy. It need not approximate the count closely.

Use this observation through a common depth, then switch permanently to exact counts no later than the first fixing of an active shift bit. Before the switch $R$ is the average of the two child values. Its square root dominates their mean square root by concavity. At the switch the exact child counts sum to the true count, covered by the parent. Floors preserve domination. For disjoint factors multiply integer capacities on their induced prefixes. Each binary split affects just one factor. Unconstrained bits receive all slots. Use integer square roots. The pointwise minimum of a constructed polynomial list of such trees works too. Evaluate both children using their parent's minimizing tree to prove the inequality.

One sufficient discovery test searches candidate split depths, tests the last $r=O(\log H)$ positions before each split, and contracts every derivative over their span. Require uniformly constructible exact signed sums for these differences up to the split and exact counts beyond it. Here $H$ includes the printed circuit and explicit arity. The example below certifies both conditions by syntax. There is no dependence on an accuracy target.

An arbitrary list is unsafe. On $f=(1,1,1,-1)$ using just shift 01 gives correlation zero while squared mean is $1/4$. In fact a fixed shift law upper bounds squared means by the averaged shifted product for **all** bounded real functions iff every nontrivial Walsh coefficient of the law is nonnegative. Sufficiency follows by [16.1 C](CLOSURE.md) and necessity by the individual characters.

## N2. Overlap on a complete graph

Use three disjoint copies of the following block in concatenated raw order. First a tag $z$, then $m$ vertex bits $x$, then a private bit $y_{ij}$ for each unordered pair. Write $L=1+m+\binom m2$. Require
$$
 z + \mathrm{OR}(x)+\sum_{i<j} x_i x_j y_{ij}=0
 \qquad(\mathbb F_2).
$$
OR is a width-two stream of growing polynomial degree. Every vertex lies in $m-1$ distinct cubic terms. The three independent tags give joint density $1/8$.

Use all shifts on the last five vertex positions per block. Before switching, the polynomial part of every difference is quadratic. OR changes just on the zero and shift vertex words for a nonzero shift. Subtract twice the corresponding quadratic sign sums, respecting the prefix and summing over possible tag values. Each quadratic sum uses [Report 14 pair elimination](../packets/QUADRATIC.md), imported directly. At depth $1+m-5$ and beyond enumerate at most 32 vertex assignments. Each leaves an affine sign on the private bits. All contractions take polynomial time. The code computes the sums independently of the following audit.

Averaging private bits kills a shifted product unless the map $x\mapsto(x_ix_j)_{i<j}$ agrees on the two vertex words. This map distinguishes every support of size at least two. For nonidentical words in the exceptional fibre of weights zero and one, both words must be supported on the last five positions. For $r$ selected positions there are $r(r-1)$ ordered pairs of different singletons contributing positively, and $2r$ ordered zero-singleton pairs contributing negatively. Thus
$$
 R(\varnothing)=2^{-r}(1+r(r-3)2^{-m}),\qquad r=5.
$$
For every $m\ge6$ the product root fraction is at most $((1+\sqrt{(1+10/64)/32})/2)^3<1/4$.

## N3. A price barrier with slack and arbitrary individual orders

For even $m$ consider the event $B$ of N2 **before** adding any rarity constraints. Suppose a signed price
$$w=\sum_j c_j F_j(-1)^{Q_j+H_j}$$
majorizes its indicator pointwise and has mean at most $1/4$. Each $|F_j|\le1$ has real cut rank at most $W_j$ on every cut in its **own raw order**. Each $Q_j$ is any quadratic. For each $H_j$ link two variables if they occur together in some reduced monomial of degree at least three. Suppose this graph has maximum degree at most $t<m/2$. Then with
$$J=\left\lceil\frac{m/2-t}{2(3t+1)}\right\rceil$$
we have
$$\sum_j |c_j|\sqrt{W_j}\ \ge\ \frac{3}{28\sqrt{2}}\,(4/3)^{J/2}.$$

**Proof.** Fix any nonzero character of the three equations, one included block and one price term. Cut its order after half the vertices of that block. Between the halves remove all linked vertex pairs for $H_j$. Greedily match at least $m/2-t$ pairs, since before then more than $t$ partners remain per remaining vertex. Attach the private bit of each matched pair. The triples are disjoint, cross the cut and cannot contain a whole higher monomial of $H_j$, since even their two vertices were not linked. Connect triples linked across by any variable of $H_j$. Each conflicts with at most $3t$ others. Greedily take an independent family and keep the more frequent orientation across the cut. At least $J$ triples survive.

Fix every other bit. The higher price polynomial restricts to degree at most two since a higher surviving monomial would need a whole triple or a conflict. Every unchosen edge has a fixed private bit. Other blocks are constant. The surviving OR sign has real rank at most two since it is a constant plus a multiple of the product of the two all-zero indicators. The bounded multiplier now has rank at most $2W_j$ by multiplying rank-one expansions. The [split triple lemma](../lift/SWITCH.md#s2-a-crossing-count-for-cubic-and-higher-phases) bounds absolute correlation by $\sqrt{2W_j(3/4)^J}$, uniformly in the fixing.

Since $wB\ge B$ and $\mathbb E B=1/8$, expanding $8B$ into eight signs leaves at least $3/4$ total correlation over the seven nonconstant masks. Sum the bounds. Even $t=o(m/\log m)$ forces superpolynomial total weight when widths are polynomial in the printed size $O(m^2\log m)$. Fixed-degree bounded-occurrence higher terms have bounded $t$. Conversely allowing $t=2(m-1)$ permits the eight-term expansion itself with constant-rank OR multipliers. There is no claim of optimal constants.

This extends the quadratic-only barrier of Report 15. It permits enormous cancelling coefficients of short bit length, nonlinear remasking or different proof methods to escape. The barrier does not apply automatically to the additional constraints below.

## N4. The actual G1 and ordered CNF contracts

Append $y_{ij}=x_i x_j$ in every block and pin trailing bits to zero. Exactly $2^{3m}$ inputs remain marked since vertices determine everything else. The compiler receives only the full literal G1 source. It parses the arity, tries eligible sizes and checks the entire AND/NOT schedule including output references. It discards the added demands for its N2 calculation. It refuses a changed output-gate operand. This exact-schedule recognizer implements a specialized proof. The two-sided theory of [16.1](CLOSURE.md) is broader.

Take binary exclusion, $q=4,\gamma=3/4$, $k=\lfloor n^{3/4}\rfloor$ and $h=2\lfloor(n-k-2)/2\rfloor$. Use the least $n\ge3L$ with $h\ge3L$ and $k>3m$, which exists with $n=O(m^2)$. The printed source on $n$ bits has constant enable and payload marker AND zero suffix. The [G1 wrapper](../repair/GRID.md) sees only 0 or two different colours on the two extreme suffixes. Its actual reply simplifies to the complement of the marker. The fallback on general inputs would use the hypothesized exclusion program (here the exclusion parameter is 1, distinct from clique size). These trials need no fallback or truth test of a failed restriction. They verify a clean seed and the marked zero seed on both suffixes. This is one simple wrapper, outside any universal conclusion about implementations.

| Side | Source bits | $n,k,h$ | Reserved | Quadratic contractions | CNF clauses | CNF bits |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 16,766 | 99,31,66 | 21.0691% | 344 | 2,233 | 61,451 |
| 10 | 50,782 | 228,58,168 | 20.4148% | 848 | 6,391 | 204,159 |
| 16 | 141,192 | 523,109,412 | 20.3708% | 1,604 | 16,683 | 569,954 |

Choose zero unless its child is full. Contractions include corrections and both candidate children on the cached walk. They measure the Python compiler's work separately from shared changes. Files decompress to one ASCII digit per logical bit. The [source](case16.source.gz), [reply with fixed payload](case16.reply.gz), [ordered formula](case16.cnf.gz) and [complete model](case16.model.gz) are available at all three sizes. Use [Report 05 syntax](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). The formula asserts enable of the clean-seed circuit with constant-one payload. There is one extendible first bit and there are many models. Both polarities and both clean and dirty tape are tested against the defining clauses. This constructs a fresh witness without any claim about an earlier trajectory.
