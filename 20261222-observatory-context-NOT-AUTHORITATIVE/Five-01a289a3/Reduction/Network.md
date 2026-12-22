# Which differences survive a failed comparison?

The [positive-third construction](../Derivations/Cuts.md) supplies $k\ge2$ missing roles with one independent bit per pair $e$. At $s\ge2$ named sites put such states $X_v$. Recover differences from one site. Adding a common state everywhere changes no reply. Assume fixed preparations and fixed meetings on a multigraph. Parallel meetings count separately. Distance counts whole meetings.

## 1 · Three views of a binary experiment

A meeting $a=uv$ partitions the roles and reports separately for each crossing pair $e$ the bit $X_{ue}+X_{ve}$ modulo two. Let $G_e$ contain all sites and the meetings separating that pair. Let $c_e$ count components including isolates.

* Zero equations identify the endpoints of every measured edge, then every path. The kernel consists exactly of independent constant shifts per component per pair.
* Rank is $r=\sum_e(s-c_e)$. Propagate from each root along a spanning tree. Tree replies are free and each additional edge is the path sum. Thus there are $2^r$ reports. The relative target needs exactly $\sum_e(c_e-1)$ extra bits. Give one offset per extra root.
* An input parity $\langle D,X\rangle$ is determined iff every component of each $G_e$ contains an even number of marks $D_{ve}=1$. An odd count changes under its invisible shift. For even counts pair marks within components and add path replies.

This last assertion solves a statistical question. The functions $(-1)^{\langle D,X\rangle}$ form an orthogonal basis by cancellation in a differing coordinate. A menu recovers exactly $2^r$ such characters, hence they span all functions of its report. If distinct menus use fresh draws, the combined law has rank equal to the number of **distinct** admissible characters in their union. For any missing character the two laws proportional to $1\pm\epsilon(-1)^{\langle D,X\rangle}$ agree on every menu for $0<\epsilon\le1$. For the relative law use globally even demands per pair. Menus on the very same preparation instead give the combined graph before taking components. With two sites and $t$ partitions the marked role graph must have its endpoints separated by the assigned $t$-bit strings. This recovers [the colorability law](../Derivations/Eight.md).

## 2 · Loss

Minimum meeting distance is $d=\min_e\lambda(G_e)$ with $\lambda$ minimum cut size, zero if disconnected. A nonconstant coordinate of a difference changes all measured edges across its value cut. Flipping only one coordinate on one minimizing side attains equality. Thus $b$ known erasures and $t$ corruptions allow exact recovery iff $b+2t<d$. Two candidate records consistent with a received word differ in at most $b+2t$ positions. Conversely erase up to $b$ differences of a closest pair and split those left between two rival explanations when at most $2t$ remain.

**Sharp capacity.** One sweep of the complete graph on even $s\ge4$ sites supports exactly $2^{s-2}$ roles at most under any one erasure. Each role has a word of incident sides at a fixed vertex. Deleting one position must leave all words distinct or a pair becomes isolated there. For attainment append zero to all even-weight words of length $s-1$. Use side $w_i(u)+w_i(v)$ modulo two at meeting $uv$. Each pair difference has even weight $a$ between $2$ and $s-2$. Its graph is complete bipartite with parts $a,s-a$, so every edge lies on a four-cycle. For odd $s$ weight $s-1$ can occur and this proof stops.

With three roles at $s=4$ the pair graphs are the three four-cycles. Adjacent edges occur together in one cycle, opposite edges in two. Deleting two edges in a cycle adds one component. Hence one erasure preserves all 512 classes, adjacent erasures leave 256 and opposite erasures 128. [Computed counts](results.txt)
