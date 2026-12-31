# 03 · Global time-domain damage without a per-stage allowance

**Theorem 19.2.** Suppose the scalar service of §01 stays on one promised frame. At most $T$ answers are flipped anywhere on the time line, including repeated questions. There is a single randomized, adaptive, polynomial-work-per-attempt decoder with the following properties.

1. Each attempt has a hard $O(r^2+T)$ scalar cap and uses $O(r^2+T)$ random bits. It returns either the correct frame or an inconclusive result. There are **no wrong acceptances**, for any tape or placement of the flips.
2. With probability at least $1/2$ over a uniform tape the attempt succeeds **for all such patterns at once**. Even seeing the tape in advance does not defeat this guarantee. The unknown frame is fixed before the tape is chosen. The probability bound holds for every such frame.
3. With independent attempts until success, expected cost is $O(r^2+T)$ and expected computation is polynomial in $r+T$. Equivalently a deadline of $k$ attempts gives failure probability at most $2^{-k}$. A bounded experiment can sample all $k$ tapes before it starts. Unbounded retries require an explicit resource convention as discussed in §04.

The global price is optimal in order for the unrestricted frame orbit $r\ge4$. Counting gives $\Omega(r^2)$ even when clean. Two fixed distinct realities can be held to the same transcript for $2T$ comparisons by balancing disagreements, giving $\Omega(T)$ for guaranteed correction. For expected time against an adversary allowed to see the tape, take the same strategy on the two realities. No zero-error stopping path can terminate while both remain possible. Since the cap is at most $C(r^2+T)$ for an absolute $C$, a fixed-length padded attempt can tolerate a positive constant fraction of errors in time. Constants below are deliberately conservative. There is no near-capacity claim.

## 1. Fixed ideal path, unknown splits

Let $t=\lceil\log_2\sqrt r\rceil$, $s_i=\min(r,\lceil4r/2^i\rceil)$ for $0\le i\le t$. Draw $t$ independent uniform ambient selectors in advance. Use the **same** selector on retries of a level. The ideal path at depth $i$ is the simultaneous decomposition by the first $i$ true projection bits. Keep a canonical basis in every cell by deterministic elimination from its subspace. The occupied classes are the labelled intersections, not merely a list of sizes.

Call a selector tape balanced if no depth has maximum cell size above $s_i$. In true coordinates the atom signatures are independent uniform strings. At level $i$, each bucket has mean $\mu=r/2^i\ge\sqrt r/2$. The probability of imbalance is at most
$$
             4\sqrt r\,(e^3/4^4)^{\sqrt r/2}
$$
by the binomial tail at $4\mu$ and a union bound. At $r\le16$ the caps never bind, and above that rank the displayed decreasing bound is below $1/4$.

At depth $i<t$ use the [Papers 05 packed acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48a454d78be135d4ee97a03005bf77e42b0e82/new/correspondences/05/Theorem.md). Flatten the current public cell bases into $r$ arguments. Take $s_i$ transversals whose $j$th member is the sum of the $j$th basis elements in all cells of sufficient size. With the next selector, this is one $r$ by $s_i$ box. For a true cell the flattened argument kills all contributions outside its own cell. Thus the box recovers all local projection matrices. Split by their images and complementary images, keeping both labels and checking the cap. Empty pieces are omitted. At $i=t$ use both transversal axes and the flattened axis, a box of $rs_t^2$ scalar entries. This recovers the local multiplications of every basis selector. Their common eigenspaces are the individual atom lines, since their joint coordinate lists separate the atoms. Output a candidate only after checking orthonormality. On malformed data use a bounded consistency check and stay put, or retain a syntactically legal nested partition. On an ideal path with correctly decoded answers the new node is uniquely the next ideal node.

Use edge weights including the final edge to a proposal,
$$
 R=1+\left\lfloor2^{21}T/r^2\right\rfloor,\qquad
 w_i=Rr\big(s_i+\lceil s_t^2/2^{t-i}\rceil\big),\qquad W=\sum_{i=0}^t w_i .
$$
Each covers its box. Successive weights differ by a factor of at most two either way. The added geometric term pays for the climb back to a large final box. We have $Rr^2\le W\le100Rr^2$ by $s_t\le4\sqrt r+1$ and summing both geometric series and ceilings. Also $w_t\ge Rr^2$ since $s_t\ge\sqrt r$. In particular $T\le W/2^{21}$.

### What an accurate forward move costs

Use the peer [component code](peer_codes.py) on each axis. Its length $N$ for $n$ input bits lies between $n$ and $32n$. Its guaranteed *strict* error threshold is at least $N/64$. To audit this, the $k$ symbols of $b$ bits give $2k-1$ evaluations of a degree below $k$ polynomial, inner binary length $m\le8b$ and distance $d\ge m/8$. Here $b\le n$ and $kb< n+b$ except that equality to $n$ is allowed. Nearest inner decoding followed by the peer interpolation therefore suffices below $\lceil d/2\rceil\lceil k/2\rceil$ errors. The interpolation equations determine the message since at most $\lfloor(k-1)/2\rfloor$ wrong symbols leave enough correct roots for the locator identity. The greedy large-$b$ inner construction is polynomial because $b=O(\log n)$, with a large exponent. Its length and distance follow from the Hamming-ball bound in the peer proof.

Apply the code to the **arguments** and ask the resulting triples. The clean answers are exactly the product code by trilinearity. Decoding whole lines axis by axis multiplies the strict error thresholds, since each bad line consumes that many errors and spoils at most one position per next slice. Repeat every encoded bit an odd number of times, choosing the smallest repetition making the batch length at least $w_i$. This costs at most $(1+2\cdot32^3)w_i$ and corrects any number strictly below $\alpha w_i$ with $\alpha=2^{-19}$ by majority followed by the axis decoders. Only **one move** has this local guarantee. The global argument allows it to fail.

## 2. Testing the whole current path

A nested labelled partition predicts all earlier projections. Compute $\widehat P_j$ by summing the orthogonal projectors of the current cells with bit $j$ set. Reject a malformed tree before use. A stack is correct iff all these projections equal the true $M_{x_j}$. Indeed their joint labelled eigenspaces recover the current cells and every ancestor by union. The canonicalization discards any other history of how the spaces were calculated. Recompute axes and requests from these spaces on each move.

At an interior node of depth $i>0$ the discrepancy
$$
 U(a,y,z)=C_F\left(\sum_{j=1}^i a_j x_j,y,z\right)+z^t\left(\sum_{j=1}^i a_j\widehat P_j\right)y
$$
is a scalar trilinear form. It is identically zero precisely on the ideal path. This check uses one actual query even when many previous cuts are suspect. It never uses the hidden projections as inputs. The predicted projection need not be an actual multiplication.

**Sliding-window lemma.** For any nonzero binary trilinear form, take three independent random bit strings of lengths $h+n_j-1$, with $n_j$ the three input lengths. In each string use the consecutive window of length $n_j$ starting at position $k$, for $k=1,\ldots,h$. The number of ones on those aligned triples stochastically dominates $\operatorname{Bin}(h,1/8)$.

Choose the largest third index with a nonzero coefficient slice, the largest second index in that slice and the largest first index there. In the first stream, the coefficient of that pair of last indices at each shift is an independent fair bit, because distinct shifts have strictly increasing last participating positions. On those shifts where it is one, the second-stream evaluation in the chosen third slice is again a family of independent fair bits by the same triangular argument, conditional on the first stream. Repeat in the third stream on the surviving shifts. The three nested independent thinnings have the binomial law claimed. All other shifts can only add ones. In particular fewer than $h/16$ ones occur with probability at most $\exp(-h/64)$. This is a lower-tail assertion. The full list of outputs need not be independent.

## 3. A walk charged to the actual damaged bits

Start at the root, with an empty stack. Charge $w_i$ work units at depth $i$ and $w_t$ on a terminal proposal. Stop inconclusively after a nonaccepting move first reaches $4W$ accumulated units. The last move can overshoot by at most $W$.

* At an interior nonroot node test the whole path with $h=1024 w_i$ fresh sliding windows. Pop one edge if at least $h/32$ observed discrepancies occur. Otherwise attempt the next forward box. At the root attempt the first box directly.
* On a terminal proposal use the deterministic verifier in §02 with repetition $R$. Its distance exceeds $2T$. Accept on pass, otherwise pop the proposal. A terminal call costs at most $2^{20}w_t$ scalar queries, and every other move fits the same multiplier on its own weight. The terminal seal is reached only across an expensive edge. It is never required at each small split.
* Each popped node is abandoned **logically**. The history may be retained as in §04. A fresh stream of at most $4{,}000w_i$ fair bits covers a move. Allocate a fixed tape by cumulative weight. The total including selectors is $O(W)$.

Give each correct edge in the longest ideal initial segment its positive weight and each further edge its negative weight. No stack has potential greater than $W$. At a correct node a correctly decoded move increases potential by $w_i$. At a wrong node a pop increases it by at least $w_i/2$. Even a bad move decreases it by at most $2w_i$. A terminal proposal on the ideal path always accepts. Any other nonaccepting terminal move pops a wrong edge.

On a balanced tape of selectors, a nonaccepting move missing the guaranteed $w_i/2$ increase must be in at least one of two classes.

1. It consumed at least $\alpha w_i$ flips. Their total weight is at most $T/\alpha\le W/4$.
2. Its current prefix was false but the **uncorrupted** test had fewer than $h/16$ discrepancies. Call this a miss. Otherwise even changing the decision of that test costs at least $h/32$ flips.

If the walk times out with total weight $D\ge4W$ and exceptional weight $B$, its potential is at least $(D-5B)/2$ and at most $W$. Thus $B\ge2W/5$. This forces miss weight at least $3W/20$. To simplify the exponential estimate below we count move indices using $w_i\ge4$, so at most $5W/4$ moves occur.

Fix any schedule of raw bit flips in advance and condition on the balanced selectors. The current node, form and cost are determined before the next random stream. A miss has conditional probability at most $\exp(-16w_i)$. For any specified subset of indices, the expectation of the product of their miss indicators weighted by $\exp(16w_i)$ per selected index is at most one by successive conditioning. Use zero indicators after stopping. Hence probability of miss weight at least $3W/20$ is at most
$$
           2^{5W/4}\exp(-16\cdot3W/20).
$$
This step accommodates random changes in move lengths.

There are at most $2^{23}W$ raw positions. The number of possible patterns of weight at most $T$ is at most $\exp(W/1024)$ by the binomial volume bound $T\log(e\,2^{23}W/T)$ for its natural logarithm, with the case $T=0$ immediate. Union bound gives failure probability less than $\exp(-W)$ **simultaneously over patterns**. A time-adaptive or tape-aware adversary still realizes one such pattern on the realized trace. The tree of future questions need never be enumerated. Together with the selector bound this gives more than half successful tapes per frame, proving the theorem.

## 4. Scope of the guarantee

[Blueprint 18C](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02842cd1628581b524b43c5e41eeb333a73cd187/new/blueprint-quadratic/WALK.md) independently uses a walk with private future random bits, a partition test and two tests of an unfinished triangle. It gives an explicit $1/720$ fraction against causal substitutions with small positive failure probability. Its constants are much better. Here the new guarantees are a deterministic final certificate on the promised class, a good-tape event simultaneous over the full global error ball for a fixed frame, and linear randomness in the scalar budget. The coordinates of earlier full projection errors can be combined into one trilinear discrepancy. A high-probability final vote alone would not imply zero erroneous acceptances.

For conditional noise at any fixed $p<1/2$ given the past and current question, amplify each logical bit by a fixed odd majority to a rate below half the admitted global fraction. Pad to a fixed number of logical bits and apply the conditional binomial upper tail by successive conditioning. A regime with $T$ proportional to $r^2$ then exceeds the budget with probability $\exp(-\Omega_p(r^2))$ per attempt. Count that event as possible incorrect answer. Inconclusive probability has the separate selector term. With full-support stochastic flips every finite transcript on one frame is possible on another, so no positive-probability finite acceptance can be absolutely infallible. Persistent corruption of a table is yet another model. See [Papers 05, Static](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48a454d78be135d4ee97a03005bf77e42b0e82/new/correspondences/05/Static.md).

The terminal proof is deterministic. The walk gives expected quadratic acquisition for $T=O(r^2)$ and quadratic work in **queries** per bounded attempt. Worst-case deterministic quadratic discovery, practical constants and a sharp maximum time-error fraction are not inferred.
