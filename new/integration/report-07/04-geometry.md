# 04 · An exponent classification without nested calls

## Theorem 2 · Which overwrites invalidate a usable answer?

Fix a nonempty finite set of binary coordinates $V$. Use a finite list of pairs $(v,W)$ with $v\in V$, $\varnothing\ne W\subseteq V$, and a nonempty list of allowed bank guards $v$. A coordinate is a current distinction. There is no stack, saved return address or history-dependent command choice inside the units.

* An upper prelude starts at zero. Two input letters overwrite a single bit. Exit sets all coordinates to that bit and writes position zero.
* In the running part $c_j$ writes position $j$. A bank letter $(v,b,j)$ requires the last position to equal the current value of coordinate $v$. It writes position $j$. Only **immediately after** such a letter is a stop required, and only if every coordinate has value $b$. The answer is $A$ for zero or $B$ for one.
* A launch $(v,W)$ needs the same equality of position and coordinate $v$. It begins a preparation of a new bit, initially zero, with arbitrary binary overwrites followed by close. Close sets all coordinates in $W$ to the prepared bit and position to zero. No other action intervenes in that preparation. Use distinct names for the launch, overwrites and close, with the same overwrite and close names for all launches. At launch the old values in $W$ can be forgotten by the specification. This is a partial **finite Markov** presentation. There is no intermediate answer, receipt or declared adjoint.

Draw arrows $v\to w$ for $w\in W$, and $v\to *$ for every bank guard. Keep only ancestors of $*$ and $*$ itself. At fixed $0<\varepsilon<D_{\rm tr}(A,B)/2$ the sharp order of **bits** for either quantum memory or randomized classical memory is

| Geometry | $\log_2 D$ |
|---|---|
| Directed cycle, including a self-loop | $\Theta(T)$ |
| Acyclic, longest directed path to $*$ of $d$ edges | $\Theta(T^{d/(d+1)})$ |

This includes hyperedges overwriting many values at once, incomparable overlapping sets, independent launch order and paths with shortcuts. It is the longest chain of **possible invalidations**, not the number of vertices, a decomposition tree of the expression or the number of current contacts. A cycle outside the ancestor set does not change the answer. For the pure qubits, exact cost is linear in bits in both models. A definite classical start below the midpoint also costs linear bits. At the midpoint one point suffices.

### Upper bound on an acyclic graph

For the proof choose a Bernoulli sample of clock times with independent probability $p=T^{-1/(d+1)}$. Record one bit per selected time, the position just written, using zero if irrelevant. Before any guarded letter the previous update wrote a position, including at exit and close. Maintain at most one watched coordinate with a known value, initially none. The following rules read just the command and counted memory.

1. When unwatched, process bank letters. On a sample hit at the preceding time start watching the guard using the stored position. Otherwise append the supplied bank bit. The latest bank bit answers this immediate stop.
2. When watching $w$, ignore bank letters and all launches except launches with $w\in W$. A watched value always gives the right answer at a required stop since there all coordinates agree. At such an invalidating launch end the watch. On a sample hit start watching its guard $v$ instead. The guard survives close since $v\notin W$ by acyclicity. On a miss remain unwatched.
3. Ignore other actions except for the clock and designated sample writes. In particular no outcome or hidden preparation bit is needed at close.

Call processed bank letters visits to $*$, and invalidating launches while watching $w$ visits to $w$. For any **fixed** word the decision to visit at time $t$ uses only previous hit tests, hence is independent of the sample at $t-1$. The expected hits at a node are $p$ times its expected visits. Each hit causes at most one subsequent visit to a parent before its watch ends. The number of backward edges in a particular path does not suffice to bound bank visits when there are shortcuts.

In fact the total number of hits on visits is at most the number of nonbank visits plus one, and every watch at a source lasts forever. Write $V_i$ for the expected number of visits to vertices of forward height $i$, where height is maximum length of a path **ending** there. Only the sink has height $d$ in the ancestor set. A hit at height $i$ creates a watch of strictly smaller height, so
$$
 p V_i\le 1+\sum_{j<i}V_j.
$$
This follows by assigning a hit to the visit ending that watch, or to the final unfinished watch. In particular $V_d=O_d(p^{-d})$ and all other visits together cost $O_d(p^{1-d})$. The argument uses the untruncated plan. It does not infer a hit rate after conditioning on a successful run.

Cap the sample count, the bank append count, and the count of changes of watch at sufficiently large constant multiples of $Tp,p^{-d},1+p^{1-d}$ respectively. Their expectations before truncation satisfy these bounds, so by Markov and a union bound the overflow probability on each fixed word can be made arbitrarily small. Reject an overfull sample plan at preparation into a failed sector. Keep the bank log in order, without dates. Record watch changes with time and old and new watch, also logging a hit when needed. A hit at a bank always starts a watch, and a processed launch always ends one. A bank append is reversible on the known input by decrementing its count, since a watch change at that time is recognizable, and with no change the watch tells whether to undo an append. Sample writes are into blank coordinates. Overflow takes an injective copy of the prior record with the failure time, then ignores the rest. Thus every letter extends to a permutation on time layers. Frozen sectors may return a midpoint.

A uniform list of $O_{d,\varepsilon,V}(T+1)$ full plans suffices by Hoeffding with fixed slack and union over the finite alphabet's exponentially many stops. The list specifies the sample calendars, so no time per sample is stored. The memory cost in bits is
$$
 O(Tp+p^{-d}+(1+p^{1-d})\log(T+2))=O(T^{d/(d+1)}).
$$
Preparation uses at most logarithmic entropy or a pure superposition with a block-diagonal readout.

### Matching lower bound even with coincident overwrites

Choose a longest path $v_1\to\cdots\to v_d\to *$. For each inner arrow choose a witnessing launch $e_i=(v_i,W_i)$. No $W_i$ touches any of $v_1,\ldots,v_i$, since that would close a directed cycle. There is no restriction on how much it touches later coordinates, or on intersections with other $W_j$.

Restrict to the scripts used in the lower proof for [Report 06 §04](../report-06/04-nesting.md) with $d$ levels. Enter by the upper prelude. Level $i<d$ uses $c$ letters and $e_i$ for a launch. Its child's upper overwrites and exit are the preparation and close of $e_i$. A return to the parent is the single $c_j$ setting the return position. There is no need to return any coordinate to an old value. At level $d$ use the guarded bank letters for $v_d$. In this restriction the controller may track which call it is making. No such index is supplied to the device. Reusing a physical letter for multiple roles only restricts the realization.

At a bottom bank stop every coordinate equals either the initial side or the choice at the deepest currently active launch on the path that writes it. Indeed each depth on the current descent has been visited since the most recent shallower launch, so no superseded deeper call can supply a later value. Each $v_i$ in particular equals its own assigned bit. Hence the terminal demands used by the lower proof hold whenever all $d$ current choices agree with the bank. That proof uses the two bottom answers only immediately after a gate. To check the restriction explicitly, its base chooses a cheap pair of initial side states by fair overwrites, uses the opposed position trials and charges entropy between the **two gate images** by Pinsker. No later probe is used. The induction transfers the same child stops from one context to the other by contractivity, choosing a common child-word mixture before the next return. It uses neither answers at $c$ nor a default bank before a first gate. Thus its gain from any initial preparation is $\Omega(T^{d/(d+1)})$. This proves the claim with the same worst-case accuracy and arbitrary quantum commands.

### Feedback gives a linear law

Choose a directed cycle and a directed continuation to a bank guard. List witnessing launches in a walk around the cycle and then to the guard, each next guard in the preceding write set. Let $U$ be the union of the write sets. Every used guard including the first lies in $U$.

Here are the details of the [profile saturation test](../report-05/02-profiles.md). The upper resets fold to both upper vertices. Exit gives the two constant assignments together. The two position resets fold their common positions to a profile containing both assignments at both positions. The first launch keeps a legal representative for each assignment. Prepare zero and close. Every later guard in the walk now has known value zero, so the rest of the walk sets all of $U$ to zero, simultaneously over the two constant outside contexts. One may use downward closure of profiles throughout. A state serving a larger profile serves every subset, exactly or approximately. Equivalently restrict to the specified walk and subsequent menus for this lower proof.

Keep only these launches, both preparation bits, both positions and the indicated bank guard. Work on profiles pairing the same inside assignment with the two constant outside contexts. From any reachable such running assignment the same walk can set all of $U$ to zero, or all to one. Before each launch use the position equal to the common current guard. Thus the reachable profile graph from the all-zero inside state is strongly connected, including the preparation states and immediately stopped bank states (which can still continue). When $U=V$ these profiles are singletons. An allowed position reset maps all flags and positions at the same assignment to the same destination, so the inverse fold identifies them. Next compare two arbitrary inside assignments. For each launch of the zeroing walk, choose suitable positions separately. The two sources with their respective suitable positions use the **same launch** and identical subsequent preparation commands. Reading the walk backwards from equal final assignments, inverse folding through those common commands, and using position equivalence at each junction, identifies the initial profiles. Consequently one folded class contains the zero-bank demand with inside zero and the one-bank demand with inside one. The outside contexts supply the required matching sides. Its radius is at least half the answer distance. The entropy converse of Report 05 now forces $\Omega(T)$ bits. The word tape suffices. No inverse in this argument is a new permitted input.

### Exact support and deterministic checks

Even without using launches, the two constant assignments and a single bank guard force an exponential dimension at zero error for disjoint support intersections. At each running position take the intersection of reached support spans of the two constant assignments there, after position resets. Let the smaller dimension be $d_t$ and the common intersection dimension $w_t$. Resets give $d_{t+1}\ge2d_t-w_t$. Send the common intersection through the two bank choices at the same output position. Their images are direct by the two present demands. A common next reset maps their sum into either positional intersection. Thus $d_{t+2}\ge2w_t$ and $3d_{t+2}\ge4d_t$. Upper resets and exit seed the recurrence as in [Report 05 §05](../report-05/05-critical.md), giving a positive exponent. The same directness holds on point registers from disjoint tolerance balls. These results use the current bank only at the specified stops.

### What depth does and does not classify

On coordinates $a,b,c,d$, take $a\to\{b,c\}$ and $b\to\{c,d\}$, and use $d$ as bank guard. The sets cross and the launches are freely interleavable. The power is $3/4$. Adding $d\to\{a\}$ makes it 1. Making $a$ the only bank guard in the original acyclic graph gives $1/2$. Even with every coordinate present at the terminal test, forward paths that cannot invalidate a watched answer can disappear from the power.

This is a classification of the displayed finite guard geometry. For a separate illustration with an **infinite** fixed calendar, place unrestricted binary reset choices only at times when $\lfloor t^\alpha\rfloor$ increases, using a single compulsory tick otherwise, $0<\alpha<1$. Require the latest answer immediately at choices. A tape of $\lfloor T^\alpha\rfloor$ bits plus a counted clock suffices. The entropy telescope at those dates gives the matching power at fixed interior error, and exact directness gives one bit per date at zero for the pure pair. This realizes even irrational powers if a nonregular time promise is supplied. Its unbounded gaps rule out a finite deterministic guard generating that unique calendar. It does not settle which other powers occur on unrestricted **finite** graphs.
