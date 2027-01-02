# When does a local handoff force the encounter?

A narrow interface admits a complete all-size answer. The topology can force an encounter **conditional on a live handoff** even when there is no controller choosing between commands. Conversely, a connected installation with all directions available can allow the distinction to go untested forever. The result counts the handoff itself as an installation obligation.

## 1. What is being installed

Use the [Blueprint 36](../../blueprint-obligation36/REPORT-36.md) hub $A$ and $m\ge2$ mobile **handles**. The hub starts at signed $u$ and every mobile block at the same signed $v$, where the underlying charged grades compare positively. The mobile handles can refer to any fixed partition of physical residents. The null case places them all on one resident.

Define a finite loopless directed graph on the handles and $A$. Its edge $i\to j$ means an F18 request from current $i$ to current $j$ is available. Distinct handles may refer to one physical resident. The first actor is $A$. Each next actor is the **handle just addressed**, with its current value. A walk may take any available outgoing edge. Consider all maximal walks, including those that end with no available edge. In a separate variant exclude an immediate traversal back along the edge just taken. A silent turn must still transfer control if there is an available continuation. Neither rule consults hidden placement. The availability graph does not change with the values.

These assumptions specify an interface for an implication. F18 supplies the turn. It supplies neither the availability graph nor the initial activation, physical transfer of control, exclusion of stuttering or a selector. The classification includes arbitrary choices of exits. If a machine can stop voluntarily at the origin or before an available next request, its execution contract is weaker.

## 2. Universal separation collapses to a graph test

**Theorem.** For either walk convention the following are equivalent.

1. For every proper partition, every maximal walk separates the partition from the null case by a hit bit.
2. The same guarantee holds with complete touched signed replies.
3. Every maximal walk visits every handle.
4. Every maximal walk starts with a simple path of $m$ edges through the entire installation.

When they hold, $m$ calls are sufficient and worst-case necessary.

**Proof.** The implication from 1 to 2 uses inclusion of hit bits. If a maximal walk omits a mobile handle, put all its visited mobiles on one resident, and the omitted handle on another. All addressed values and hits agree for the entire walk. If no mobile was visited, any proper partition works. This proves 2 implies 3.

Suppose a first vertex repeat occurs before all vertices have appeared. The segment between occurrences is a simple directed cycle. It has length at least three under the immediate-reversal ban, so it can be repeated even under that ban. This gives an infinite walk missing a handle. A shorter terminal path also violates 3. This proves 3 implies 4.

Write $a,x$ for the two launch grades and $y=a+x$. A first hub departure changes the addressed mobile block to $y$. The actor then moves along the simple mobile path. As long as it stays on that same block, its grade stays $y$ and all mobile comparisons are self-silent. The first request to another block sees $B(y,x)=1$, using $B(a,x)=1$ and self-silence. In the null case this is still $B(y,y)=0$. Thus 4 implies 1. Along any such path an installation with only the last mobile in a different block agrees until precisely the final required call. This lower bound even allows full touched signed values.

The argument eliminates an apparent need to search the Bell number of possible installations and all their signed trajectories. For each mobile, delete it as a visit candidate and test for a reachable cycle or an **original** terminal in the remaining relay graph. A vertex newly stranded by deletion does not count as a terminal. Under the reversal ban the relay graph remembers the incoming directed edge, with a distinct launch state. This takes $O(m(V'+E'))$ time and $O(V'+E')$ space with ordinary depth-first search on the resulting graph with $V'$ states and $E'$ transitions. Under the unrestricted convention these are just the original vertices and edges. The counterexample consists of a missing mobile plus a path to a terminal or a repeatable cycle.

## 3. Exact classification without a reversal ban

Every successful directed installation has one of just two forms.

* **Chain.** A directed spanning chain starts at $A$. Only the last vertex may have additional exits, to any subset of the earlier vertices.
* **Choice of cycle entry.** A directed stem starts at $A$, possibly consisting of $A$ alone. Its last vertex points to at least two different vertices on a simple directed cycle of the remaining $k\ge2$ mobiles. The cycle has no other exits. Earlier stem vertices have just the next stem edge.

To prove exhaustiveness, take any spanning simple prefix $v_0=A,\ldots,v_m$. Every vertex before the last has no edge to an earlier vertex, since a premature return allows infinite avoidance. All additional edges there are forward shortcuts. If none exists the graph is a chain.

Take the earliest branching vertex $v_i$, with shortcut to $v_j$, $j>i+1$. Follow the shortcut, then the original chain to $v_m$. Some names are missing. There must be an exit from $v_m$, and **all** exits must point to $v_{i+1}$. A different exit either revisits the path or skips $v_{i+1}$ forever by following the chain back to $v_m$ and repeating that exit. Thus $v_{i+1},\ldots,v_m$ form a directed cycle. A shortcut within this cycle allows skipping a vertex forever if the first entry is at $v_{i+1}$. Only $v_i$ can branch. Conversely the two forms plainly have spanning simple prefixes.

In particular at most one vertex can branch, and the sharp arc bound is $2m$. The number on fixed labelled handles is
$$
m!\left(2^m+\sum_{k=2}^m \frac{2^k-1-k}{k}\right).
$$
For the chain the order and final exit subset are unique. For the second form count ordered stems and oriented cycles up to rotation, then choose at least two entries. Recognition can also run in $O(V+E)$ time. Follow arbitrary exits to obtain a candidate simple prefix, reject early dead ends or repeats, and check the two forms by scanning all edges against the positions.

If the control handoff itself must be a total permutation of the handles with no other state, the only option is **one directed spanning cycle**. In the null case one lap moves the shared signed frame $(u,v,uv)$ to $(v,uv,u)$ by two effective hub contacts and $m-1$ silent mobile contacts. Three laps return the full signed frame and token. This three-lap claim is restricted to the null case. The inverse of each F18 operation on a split still needs the corresponding legal inverse route.

## 4. What bidirectional wiring changes

With both directions on every link and immediate returns allowed, there is always a failure. An isolated start is already terminal. Otherwise an adjacent pair can alternate forever, omitting another mobile. On the original hot plane the alternating pair returns with signs every six turns.

With immediate returns excluded, the exact undirected graphs are a spanning path from $A$ or a simple cycle with a possibly empty stem leading from $A$ into the cycle. Under minimum degree two only a cycle survives. The stem matters. For instance $A$ attached to just one vertex of a triangle still suffices.

Given a spanning prefix as above, an extra undirected chord $v_iv_j$ with $i+1<j<m$ allows a premature cycle at $v_j$. All chords must meet $v_m$. Two such chords at positions $i<j<m-1$ permit the walk to reach $v_i$, jump to $v_m$, turn to $v_j$, and follow the reverse path back to $v_i$. This cycle misses $v_{m-1}$. Hence there is at most one chord, which gives exactly the stated forms. There are $m!+(m-1)m!/2$ graphs, with a factor of two for the choice of cycle orientation.

For the two-mobile case, the bidirectional triangle under the ban gives $A\to L\to R$ or $A\to R\to L$. Without the ban even that triangle fails. A **directed** triangle or chain instead succeeds with no ban and no outgoing choice before the exposing call.

## 5. The resource hidden by the word “recipient”

On a null trajectory every mobile during the simple path has exactly the same current signed value. In fact the entire shared physical value configuration stays fixed during the $m-1$ mobile contacts. If a controller sees only those values, an already issued silent move cannot advance it to the next distinct command. In a deterministic implementation of this simple path, at least $m-1$ different command-generating conditions must occur during these contacts since their target handles differ. A procedure with no retained index and no route-dependent input cannot do this for $m\ge3$. Even allowing arbitrary outputs at each revisit does not force progress if the same permitted target can be chosen repeatedly. If a route is ruled out by which handle was just reached, that incoming handle or equivalent physical wiring already carries information.

One way to pay is a token on $m+1$ installed addressing sites for a directed ring and $m+1$ links, with autonomous transfer still conditional on actual activation. A packed position has $\lceil\log_2(m+1)\rceil$ bits plus its route decoder. This is an upper bound, separate from storing or regenerating the actual operands. In a symmetric installation forbidding a return also needs access to the incoming edge or equivalent exclusion. A positive-only propagation fails as soon as $m=3$ on the chain. Take blocks $\{1,2\},\{3\}$. The first mobile hop is silent in both cases. Stopping there leaves the split unseen. This is why the theorem explicitly requires silent continuation.

## 6. Exact reversible reader cost

Follow the simple path. Discard its constant first positive bit. Every one of the $2^{m-1}$ remaining hit words is attainable by a fixed placement. To generate a zero, place the next handle in the preceding block. To generate a one, place it in a fresh block. The moving grade is always $a$ or $y$, since contact with a fresh $x$ exchanges these two possibilities. This constructs the placement in advance. A split is present exactly when the hit word contains a one.

All $m-1$ individual coordinates are therefore necessary if the only retained data are a subset of the hits. An irreversible OR fold can instead keep a single flag. For a one-pass detector that sees only the successive bits and has an injective update for each fixed bit at each fixed time, the exact number of internal states is **$m$**, even with free knowledge of position. Take $n=m-1$ and the $n+1$ words $0^i1^{n-i}$. If two with $i<j$ ended at the same state, strip the common trailing ones by injectivity. At time $j$ a positive prefix would now coincide with an all-zero prefix. Appending zeros would give the same verdict, impossible. [Detector.lean](Detector.lean) checks this lower bound even with injectivity required only on positive updates. Counting positives modulo $m$ attains the bound. This detector is updated by permutations conditional on a presented bit. It cannot recover the whole hit history by itself. Input replay or recomputation from the inverse physical contacts is required.

For each operation the parity $B(u,T_u v)=B(u,v)$ survives the turn. Applying the signed inverse in reverse order therefore regenerates the true hits for undoing the counter on a fixed known route. The inverse channel, enough itinerary information for replay, and a copy of the final verdict if it must survive are additional costs. A fixed simple prefix uses one positive production for the hub, $m$ forward turns, $m$ observed comparisons including the constant launch, and $m$ inverse turns plus any requested inverse comparisons. A variable legal route needs its actual entry choice retained or reconstructible for undo. The theorem supplies no inverse wiring.

## 7. Replays

* [check.py](check.py) builds 203 fixed six-mobile installations per bank in [RelayE.obl](native/RelayE.obl) and [RelayU.obl](native/RelayU.obl). Each case executes six actual grade turns and six inverse turns. The pinned interpreter computes 32 hit words per bank and checks all restorations using two independent grades. The host emits the current operand names for each installation. No lookup of the hidden partition is available to the hit decoder. Boolean OR uses native other and change. Native covers, force and derive are tested with 20 individually inverted judgments. The four Swift Core calls find the opening collision, repair it using the five measured hits and execute the resulting decoder. See [Core evidence](evidence/core.json), [native evidence](evidence/native.json) and [log](check.log).
* [relay.rs](relay.rs) independently compares the graph forms to an avoidance search over all directed graphs for $m=2,3,4$ and undirected graphs through $m=5$. At $m=4$, the 494 passing directed graphs out of 1,048,576 coincide exactly with the classified family. It also runs the signed path, counter and undo on all 26,441 partitions for $2\le m\le9$ per bank with four launch sign choices. See [Rust log](rust.log).
* With the historical OBL and FINITE environment variables set, run the following from this folder.

~~~sh
python3 -B check.py
rustc --edition=2021 -O -C overflow-checks=yes relay.rs -o /tmp/relay37
/tmp/relay37
lean Detector.lean
~~~

The graph normal forms and hardware arguments are written proofs. The native programs are straight-line data paths. Neither the host nor a mathematical walk is evidence of self-issued physical transfer.
