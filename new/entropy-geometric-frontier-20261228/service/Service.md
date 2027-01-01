# A local service test without a random clock

## B.1 What can be forced on a declared stream

Count only actual completed and attached services of a declared cell, in their existing order. Its index $t$ is the number of such services, with no assertion that there will be another one. The alternatives are $k$ possible discrepancies in this cell, or $k$ allowed outcomes of a specified comparison. At each such opportunity let $S_t$ be the nonempty menu of outcomes **actually selectable** by admitted controls. A predicted sign in the presence of an uncontrolled last fault is not selectable this way. No counter is credited for a command which did not reach its endpoint. Offer and delivery must refer to the same occurrence. Assume for this theorem one delivery at each counted opportunity. Waiting, censoring and failed attempts require their own ledger.

Fix a target share vector $p$ only to specify the conclusion to test. Uniformity sets all entries equal by the stated objective of maximum uncertainty on the entire fibre. Write
$$
 d_i(t)=N_i(t)-tp_i,\qquad
 \Delta_n=\max_{A,I}\left[\#\{t\in I:S_t\subseteq A\}-|I|p(A)\right]_+ ,
$$
where $A$ is any subset, $I$ any consecutive interval in the first $n$ deliveries. Equivalently use the shortage of offers intersecting the complement. Include all subsets, since competing for the same opportunity is a real constraint.

**Exact availability theorem.** For a given stream of offers, some selection can attain $N_i(t)/t\to p_i$ iff $\Delta_n=o(n)$. Whenever possible the local rule serving **a least surplus among those offered** attains it, with arbitrary ties. It needs no preview, horizon, or law on opportunities. When $p$ is uniform this is simply the least actual count in the menu. Serving this way is an extra operational condition, not a consequence of permission to serve.

Here is a stronger path test covering controllers other than this rule. For a fixed proper nonempty $A$ call an interval separated if just **before every delivery** in it
$$
 \min_{i\in A}d_i-\max_{j\notin A}d_j>2 .
$$
Let $E_n$ be the largest positive excess of actual deliveries into $A$ over $|I|p(A)$ on such intervals, or zero if none. For $k\ge2$ and $B_n=\max_{t\le n,i}|d_i(t)|$,
$$
 E_n\le 2k B_n,\qquad B_n\le(k-1)(2+E_n).
$$
Thus $E_n=o(n)$ is necessary and sufficient on the actual path. It only constrains service across a live imbalance. For a least-surplus choice $E_n\le\Delta_n$. Any choice has $\Delta_n\le2kB_n$ since forced visits are actual visits. This proves both implications. With at most $b_n$ failures of least-surplus selection one can use $\Delta_n+b_n$ instead. Positive-density failures can still pass the exact separated-interval test.

**Proof of the bounds.** Sum differences of $d_i$ at the ends of an interval for necessity. For sufficiency let $M_j$ be the maximum, through time $n$, of the sum of the $j$ largest surpluses. At a time attaining it, go back to the last time at which the gap at rank $j$ was at most two. Time zero qualifies. There the top sum is at most $(M_{j-1}+M_{j+1})/2+1$, by subtracting the two neighbouring partial sums. One more step can increase it by at most one. After this step the top set cannot change before the chosen time since a pair difference changes by at most two. Every subsequent step qualifies for the same separated interval. Hence
$$
 M_j\le(M_{j-1}+M_{j+1})/2+2+E_n,\qquad M_0=M_k=0 .
$$
Subtract $j(k-j)(2+E_n)$ and use the elementary maximum principle for a finite sequence with nonpositive second difference of the comparison barrier. More explicitly the remainder is at most the average of its neighbours and has zero endpoints. Taking $j=1,k-1$ proves the claim.

Prefix feasibility alone fails. In successive epochs of lengths $2,4,8,\ldots$, offer both signs in the first half and only plus in the second. All completed prefixes have enough slots for half of either sign up to integer rounding if reallocated from scratch. The forced final halves have linear excess. Every attempt to stay balanced fails somewhere. A menu that always contains both signs also allows the constant plus history. Availability is not compliance.

## B.2 Scope and local implementation

Apply the theorem separately to each infinitely visited cell, using its **own** count. A vanishingly rare cell can pass or fail independently of a global score. For convergence of the weighted mean defect to its upper envelope only positive-mass subsequences matter. For convergence of conditional laws in every infinitely visited cell one must run the local test there too. These statements distinguish an observer's visits from all productions. If today's choice changes tomorrow's menu, the theorem still characterizes the realized stream and its selection. The equivalence to an offline selection on the same offers is not a strategy theorem for an adversary allowed to change them.

The exact online statistic can be monitored by maintaining for each cut the current positive suffix excess, resetting to zero whenever separation fails. On a separated step add $\mathbf1_A-p(A)$ and clip below at zero. Retain the running maximum to certify prefixes. This costs counters and comparison access. No external clock need be sampled. A rule that literally uses no state across restored blocks cannot implement such counters. With unbounded visits one cannot generally assume bounded counters. For a permanently complete menu and uniformity, least count can instead use a finite rotor advancing on genuine service. It is a declared control and needs $k$ recurrent phases for autonomous one-output-per-step exact uniformity, since every cycle length is divisible by $k$.

For an affine discrepancy fibre, it suffices that the stream of **actual discrepancy vectors** passes this test for equal shares. No need to balance all hidden route labels. Under uniformity the sum of F09 defects is maximal by the character theorem. Conversely maximality in a fixed fibre forces the test. For entropy of just one answer the correct alternatives are its signs. For the broad gate choosing the least served route among all 44 instead would yield positive fraction $28/44$ and sign defect $112/121$. The distinct-prefix count happens to balance the sign. Neither census issues a single call.

## B.3 A weakest finite controller criterion

For a finite graph of admitted transitions, label each edge by a finite integer vector of captured outputs per cell. Mark a delivery only after the tested occurrence, reference and refusal contract has succeeded. A false receipt that increments the same counter invalidates the interpretation. Permit arbitrary walks. For every accessible directed cycle require
$$
 \#_i(C)=p_i\#(C)
$$
per cell, including zero when that cell is absent. This is necessary and sufficient for **every walk** with infinitely many local deliveries to converge to the requested conditional law. Repeating a bad cycle disproves necessity of the conclusion even after a finite access path. For sufficiency remove loops from any prefix. All removed weighted differences vanish, leaving a simple path of bounded length. Equivalently inside each strongly connected component there is a vector potential with edge difference equal to the centered delivery. Construct it by summing from a base vertex. A common return path proves independence. Thus the potential follows from the cycle condition. No monotonicity assumption enters. To force infinitely many visits on all infinite walks also exclude reachable cycles with no such visit. No graph property can compel an external party to issue another call if stopping is allowed.

This is sharp within that finite transition contract. A single legal self-loop on a restored bank can defeat the conclusion. Merely requiring that every word eventually occurs, even infinitely often, imposes no proportional bound. If all steps are deterministic and reversible on a closed finite carrier, the motion is already periodic. Rational shares are then necessary. Even nondeterministic finite control cannot guarantee an irrational share on every recurrent path with service. A finite autonomous controller can realize a specified rational histogram by a cyclic list under appropriate address permissions. This gives no authority for a list or a scheduler.

## B.4 The equilibrium test

Write $w_y$ for captured cell shares, $m_y$ for their means, $d=|\sum w_y m_y|$, $U=\sum w_y(1-m_y^2)$ and $r^2=d^2+U$. The [original bound](../gate/Geometry.md) gives the absolute maximum of $S+C$ at $d=0$ with every $|m_y|=1/\sqrt2$. On finite alphabets convergence to that value is equivalent to
$$
 d\longrightarrow0,\qquad
 \sum_y w_y(m_y^2-1/2)^2\longrightarrow0 .
$$
Use continuity on the compact simplex, ignoring empty cells, and the exact equality set. This does not require individual masses to converge. If each claimed cell has positive lower limiting share, every limiting magnitude is forced and its sign eventually stabilizes because one step of its mean changes it by at most $2/N_y$. Consequently the local two-alternative test for one of the two limiting orientations in each cell, together with cancellation of their signed masses, is necessary and sufficient. There is no unique weakest pointwise action. The separated-interval and cycle conditions are exact at their respective levels of quantification.

On the full two-sign menu there is a simple controller using only integer comparisons. In a cell fix an orientation and let $b$ be its cumulative aligned minus opposed count, with $n$ its completed count. At the next opportunity choose alignment when $2b^2<(n+1)^2$, opposition otherwise. This compares the two contributions to equal variance at the next count. Starting at zero, $b$ remains the nearest integer of parity $n$ to $n/\sqrt2$. Indeed the next ideal lies strictly between $b-2$ and $b+2$, the candidates are $b\pm1$, and their midpoint is $b$. Nonnegativity follows by induction. Thus the error is less than one, and the rule achieves the limiting magnitude without a real parameter in the controller. It requires access to the chosen sign or a faithful way to steer it. With an unobserved adversarial final sign reversal every delivery can instead be made positive. Learning that fact afterwards does not undo the exposure.
