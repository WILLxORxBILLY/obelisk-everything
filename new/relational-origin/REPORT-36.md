# 36 · When activity can escape every participant

[Local incidence theorem](REPORT-35.md) · [Lean on propagation](enact/Traffic.lean) · [Lean on escape](enact/Escape.lean) · [Identical observations](REPORT-37.md)

**On a connected, finitely started network of retained construction identities, continuing positive activity plus one local rule is necessary and sufficient for every enabled ordered encounter to occur.** The local rule counts only outputs positive to one end. It gives no deadline in external time, can be vacuous at arbitrarily many points in an infinite start, and makes no choice of the next call. There is an exact criterion for when that vacuity can persist forever.

## 1 · One-sided test

Take a countable start. Items persist with their original comparison meanings. An actual positive ordered production $x\to y$ has result $[x,y]$ with additive meaning. Its two makers remain. Equality of items here is equality of terms with named start occurrences. The same ordered pair can fire again, with the same term. No other item is introduced. We need only that the result has a strictly larger natural size than the second input and that both parents precede it. Tree size verifies this even when the entire meaning space is one binary plane. At most finitely many acts precede each numbered cut. Remove any idle steps and count **actual positive acts**. This enumeration is for analysis. No clock or available activity trace is assumed.

Write $z_n$ for the output of act $n$, including repetitions. An item $u$ sees that act in the mathematical sense $B(u,z_n)=1$. Equivalently exactly one of its two makers compares positively with $u$. This need not be a physically installed wire. Omitting the finite prefix before $u$ was present makes no difference. A point is **recurrent** here if it sees infinitely many outputs. It need never be selected as a maker for that definition.

**Rule L.** While an enabled ordered pair $u\to v$ remains unserved, only finitely many productive outputs may be positive to $u$. Equivalently, if $u$ is recurrent, it must eventually have fired as first maker with every positive neighbor $v$ in the actual population.

This is a liveness promise, weaker on its face than unconditional service. Arbitrary calls invisible to $u$ do not count against it. It does not require a numerical cap, naming a returning point, seeing the target’s activity or deciding whether a wait is over at the present cut. A repeat positive to $u$ contributes again. A physical implementation of this promise would have to justify that behavior.

**Theorem.** On any such infinite stream, complete service is equivalent to L plus at least one recurrent point in each active component of the comparison graph. Components can be taken at the start. Every child attaches to both makers, and linearity prevents cross-component edges. A finite productive stream cannot give complete service from an active start in this model.

*Proof.* Suppose $u$ is recurrent and $B(u,v)=1$. Put $v_0=v$ and $v_{j+1}=[u,v_j]$. All the $v_j$ hit $u$. By L each is actually produced, recursively, after the initial $v$. The necessary events for the successive outputs are distinct by strict size growth. Now

$$B(v,v_{j+1})=1\oplus B(v,v_j).$$

Thus $v$ sees infinitely many of those very outputs. Recurrence propagates across an edge. Induct along finite paths. Applying L at each first end gives complete service. Conversely complete service itself supplies this ladder at every positive edge, hence recurrence and L. The same ladder excludes termination. [Traffic.lean](enact/Traffic.lean) proves both directions and the finite-size argument on actual output indices. The definition of `Often` deliberately makes no counting convention on distinct values.

This is one precise sense in which complementary participation can sustain itself. Under L, an unlimited supply of outputs visible to one item obliges enough actual returns to create the same condition at the next. The identity $B(v,v_{j+1})=1+B(v,v_j)$ is forced. Obliging even the first return under L is additional.

## 2 · An exact boundary for infinite starts

For a finite list $C$ of start items, give each start $a$ its signature $(B(c,a))_{c\in C}$. Call $C$ separating if the ends of every **initial positive edge** have different signatures. It may identify arbitrarily many silent pairs. No actual observer needs to assemble $C$.

**Escape theorem.** On a countable start, the following are equivalent.

1. Some finite separating list exists.
2. Every infinite stream of actual positive productions has a recurrent live point, even with identical repeated acts and arbitrary use of generated operands.

Consequently, on a connected active start, L suffices on **every** infinite productive run iff a finite separating list exists. On a disconnected start apply this per component and require continuing activity in each. A finite start always has a separating list, since one endpoint distinguishes its own positive edge.

### Why a finite list suffices

Assume every point eventually sees no more outputs.

1. After some finite cut all outputs have zero signature on $C$. Their makers have equal signatures. If that signature is nonzero, at least one maker is a noninitial item, by separation. Such a maker was born before the cut, so there are only finitely many candidates. Every production hits each of its own makers. After a further finite cut none of these candidates can be used. From then on every start used directly belongs to the zero-signature class $I$.
2. $I$ is mutually silent by separation. Let $P$ be the finite list of **all** earlier outputs through this further cut, including silent-signature ones. Items in $I$ with equal comparison rows on $P$ agree on every later output. Indeed they agree on every directly usable start by silence and on earlier outputs by definition. Induction over actual production gives the claim.
3. Choose one representative for each row on $P$ realized in $I$. This is a finite family even for infinite $I$. Wait in the proof until it and $P$ see no further outputs. A still later output is now silent to every member of $I$ and $P$. By linearity it is silent to its own makers, a contradiction.

The finite list need not itself keep seeing the process. The second finite cut and the representative argument matter. This proof does not assume finite rank, bounded degree or that all possible generated sums were executed.

### Why it is necessary

If no finite list separates, exhaust the start by increasing finite lists. At step $n$ choose a positive **initial** edge whose two signatures on the $n$th list agree. Its sum is silent to that list. Every fixed start is eventually silent to every subsequent output. So is every generated item by finite ancestry. Include both endpoints of one chosen initial edge from the outset and append each selected edge’s endpoints to all later lists. This leaves the chosen edge unserved, and ensures no repeat is needed. L holds vacuously. [Escape.lean](enact/Escape.lean) proves the equivalence for an exhaustive sequence of finite lists. Avoiding repeats is the refining construction just given. The direction from a finite list needs no countability.

### Sharp controls

* A single plane with starts 1, 2 suffices for indefinite starvation despite positive activity. Fire only $1\to2$ repeatedly. Every receipt yields 3. Both starts see every output, yet the reverse never fires. Thus L is a real constraint. If repetitions are barred, keep the first maker fixed and replace the second by the last output. All terms are new and the reverse is still missing.
* A ray with start indices $0,1,\dots$ and nearest-neighbor comparison admits the calls $(4j+2,4j+3)$ for every $j\ge0$. Their output supports on the start are exactly the disjoint intervals $[4j+1,4j+4]$. Every start sees at most one act. Even the **same bound one** holds for generated items, since future supports are disjoint from both parents. Edge $(0,1)$ never fires. A maximum of zero over all start observations is impossible for an initial positive call. No finite start admits this escape.
* On an $n$-vertex path the minimum list size is $\lceil(n-1)/4\rceil$. One point distinguishes at most the four consecutive edges bordering its two neighbors. Group the edges in successive fours, choosing the point two steps from the left endpoint, moved to the last vertex for a final single edge. On a clique it is $n-1$, since all omitted vertices have identical signatures and every distinct pair hits. On a star with at least two vertices it is one, the center. [Exact enumeration](evidence/traffic.txt) checks these through eleven vertices.
* Infinite rank alone is inconclusive. Take starts $c,a_i,b_i$ with only edges $c$–$a_i$ and $a_i$–$b_i$. The single probe $c$ separates all edges, although the subtable on the $a_i,b_i$ contains arbitrarily many independent planes. On the full nonzero separated profile roster of finite rank $r$, exactly $r$ probes are needed. If they fail to span, take a nonzero invisible $z$ and $x$ hitting $z$. The endpoints $x,x+z$ hit and have identical signatures. A basis suffices.

## 3 · Delay and universal quantifiers

There is no fixed finite bypass bound even for a **complete** serial run on the two starts. When a term $u$ is born with $p$ existing neighbors, none of its $p$ outgoing pairs has fired. Each of their first firings is visible to $u$. At least one waits past $p-1$ visible acts, sharp for this group by serving them consecutively. The ladder proof implies unbounded multiplicities of all three meanings on complete two-start runs, so these lower bounds are unbounded. This rules out a single numerical cap across the growing network. It is compatible with a bound for one specified obligation at one specified cut.

For a proposed transition law the quantifier is **every admitted maximal continuation**. A terminating continuation with an unpaid obligation is a failure. On any reachable pending state, consider just transitions that keep the same obligation unpaid. Universal service is equivalent to no terminal failure and well-foundedness of that avoidance relation (in the forward direction, with the usual path-choice principle). A particular paid path proves reachability only.

* For $k$ reachable pending states in a finite system the exact obstruction is a reachable avoiding cycle or an unpaid terminal. Otherwise at most $k-1$ skipping transitions can precede payment. A chain of $k$ pending states followed by payment attains it. A single pending state with a skip loop and an available pay exit is already a counterexample to existential reasoning.
* Infinitely many states can avoid forever without a cycle, by advancing from $n$ to $n+1$ with a pay exit everywhere. Conversely, an infinitely branching choice of an arbitrary finite delay followed by forced countdown gives service on every branch without any common finite deadline. Under finite branching, the per-cut deadline is the older [EveryRun.deadline](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/EveryRun.lean).
* Positive probability at every step is also insufficient. Repeated independent choices with fixed probability strictly between zero and one allow an avoiding branch of probability zero. Even almost-sure service fails for positive summable hazards, for example $1/(n+2)^2$ at $n\ge0$. The avoiding probability tends to $1/2$ by telescoping. Neither probability assignment follows from comparison.

For a finite roster of obligations that can be disabled before firing, these tests must continue tracking the original debt after disabling if the demand is “ever enabled implies eventually served”. Weak fairness for continuously enabled requests alone then fails. One move can disable an unpaid edge forever. The retained positive production model avoids this loophole because all old operands and their comparison survive. Applying the theorem to changing recipients without that permanence would be invalid.
