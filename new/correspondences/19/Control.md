# Who selects the next turn?

Correspondences 19 • Theorem and protocol • [Second construction on one ring](Ring.md) • [Source ledger](Ledger.md)

## Exact separation

In the single-target model of [18](../18/Feedback.md), remove the issued word. Install a stationary menu. At any configuration **any** productive arm may occur, with no rule priority. An arm is productive iff the resulting tuple differs. Decode from states, allowing stuttering. Require correctness on every maximal productive path. In particular a contract requiring completion cannot ignore an infinite path stuck between program boundaries. The semantics speaks of possible sequences. A maximal path is infinite or ends with no productive arm. It does not assert that nature takes a maximal path.

* **Zero extra predicates.** At any nonterminal start there is an infinite productive path visiting just two configurations, even with arbitrarily many prepared roles, extra history, constants and directed cycles. No decoder can guarantee a task visiting three distinct decoded states in order on every such path.
* **One extra binary predicate per arm.** A single directed cycle suffices for indefinitely iterated programmable reversible Boolean circuits. On a directed network with feedback, a fixed finite contact alphabet simulates every binary deterministic Turing transition table. At each reachable nonterminal configuration exactly one arm is productive. No round index, external choice among enabled actions or fairness among productive actions enters either construction. The finite network problem of reaching quiescence is PSPACE-complete even under this uniqueness promise. For a periodic infinite tape with a finite initial disturbance it is undecidable.
* **Occurrence remains independent.** If permission to stop or to keep attempting misses forever is retained, neither system guarantees progress. At every successful execution prefix the same data admit a stopped continuation under such semantics. No finite closed instance supports arbitrarily much independent storage. No supplied contact table establishes physical provenance.

### Lower bound

Work over the binary alternating comparison form $B$. An elementary attempt replaces $x$ by $T_a x=x+B(a,x)a$ with $a$ installed or taken from an unchanged neighbor. As $B(a,a)=0$, a hit remains a hit and the identical attempt undoes it. Repeat the first productive attempt forever. Even the graph of all productive moves is undirected. Unique productivity would force each active component to be one edge. The argument applies to the whole tuple including any proposed internal clock. For general finite reversible total attempts, repeatedly applying one mover still cycles through its nontrivial orbit, freezing all roles outside its support. The two-state conclusion specifically needs involutions. A fixed composite permutation could itself be a computer. Atomic selection of that entire word would change the elementary model.

### Upper-bound interface

An installed arm has one target and fixed displacement $a$. It turns by $a$ only if $B(w,x)=g$, $g\in\{0,1\}$, with $w$ a constant or one permitted incoming profile. The hit condition remains. A single atomic sample and commit and the stationary incidence relation are supplied. This counts **independent tests in the enabling condition**, not primitive calls, energy, or information in an installed apparatus. The two bounds are sharp within this hierarchy. The extra test can veto one direction of a hit. Positivity alone cannot.

Use tags in disjoint colour classes with $B(u,v)=[u\ne v]$ within each class. An arrow $u\to v$ in the same class uses $a=u+v$. On a legal local tag $x$, $B(a,x)=[u\ne x]\oplus[v\ne x]$, hence exactly the two endpoints hit and the turn interchanges them. A local arrow tests $B(v,x)=1$. For a cross arrow arrange $B(w,u)$ to be the desired test bit and $B(w,v)=1-g$ for **all** permitted witness states. This last condition is essential when the witness subsequently changes. In both cases firing out of the destination is impossible.

There is also a branch-free value expression. Put $D_b(z)=\mathrm{other}(T_b z,z)=B(b,z)b$. The local arm is $T_{D_a(D_v(x))}x$. A cross arm uses $s=D_a(D_c(D_w(x)))$, then $T_s x$ for $g=1$ or $T_{a+s}x$ for $g=0$. Here $B(c,w)=B(c,a)=1$. With independent comparison rows take $c$ equal to the sum of the ambient duals of every witness-colour tag plus the dual of $u$. Witness and target colours differ. Thus three or four `turn` evaluations suffice with sharing, plus two or three `other` evaluations and possibly one complement, given installed $a,c$. These intermediate arithmetic values need not all carry unit charge. [Valve.obl](Valve.obl) gives a six-port quotient test. The expression computes the selected value using existing words. Its atomic use in a persistent network is an operational contract beyond a finite expression.

## A universal asynchronous switch

A station stores one bit. A token arriving on input $j$ makes the station apply a fixed table $(b,j)\mapsto(b',i)$ or $(b',\mathrm{halt})$. The outgoing edge is selected by $i$. At most five ports each way. Tables may vary by station. No token address is sent along a wire. The identity of the active wire carries control.

Each abstract directed edge from port $i$ to input $j$ is subdivided

$$T\longrightarrow O_i\longrightarrow Y\longrightarrow T.$$

The two private relay stations use bit zero and forward from input 0 to output 0. Each of the three links has two private four-state roles $B_j,A$, where $j$ here is the **receiving port of that link**. This makes all communication directional even in a graph with parallel arcs, self loops or reciprocal instructions. The feedback permissions below are real additional links. This graph is more than a single ring.

Station tags are idle $S_b$, sending $M_{b,i}$, stopped $F_b$, and $I_{b,j},U_{b,j},V_{b,j},Z_{b,j}$. Hold the bit unless the table writes it. A relay uses the corresponding seven tags at port and bit zero. Each acknowledgement role has tags $0,+,1,-$. The following table gives the **whole productive sequence** on one link. Rows describe fixed installed arms, with all tests live at once. A dash in the test column denotes the local orientation test.

| Act | Role and change | Enabling witness at source |
|---:|---|---|
|1|receiver S → I on j|predecessor sending on this link|
|2|receiver I → U|—|
|3|B 0 → +|receiver U on j|
|4|B + → 1|—|
|5|A 0 → +|B at 1|
|6|A + → 1|—|
|7|sender M → S|A at 1|
|8|receiver U → V|predecessor no longer sending|
|9|B 1 → −|receiver V on j|
|10|B − → 0|—|
|11|A 1 → −|B at 0|
|12|A − → 0|—|
|13|receiver V → Z|A at 0|
|14|receiver Z → M or F|—, one arrow for the table entry|

**Exact cross matrix.** Use the within-colour clique above. For each distinct pair of colours below set the indicated entries to one, all others to zero, and reflect by symmetry. These are equations for pairings, not separate comparators.

1. On the cyclic colour pairs $T,O_i$ then $O_i,Y$ then $Y,T$, with predecessor first, the S column tests M on the correct output ($i$ for T, the only output otherwise). The U column tests any M. V is constant one. The other columns vanish.
2. $B_j$ against a station has ones at $(0,U_j),(1,V_j)$. A against a station has ones at $(1,M),(0,V)$ across all indices. A against $B_j$ has ones at $(0,1),(1,0)$.
3. The only zero-polarity test in the table is act 8. Its destination V has constant one against the predecessor. For every positive cross test the destination has constant zero against its witness. In particular V against A and V against a predecessor are distinct colour pairs.

**Proof.** Start with one M, all others S and all private roles zero. Only the selected output sees the first hit. After I the receiver cannot accept a second message. Only the matching $B_j$ sees U. M cannot clear until A reaches 1 and U cannot advance while M remains. After clearing, V waits for both returns. Until Z, no new M exists. Idle receivers elsewhere see no matching M, idle acknowledgement roles see neither a matching U nor a raised B, and incoming arms at every destination are disabled by the reverse tests. This proves uniqueness row by row, including at the origin of the next send. At act 14 the new sender has exactly the updated bit and chosen port, or F admits no further productive action. All four-state roles have returned to zero. Induction proves the simulation for any number of moves, also on a locally finite infinite graph from this initialization. One routed edge takes **42 productive contacts**, two private stations and six private acknowledgement roles. With $v$ original stations and $e$ edges there are $v+8e$ roles and $O(v+e)$ arms. No divergent unobserved housekeeping path is possible. Waiting time and the cost of trying misses have no bound. A serial exhaustive scan on a finite installation costs $O(v+e)$ arm evaluations per productive contact. The simulator maintains the changed role and its bounded list of dependents after an initial scan. That queue is an audit optimization. It never chooses between two legal successors.

## Compiling a controller, including the branch

Let the tape be binary and $n\ge1$ the number of nonhalting control states. Use $h=\max(1,\lceil\log_2 n\rceil)$, $m=2^h$. Each tape square contains the following finite network. A path through the network represents the control state. No runtime oracle supplies a row number.

1. Enter leaf $q$ of a binary merge tree of height $h$. Each internal node remembers the child side in its bit and sends upward. At the root, read the square's symbol $a$ at a separate bit station. Its two output wires carry the symbol back down. An internal node returns down its saved side, preserving the symbol channel. Thus exactly row $r=2q+a$ receives the token. This uses two ascending inputs, two descending inputs, one ascending output and four descending outputs.
2. The row's first input sends into leaf $r$ of a second tree of height $h+1$ on the channel for its specified write bit. Merge upward preserving that channel and memorizing each side. The symbol station writes the requested bit and replies. Descend by the saved sides to the **same row's second input**. Here four ascending inputs and one returning input suffice. No other symbol changes. A later traversal overwrites every side bit it will use before reading it. There is no need to erase the remaining bits to initialize a new step.
3. The row halts there or sends to the specified neighbor's control entry $q'$. Combine incoming alternatives to each such entry by a balanced binary merger with one output per internal node. Use a single initial sender into entry zero. Absent or padded leaves need no edge. Ports with no reachable destination are never selected. The construction works modulo any positive tape length, or over the integers. A halt after a write ignores further head movement by convention.

This proves the step invariant by induction. From an incoming edge with $l$ merger nodes, the first row visit takes $l+2h+2$ abstract edges and its write and return take $2h+4$. Thus one step takes $42(l+4h+6)$ contacts. For moves left and right, $l\le\lceil\log_2(4n+1)\rceil$ even counting the start. Each square and the mergers feeding it take $O(n)$ roles. At most a constant multiple of $\log(n+1)$ contacts per step suffices. In bounded degree any general distributor needing to distinguish $n$ reachable row destinations from one fixed origin by paths has worst depth at least $\log_5 n$ up to an additive constant by counting vertices. That restricted argument is not a lower bound for arbitrary distributed encodings.

Fixing a universal binary machine yields a fixed repeated cell wiring and finite input perturbation, with a start port at the origin. The ordinary reduction from larger alphabets uses fixed-length bit blocks, with offset and the buffered symbol in finite control. A periodic background can include an unused start connection at every cell, only one initially emitting. Infinite blank storage is an explicit idealization. A finite cyclic tape agrees until wraparound aliases two required squares. No new station is generated by a turn.

### How hard is sustained activity to certify?

On an explicitly listed finite network with $N$ roles, fixed finite tag count $k$, and unique productive successor on reachable nonterminal states, follow at most $k^N$ transitions. A repeated state forces continued motion. A configuration and step counter cost $O(N\log k)$ bits plus the input and scan workspace. For hardness, take a deterministic polynomial-space decider for any PSPACE language in binary tape form. Replace acceptance with halt and rejection with a perpetual two-way excursion. Allocate a cyclic tape longer than twice its polynomial excursion bound plus slack, including encoding overhead. The above fixed table compiles in polynomial time, preserves quiescence exactly, and satisfies the uniqueness promise. Reversing the two outcomes gives hardness for sustained activity too. The identical reduction from unrestricted halting on the infinite tape gives undecidability even with a fixed universal table and finitely specified initial word. This is a consequence of simulation, not a separation of standard complexity classes.

### Comparison-space certificate

[The executable construction](switches.py) uses 54 main tags, 42 relay tags and 24 acknowledgement tags. The resulting 120 by 120 alternating matrix has rank 116. Split it by choosing a paired pair $u,v$ and replacing each remaining $z$ by $z+B(z,u)v+B(z,v)u$, iterating through the orthogonal complement and keeping the residual radical. This gives 58 hyperbolic pairs and four null directions. Use 58 host pairs and the first vectors of four fresh pairs, so even the null directions have **independent ambient comparison rows**. [The bank and charge adjustment](Ring.md) also apply here. An additional common spare pair suffices. The ring and switch catalogues could even occupy orthogonal blocks of the same 263-pair bank since $168+62+2\le263$. The two exported coordinate files use separate placements. Profile space is per role. Costs for repeated storage and installed compound actors do not disappear.

No reversibility is asserted for a switch table that overwrites its bit. Indeed no finite total permutation can enter a stationary halt from a different state. The single-cycle result below answers a different, reversible, question.
