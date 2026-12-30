# 05B · Incoming fibres, incidence width and state width

[Exact local checks](width_check.py) · [Binary contract](../blueprint-binary/REPORT-04.md) · [Earlier threshold reduction](../blueprint-binary/HARDNESS.md)

One physical input letter and a destination determine a fibre of source labels. All starts are admitted. Its **size** includes the destination itself if that letter acts by a self-loop. Each label has at most one successor per letter. The following widths use ordinary undirected treewidth.

* The **state graph** forgets directions, labels, repeated edges and loops.
* The **incidence graph** has one vertex per variable and one per nonempty row. The row is adjacent to its target and every source, with duplicates removed. Contracting rows to their targets gives the state graph.
* The **primal graph** makes all variables of each row a clique.

| Restriction at two letters and radix two | Result |
|---|---|
| Every fibre has at most two sources | All ones is feasible and least. |
| State width at most one | Polynomial exact allocation or a rejection certificate, including bidirected paths. |
| Incidence width at most one | Direct topological allocation after removing loops. |
| Fibre size at most three, state width at most two, incidence width at most three, primal width at most eight, simultaneously | The exact coordinate, total and packed-bit threshold problems remain NP-complete. |
| Grouped modular layout in §3 | Fibre size at most three, state and incidence widths at most three and primal width at most eleven. The quantitative gap of any such construction transfers with the explicit overhead below. |

The first bound follows by inspection. An incidence forest cannot support a directed cycle visiting at least two distinct states. Its distinct target rows and source variables would give an alternating cycle. Process targets in topological order, replacing $2c_i$ by $c_i$ when the row includes its own target, and take the largest rounded requirement or one. This also bounds the bit complexity since every row uses sums of already computed integers. The general incidence-width-two case is left open here. A bound on the incidence width by an unspecified constant does not suffice for exact optimization unless P = NP.

## 1. Exact allocation on paths and cycles

A stronger tractable class permits each **transient** strongly connected component to have undirected maximum internal degree at most two. Tight sinks can have arbitrary size. Use the [binary component test and primitive ray](../blueprint-binary/ALLOCATION.md) and process components in physical order with incoming demands from predecessors fixed to their exact minima. Necessity follows by monotonicity. Sufficiency follows because no component needs an input from one still to be processed.

For a transient component of size $s$, let $l$ be the local least real allocation including the fixed external terms. Let $G$ take the largest internal incoming half-sum at each target, counting zero for an absent fibre. The least unit-slack vector $v=\mathbf1+G(v)$ exists by report 04B. Choose a maximizing row at each target, giving $v=\mathbf1+Pv$. Then
$$
\lceil l\rceil\ \le\ c^*\ \le\ \lfloor l+v\rfloor,
\qquad \sum_i v_i\le s(4s^2+2).
$$
Indeed the unit slack covers the downward rounding at each target while rounding the sources down can only help. The fixed external terms enter once through $l$.

To prove the estimate, interpret the column $j$ of $P$ as a walk from $j$ with missing probability sent to a cemetery. Every transition has probability at most $1/2$, including when both letters have the same successor, since only one incoming letter is selected at that target. At least one site $z$ has deficit at least $1/2$, or the whole component would be tight. A singleton immediately satisfies the estimate. In a path component every adjacent edge must occur in both directions by strong connectivity. Dominate the walk by the simple symmetric walk with probability $1/2$ of staying put at an endpoint instead of stepping outside. In a cycle component choose a direction in which every forward edge exists. If an edge exists in only one direction, the reverse path completing its directed cycle has to use the whole complementary arc. Otherwise either orientation works. At each vertex give probability $1/2$ to the forward step and $1/2$ to the other actual internal successor if distinct, or to staying if absent. This walk dominates every selected column.

In either dominating walk the expected time to reach $z$ is at most $2s^2$. On a path, before hitting $z$, number the current side from the outer endpoint toward $z$ starting at zero. On a cycle cut at $z$, numbering the two copies of $z$ by 0 and $s$ in forward order. Before hitting $z$, the squared coordinate has conditional drift at least $1/2$ (symmetric steps give one). Stop at the earlier of hitting and time $t$, sum the drift bound and let $t$ increase. The stopped square is bounded by $s^2$. The killed walk can terminate earlier. At each visit to $z$ the next step kills with probability at least $1/2$, so its worst expected lifetime $H$ satisfies $H\le 2s^2+1+H/2$. This inequality can first be applied to truncated lifetimes. The column sums of $(I-P)^{-1}$ are the expected lifetimes including the initial instant, proving the estimate.

Initialize at $\lceil l\rceil$. Enforce each integer constraint by raising the target to at least the rounded requirement, retaining one as a floor. Every strict round raises the total by at least one and never overshoots the integer minimum. At most $s(4s^2+2)$ strict rounds suffice. Rational LP and the global finite witness bound from [03B](../blueprint-cyclic/INTEGER.md) give polynomial bit complexity. This algorithm uses no probabilistic hardware. In particular a state forest has only path or singleton components, since every internal edge is bidirected and there are just two outgoing letters.

## 2. Wiring lemma for threshold reductions

These are constructions of new instances for lower bounds. Introducing a delay into a specified user controller would change its legal words. No such modification is assumed in an allocation algorithm.

Begin with a directed network with two outgoing slots per node at most, counting wires with multiplicity. A node of value $u$ requires twice $u$ to cover the incoming sum. A loop consumes one slot and reduces its inequality to $u$ covering the remaining incoming sum. A loop with one other arrival is a **delay**, and one with two is a **binary adder**. A splitter takes one arrival and can emit two copies of its rounded half. Each wire is consumed once.

### The physical alphabet and the cost of the hub

Give originals incoming letter 0. At a source with two outgoing arcs keep one direct, always keeping its loop if present. Subdivide the other through a fresh delay with incoming letter 1 and a loop on 1. It exits on 0. Every source is now deterministic on the two letters. Parallel arcs go through distinct physical sources at their final arrival. Feasible capacities project because every delay is at least its input. Every original feasible vector extends by setting each delay equal to its input. This preserves exactly the projected minima.

At the looped hub $X$, replace its sole non-loop output by a chain of **$Q$ edges**, $Q$ even and at least two. The first $Q-1$ targets are fresh loop delays receiving alternately on 1 and 0. The final target is the original splitter on 0. This already colors the hub output. For $n_0$ original non-hub nodes, the resulting non-hub count **excluding** this delay chain satisfies $N\le2n_0$. Every allocation costs at least $QX$ copies. A witness bounded by $aX$ at all original non-hub nodes costs at most $(Q+aN)X$ by the equality extension. This is the whole coloring cost. Subdivision neither changes a width bound of at least two nor creates a row with more than three arrivals. A positive return alongside the hub loop excludes radix one.

### Returning wires without a large fibre

Mirror each splitting tree with return sums. Each leaf supplies one or more designated channels via its attached subprogram. For a channel supplied by both child subtrees, create a binary adder joining their contributions and forward its single result to the designated receiver. If only one child supplies the channel, it uses that receiver directly. This construction charges the exact total per channel, as is seen by induction. The only self-loops are on receivers, adders and delays. The number of non-loop arrivals at any adder is at most two.

For a subtree entered from sender $L$ with a set $P$ of channel receivers, require a root bag containing $\{L\}\cup P$. If its first splitter is $S$ and $J$ is the set of new binary adders for shared channels, use consecutive bags
$$
 \{L,S\}\cup P,\qquad \{S\}\cup P\cup J.
$$
Attach each child's decomposition at the second bag. Its ports are $S$ and the appropriate receivers in $P\cup J$. This covers each edge, and bags containing each port remain connected. Equal boundary names are permitted, for instance the hub as both sender and receiver. A wire leaf needs just its endpoints. With a single channel the width is at most two, apart from the width of attached subprograms. The loss chain of [04A §2](../blueprint-binary/HARDNESS.md) uses the same argument on an unbalanced tree, with one wire unused at the last splitter.

For incidence bounds, represent each looped node by its row and every ordinary non-loop node by its variable. If looped nodes have only one non-loop output and non-loop nodes have at most one arrival, the incidence graph just subdivides the drawn edges. A looped node's variable lies on its outgoing wire, and a non-loop node's row on its incoming wire. Unused terminals only add leaves. Letter-1 delays also subdivide wires. This applies to §3. Section 4 gives a separate construction for two-arrival non-loop path nodes. For primal bounds replace each vertex in a state bag by itself and its distinct non-self predecessors. All our constructions have one nonempty row per target at most and at most two non-self predecessors. Each bag size grows by at most threefold. Every added predecessor meets its original occurrences along an edge bag, giving connectivity.

## 3. Correlated groups with a common final divider

Use a full balanced fanout of $F$ output wires from the hub. Group designated leaves into aligned subtrees of four. A group has at most three occurrence dividers, with unused leaves returned directly. Each occurrence divides an input $T$ by $m$ using the [04A feedback tree](../blueprint-binary/HARDNESS.md), obtaining $m$ free wires each at least $c=\lceil T/m\rceil$. Designate $\ell$ of its free wires for a common group sum. The routing order is arbitrary since every one has the same sharp lower bound. Its other free wires return directly. The group sum, with at most one additional unit, enters another such divider of modulus $M$ and all its free outputs return. Single dividers outside these groups use the same design. Assume a positive input at each installed divider. Omit any identically zero branch. This argument applies to the layout independently of the equations encoded by these integers.

1. For a divider, take $D$ the least power of two at least $m$. A looped input adder $Z$ combines the input and the sum of $D-m$ feedback leaves. Feed its output into the $D$-wire tree. If $m=1$ a direct wire suffices. Otherwise arrange the leaves as three consecutive intervals, omitting empty channels. Put feedback first, then the larger of the two nonfeedback channels, then the smaller. Ties can be broken either way. At any split at most one channel crosses both subtrees. If all three channels occur, the feedback length $D-m$ and the smaller nonfeedback length are both strictly below $D/2$. Only the root sees three channels. Write $B$ for the smaller channel's receiver, $W$ for the larger and $J$ for the new join forwarding to $W$. With external sender $L$ and root splitter $S$, use consecutive bags
$$
  \{L,Z,B,W\},\qquad \{Z,B,W,J\},\qquad \{Z,S,B,J\}.
$$
The child ports $\{S,Z,J\}$ and $\{S,B,J\}$ fit inside the last bag. Every other split has at most two receivers and one shared join, hence the ordinary bags in §2 have size at most four. When the divider uses fewer than three channels throughout, attach through $L,Z$ and the external receivers.

2. For an aligned group, use one collector $C$ for chosen wires and the optional unit, and one final adder $A$ joining direct returns and final-divider returns. Attach the group through a bag $\{L,R,C,A\}$ where $R$ receives the whole group. The four-leaf tree between $L$ and receivers $C,A$ has at most two channels per split. When both channels are shared at a split $S$ with receivers $U,V$ and joins $J_U,J_V$, keep the ordinary sender bag and replace its second bag by
$$
  \{S,U,V,J_V\},\qquad \{S,U,J_V,J_U\}.
$$
Attach both children at the last bag. Connectivity and both forwarding edges are preserved. Attach the final divider between $C$ and $A$ and the optional unit at $C$. Absent channels need no incoming wire.

3. The remaining fanout uses one return channel. State and incidence widths are at most three, and primal width is at most eleven. Every fibre has at most three sources.

The feedback lower bound follows also with the added collector. For minimum leaf value $u$, $Du\ge T+(D-m)u$, so $u\ge\lceil T/m\rceil$. Equality on all leaves is attained by taking $Z=T+(D-m)c$ and internal splitter levels $Dc/2,Dc/4,\ldots,c$. These equalities are simultaneous for every group at equal incoming leaf values.

For $g$ groups, loss depth $b$ and the list of all installed moduli (including each final divider), a conservative size bound is
$$
 n_0\le 3(F-1)+3g+2b+4\sum m.
$$
Each fanout split needs at most two joins, each group two additional joins and one unit, and the loss chain fewer than $2b$ nodes for $b>0$. A divider uses at most $2(D-1)+1\le4m$ nodes. In any equal-output witness with hub return at most $X$, each divider's $mc$ is at most $X$. Even the selected wires enter a final divider whose total return dominates their sum. Thus its feedback adder is at most $Dc\le2X$, and the splitter, partial return and collector values are at most $X$. The coloring bound of §2 applies with $a=2$.

## 4. A sharper width result for exact thresholds

The following proof only uses [04A](../blueprint-binary/HARDNESS.md) and is independent of the grouped gap construction. Its divider computes an endpoint sum. It does not supply $m$ individually routed equal wires.

### The path test

For $m\ge3$ draw a path of $m-1$ non-loop states $f_1,\ldots,f_{m-1}$. Each adjacent pair has arcs both ways. Send the incoming wire $T$ to $f_1$ and the two endpoint outputs to a looped adder $A$. Writing $f_0=T$ and $f_m=0$ for the boundary constants gives
$$
 2 f_i\ge f_{i-1}+f_{i+1}.
$$
The zero is absence of an arrival. It is never an actual state. The integer slopes $f_{i-1}-f_i$ are nondecreasing and sum to $T$. Thus $f_1\ge T-\lfloor T/m\rfloor$ and $f_{m-1}\ge\lceil T/m\rceil$. Write $T=qm+r$. Slopes $q$ repeated $m-r$ times followed by $q+1$ repeated $r$ times realize both minima and keep every internal label positive for $T>0$. Consequently
$$
  A_{\min}=T+\mathbf 1_{m\nmid T}.
$$

To exclude $Y\equiv r\pmod m$, use $m-1$ such paths with inputs $Y+j$ for $0\le j<m$ except $j=h=(-r)\bmod m$. Add each offset by a serial chain of binary adders each receiving one unit. Exactly one offset makes the input divisible when that offset is present. Hence the total returned is at least
$$
(m-1)Y+\left[\frac{m(m-1)}2-h+m-2\right]+\mathbf 1_{Y\bmod m=r}.
$$
Equality holds simultaneously for equal inputs. Unequal inputs each at least $Y$ give the same lower bound by monotonicity.

### Closing and pricing the construction

Use the variable and clause exclusions and period $P$ from 04A §4. Choose $B=2^k>P$ minimal, repeat every exclusion **$3(k+2)$ times**, and let $C_0$ sum the bracketed constants over all repetitions. Take $H$ the least power of two above $C_0+k+2$, $C=H-k-2$. Add $C-C_0$ units serially to the final return. Take $F$ the least power of two covering all path inputs and one loss wire, at least four. All remaining fanout wires return directly.

Apply §2 with $Q$ a power of two larger than $4NH$. In any feasible solution $Y=\lceil X/F\rceil$ lower-bounds every fanout wire. Write $L(Y)=\sum_{i=1}^k\lceil Y/2^i\rceil$. Counting the loss chain gives
$$
 FY\ge X\ge FY+C+\text{penalties}-(Y-L(Y)),\qquad
 Y/B-k\le Y-L(Y)\le Y/B .
$$
If satisfiable, choose an allowed integer $Y$ in $[B(H-2),B(H-1))$ by periodicity. Choosing $X=FY$ gives sufficient loss. Every partial return is at most $X$, and every path node is at most its own return, so $a=1$ suffices. If unsatisfiable, at least $3(k+2)$ penalty units apply, so $Y/B\ge H+2k+4$ and $X>FB(H+1)$. Large enough $Y$ always gives a finite witness and radix one always fails. All node counts, including $Q$, are polynomial since the primes and three-prime products have polynomial magnitude, and only $k$ loss nodes are needed for the potentially large $B$ apart from return adders.

The designated threshold is $FBH$. Total copies in a yes instance are at most $(Q+N)FB(H-1)<QFB(H-1/2)$, and in a no instance exceed $QFB(H+1)$. The separating total $QFBH$ is a power of two. This proves the packed-bit result and excludes a copy-count FPTAS unless P = NP as in 04A. Polynomial-bit membership follows from [03B](../blueprint-cyclic/INTEGER.md).

### Why the three graph bounds hold simultaneously

The uncolored state path block has a decomposition rooted at sender $L$ and receiver $R$, using consecutive bags $\{L,R,A\},\{L,A,f_1\}$ and then $\{A,f_i,f_{i+1}\}$. Offset and filler chains are serial blocks with unit leaves. Serial gluing needs only a bag containing both outer terminals and their join. The one-channel mirror of §2 gives state width at most two throughout.

For incidence, let $v_i,r_i$ be the variable and row of $f_i$, and $r_A$ the adder row. In the compressed drawing before wire subdivisions the inside path bags for successive $i=1,\ldots,m-2$ are
$$
 \{r_A,r_i,v_i,r_{i+1}\},\qquad
 \{r_A,r_i,r_{i+1},v_{i+1}\}.
$$
They cover the two crossing incidences for each adjacent pair and the rung $r_i v_i$ at every site. The endpoint variables meet $r_A$. Attach the first bag to $\{L,r_A,r_1\}$ and then $\{L,R,r_A\}$, with $L,R$ standing for the port representatives from §2. All other nodes follow the subdivision rule there. Thus incidence width is at most three. The primal bound is $3\cdot3-1=8$.
