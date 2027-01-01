# 82 · When can a permitted connection become a positive one?

[Origin 80–81](RESIDUAL.md) · [Compiler](REPORT-83.md) · [Path and packed gate](REPORT-84.md) · [Source ledger](CONTACT.md) · [Experiment](contact.html)

A fixed graph of contacts can acquire **new positive working relationships** by the bare turn. It need not begin with a connected set of positive permitted pairs. There is a complete characterization, including for menus where the first available contacts are sparse. Under the same hypotheses, no word can create permission across a missing boundary.

## Two kinds of edge

Take n supplied roles with current grades $v_i$ in the alternating binary space. Write $G_{ij}=B(v_i,v_j)$. A second simple graph D gives the pairs on which either direction of the current F18 turn is permitted. A call $i\to j$ writes $v_j+G_{ij}v_i$ into j. A miss is stationary. Only the displayed roles can be used. The unsigned update is its own inverse. Signs are immaterial here except for the explicit replay.

A permitted edge is **live** if its ends currently compare positively. Operational availability in this theorem means the possibility of reaching a cut at which that very pair can give a positive hit. This does not identify either endpoint with an unaltered original value. Nor does it compel a call. A graph of grantable pair operations and the capacity to invoke a sequence are supplied under F12. Calling a reader at the wrong physical source need not implement the declared graph.

[Continuation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d38eda279c3640ef6e23567fee118f00a62fa43/new/continuation/Proof.md) establishes the unrestricted comparison update and complete-menu component result. Here unrestricted contacts would beg the question. Under a permitted write and $k\ne j$,

$$G'_{jk}=G_{jk}\oplus G_{ij}G_{ik}.$$

In particular the acting edge retains its own comparison. Other incident comparisons may rise or fall.

## The double connectivity test

Start with singleton blocks. Repeatedly merge two blocks U,V if

* some edge of D goes between them, and
* some edge of the **initial** G goes between them.

These two edges can be entirely different. The second condition says the spans of the two blocks are not orthogonal. Stop when no merge is possible. Call the partition P. Equivalently P is the finest partition in which every two distinct blocks have either no permission or orthogonal spans. Indeed every allowed merge stays inside any such partition, so the terminal partition is independent of order. This combinatorial rule is often called two-graph jigsaw percolation. The substantive point here is its equivalence to reversible contact dynamics with no extra rows.

**Theorem.** An allowed edge can ever be live iff its ends belong to a single block of P. More strongly, a prescribed set of edges forming a forest can be made live **simultaneously** iff each is permitted and internal to P. The minimum number of components of the live graph is exactly $|P|$. At all reachable states the partition computed anew is identical.

**Necessity.** Within a block, writes are invertible changes of generating list and preserve the span, even when the list is dependent. A first effective crossing between terminal blocks is impossible. It would have both permission and nonorthogonal spans. Thus all reachable positive permitted edges are internal. The same argument from any reachable cut gives equality of partitions, using inverse reachability. Equivalently the terminal partition for the start is stable from the later cut, and vice versa.

**Local construction.** Suppose a tree of permitted contacts is live. Root a branch at y under x. We can add x into y and preserve all tree edges at completion, using only that branch and its incoming edge. For each child z of y with $B(x,z)=1$, recursively add the old y into z before the last $x\to y$. The recursions affect disjoint child subtrees. The reason is

$$ B(y+x,\ z+B(x,z)y)=1+B(x,z)+B(x,z)=1.$$

Here both incident tree edges had value one. When the old answer $B(x,z)$ is zero the child stays fixed. The parent edge also stays positive. The recursion runs from the leaves upward and uses at most one write per vertex of the branch. It promises the tree at completed boundaries, with no promise about all other comparisons.

For a fixed exterior functional f, if a vertex with $f=1$ exists in the tree, a specified vertex can be made positive to f while keeping the tree. Follow the tree path from the first vertex to the specified one. When the next vertex is cold use the preceding construction to feed it from the hot predecessor. At a path step the earlier part of the path is untouched. On a tree of size k this costs at most $(k-1)+(k-2)+\cdots+1$ positive writes. These choices describe a witness given the initial table. Costs of finding or issuing the word are separate.

**Sufficiency.** Maintain a live tree on every merged block. At a merge choose an allowed bridge $uv$ and a currently positive pair $xy$ between the same blocks, with $x,u$ on the first side. Such a pair exists because each internal span was preserved. Transport the functional $B(-,y)$ to u and then $B(u,-)$ to v. This makes the bridge live without losing either tree. Add the bridge. The procedure specializes to singleton blocks without exceptions.

To realize an arbitrary desired spanning tree, insert one of its missing edges $xy$. On the old tree path from x to y the first neighbor already hits x. Propagate $B(x,-)$ from that neighbor to y with all preparations directed away from x. This fixes x and keeps the tree. Drop an undesired edge from the created cycle. Repeating increases the overlap. A requested forest extends to such a spanning tree. Extra edges may also be live. No claim that every cyclic constraint is feasible follows. ∎

A size-only upper bound for initial assembly is $\binom n3$ positive writes. Joining trees of sizes a,b costs at most $\binom a2+\binom b2\le\binom{a+b}3-\binom a3-\binom b3$. Sum over merges. A subsequent tree conversion costs at most $(n-1)\binom n2$. These are sufficient counts, not optimum claims.

## The minimum universal permission structure

**Theorem.** For $n\ge2$, every connected comparison table admits a connected live spanning tree on D iff the graph of **missing** contacts $\overline D$ is disconnected. Equivalently there exists a nontrivial bipartition with every cross contact permitted.

If the missing graph is connected, put G equal to one of its spanning trees. All permitted calls are misses forever. The table is realized by taking the indicated alternating matrix on a generating list and passing to the radical quotient. No nonsingularity, prescribed fixed rank or distinctness of all profiles is assumed in the universal quantifier. For the converse, take a spanning cut of permissions. Connected G has an edge across that cut. Its ends merge and the mixed block now has an allowed edge to every remaining vertex. By connectivity of G the block can grow until it fills the roster.

Consequences are exact.

* Inclusion-minimal universal menus are the complete bipartite graphs on two nonempty parts. The minimum number of permitted pairs is $n-1$, attained by a star. At four roles the four-cycle succeeds without any universal vertex. A previous conjecture that a hub was necessary fails on exactly this example at the first possible size.
* Connectivity of both graphs separately does not suffice. On four vertices let D be the path 01,12,23. Its complement 02,03,13 is also a path. With that comparison table no permission is live. Both matrices have rank four. Three vertices cannot have two disjoint connected graphs. With two on a three-vertex path, a single working edge suffices to get started **if G is connected**.
* Any disconnected permission graph forbids full service regardless of G. With D complete, P is just the ordinary comparison component partition. At the other extreme, no choice of D can connect orthogonal comparison components by these operations.

**No table-dependent selector is necessary for eventual visits given a complete supplied list.** Enumerate permitted words through the assembly and one-edge exposure bound. For each word run it, try each directed contact followed by its inverse, then undo the word. Each reachable positive contact occurs at least once under that list, for every starting table. The enumeration can be enormous. It requires a supplied order of attempted contacts and actual continuation. This does not give an autonomous initiation rule or a single common cut for unknown inputs. No unconditional fixed list can end with a given edge positive on all connected tables when $n\ge3$. Each call permutes the finite connected tables by the reversible update, and some connected tables omit that edge.

## Six positive writes on the original eight

![The common opening on two actual eight-role banks](evidence/ct-line.svg)

Take [the two initial banks of 73](REPORT-73.md) **before** any junction opens. Grant only adjacent pairs in original slot order 0 through 7, bidirectionally. This is a deliberately sparse test menu. The two rank-eight tables begin with different live adjacencies. The following common word makes all seven neighbors positive on both at the same cut.

$$0\to1,\quad 2\to3,\quad 4\to5,\quad 5\to4,\quad 6\to5,\quad 5\to4.$$

All six requests hit on both preparations. The individual shortest lengths are 5 on E and 2 on U. The shortest common length is **6**. [Breadth-first search](contact/install.py) on the ordered pair of tables under all fourteen calls proves minimality, allowing stationary misses. The table determines all later guards, so merging equal table pairs loses no shorter solution. [LineE](contact/LineE.obl) and [LineU](contact/LineU.obl) check the opening and restoration. Right inverse commands in reverse order return the original signed bank. The calculation neither reinstates a lost original operand during the excursion nor grants a ninth occupation.

[Enumeration](contact/network.py) classifies the exact reachable orbits for every pair of tables and menus through five roles. At five, 1,048,576 input pairs form 128,033 orbits across the menus. Exactly 296 of 1,024 menus are universal, precisely the number with disconnected complements. [Output](evidence/ct-net.txt). The general proof does not depend on enumeration.
