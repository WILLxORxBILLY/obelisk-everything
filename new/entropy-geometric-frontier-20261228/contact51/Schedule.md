# When exclusion can finish the first renewal

## Contract and actual calls

Use the first 36 renewal calls of [Report 50](../present50/walk.json), with the exact signed values in [wires.json](wires.json). Assume an intact input stock, a closed pool of these internal results, one atomic call at a time and no extraneous copy. A result is live from production until its parent reads it. At that read it leaves the eligible pool. The physical feasibility and authentication of this retirement are **supplied**. This is stricter than nonconsuming evaluation. Assume an exact signed-value comparison, with no other means to resolve a choice among live equal internal results. Input leaves are separately bound. Roots have no equal partners.

Call a complete order safe here if every requested internal result is uniquely identified by its value at use. This is equivalent to never having two live equal results. Indeed at the first use of either member of an overlapping pair both are available. This criterion concerns a closed pool and individual reads. It cannot detect an equal external substitution.

For each block $i=0,1,2$ use offsets from $12i$. In the first tree write $x,y,z,u,v,w$ for offsets $0,1,2,3,4,5$. The internal dependencies are $(y,z)\to u\to v$ and $(x,v)\to w$. The second tree has $6\to7\to8\to9$ and $(9,10)\to11$. The six equal pairs are $(0,13),(1,24),(2,30),(6,14),(12,25),(18,26)$. Ascending order 0 through 35 works. Starting with 0 and 13 then taking the remaining calls in ascending order violates uniqueness. Starting with 0, 12, 24 respects all local exclusions and makes completion impossible. A shortest deadlock is 0, 2, 10, 12, 14, 22, 24, 26, 34.

## The permutation criterion

Keep these dependencies with any number of blocks. Suppose the only equalities pair $x_i$ with $y_{\sigma(i)}$ and $6_i$ with $z_{\tau(i)}$ for permutations $\sigma,\tau$. This generalizes the wiring, without claiming that every equality pattern is produced by the signed algebra. Both actual permutations advance one block cyclically. Attach each second tree to the first tree containing its partner $z$. The components then correspond to cycles of $\sigma$.

At every cut reached by excluding a second live equal result, **completion is possible exactly when no cycle has all its $x$ calls done and all its $u$ calls unperformed**. In particular the exact extra guard forbids finishing the last $x$ of a cycle before its first $u$.

Proof. In the forbidden configuration each $x$ is still live because its $w$ needs $u$. Thus no $y$ can be live. None was consumed, so every $y$ still needs producing and every one is blocked. Conversely if a cycle has no completed $u$, select an unperformed $x_i$. Then $y_{\sigma(i)}$ can be made if absent. Obtain the needed $z$ by first retiring any live partner 6 through 7. Perform $u$ there. From any completed $u$, advance through $v$ and obtain $x$ if needed. If a live successor $y$ obstructs this $x$, first consume that $y$ through its own $u$, again clearing 6 if necessary. Thus $w$ can finish and release $x$, allowing the successor's $y$ and $u$ if still absent. Proceed around the cycle, skipping completed work. After all first trees finish every remaining second tree can finish. This proves both directions.

The guard is maximally permissive on completable cuts. Any step staying inside them has a completion. No step leaving them does. Every maximal path of the guarded finite graph finishes, since each step increases the completed count and every nonfinal retained cut has a successor. No order among those steps is prescribed. The proposed pair’s status alone cannot implement this full permissiveness. At the empty cut and after 12, 24 the pair 0, 13 is equally absent, yet 0 must be allowed in the first case and forbidden in the second. One Boolean answer to the cycle test suffices per proposal in addition to pair status. Neither the guard nor graph maximality initiates an actual call, requires real progress, or repeats a completed block.

**Sharp streaming cost.** Suppose the extra interlock sees committed gate IDs, and at decision time gets only the proposed gate ID already cleared by dependency and pair exclusion. No other cut data, clock or memory is accessible. Exact maximal permissiveness costs $l+1$ deterministic states on a cycle of length $l$, hence four on this renewal. Before the first $u$, count completed $x$ calls from 0 through $l-1$ and prohibit the last. After the first $u$, switch to a permanently permitting state for the cycle. For necessity, consider the $l$ prefixes that perform the first $j$ calls in a fixed listing of $x$ calls, $0\le j<l$. Prefixes with $i<j$ require different decisions on the common suffix of the last $l-j$ calls of the listing. Only the longer prefix requires veto at its last proposal. A further prefix producing one $u$ from $y,z$ and no $x$ allows every such suffix. All proposed $x$ calls pass the underlying local exclusions in both tests. These histories therefore need distinct states. Independent cycles give the product of these costs by concatenating the witness prefixes and probing a differing cycle. This prices a specific interface. If the full cut is already visible the predicate can be evaluated directly without this additional sequential memory.

## Counting cuts without enumerating orders

Every dependency ideal with disjoint live values is reachable under local exclusion. In reverse, first undo any live gate belonging to an equal pair. Its dependencies are all leaves. Whenever none is live, undo any remaining maximal gate. It can restore at most one member of each equal pair, and no equal partner was live. Induct down to the empty cut.

For a cycle of length $l$ the local-exclusion count is $\operatorname{tr}(M^l)$ and the viable count is $\operatorname{tr}(M^l)-20^l$, where
$$
 M=\begin{pmatrix}73&62\\53&42\end{pmatrix}.
$$
Multiply counts over components. To see this, use the incoming and outgoing live-$x$ indicators as row and column. Sum over the 13 first-tree ideals in the indicated column excluding a live $y$ when the incoming bit is 1. Each ideal has 11 attached second-tree choices, reduced to 9 if $z$ is live because two choices have a live 6. The diagonal closure of this transfer gives the trace. On a trapped cycle every first-tree ideal is either $x$ alone or $x,z$, giving $11+9=20$ choices per position. Removing any one $x$ gives a viable predecessor for a single trapped component. Hence $l20^l$ distinct first-entry edges in the single-cycle case.

At deadlock all $z$ in a trapped cycle must be live, since any live 6 can advance to 7. Each attached second tree is complete or has only 10 done. Both possibilities block further work. There are $2^l$ deadlocks. If $h$ second trees finished, the prefix length is $3l+5h$. Each finished second tree together with its paired $z$ has 23 legal internal orders. Of the five orders on the tree alone, two place 7 third and three place it second. Insert $z$ after 7, giving $2\cdot4+3\cdot5=23$. The remaining calls are independent singletons. Thus the count of deadlocked prefixes is
$$
 \sum_{h=0}^{l}\binom{l}{h}(3l+5h)!\left(\frac{23}{7!}\right)^h.
$$

## Actual integer census

|Quantity|Count|
|---|---:|
|Dependency ideals|2,924,207|
|Local-exclusion cuts / edges|1,596,775 / 11,218,545|
|Viable cuts / edges|1,588,775 / 11,156,145|
|First-entry edges into doomed cuts|24,000|
|Prefixes on first entry|19,687,487,784,259,110|
|Deadlocks / maximal unfinished prefixes|8 / 58,973,044,572,587,520|
|All complete dependency orders|333,772,217,079,643,655,913,600,000,000|
|Complete safe orders|1,502,833,856,124,750,597,215,124,480|
|Complete orders with an overlap|332,269,383,223,518,905,316,384,875,520|

The unrestricted count is $36!/(72\cdot144)^3$ by interleaving the six trees. The products of subtree sizes are 72 and 144. Run [schedule.py](schedule.py) beside the wires file to regenerate [schedule.json](schedule.json). From weight one at the empty cut it adds each prefix count to every exclusion-legal one-step successor. Every prefix has a unique last step. The final weight counts complete safe orders. The check verifies the viability recurrence on every reached cut and independently checks the cut and deadlock formulas. The per-depth field `trapped_prefixes` counts **first entries leaving** that depth. Counts describe distinct named sequences with no assumed sampling law.

The transfer costs a constant number of integer operations per block by iteration. The order computation visits the reachable cuts and their edges, exponential in general. On this instance the largest layer has 141,519 cuts and adjacent layers hold at most 281,184 dictionary entries combined. The controller can omit this audit table. The single-cycle guard only tests progress and never identifies a physical origin outside the declared pool.
