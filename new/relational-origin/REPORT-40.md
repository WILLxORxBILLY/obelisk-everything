# 40 · One broken rotation suffices at every chain length

[Previous tree result](REPORT-38.md) · [Construction](topology/tours.py) · [Lean on cotrees](topology/Cotree.lean) · [Lean on exchanges](topology/Service.lean) · [Graph audit](evidence/top-general.txt) · [Chain audit](evidence/top-tours.txt) · [Branch survey](heads-46.tsv)

**For every $n\ge3$ the signed-chain graph has deficiency one.** There is a family of installed local exit orders with just two service orbits. At configuration 4, exchange the two destinations assigned to arrivals from 2 and 5. This joins the orbits at all lengths. Conversely a rule blind to simultaneous reversal of all signs can never give one service orbit for $n\ge3$, even with arbitrarily many split rotations.

Configuration numbers are binary words with leading zeros. The fixed repair applies to the constructed orders. A swap at these addresses need not repair somebody else's installation.

## 1 · Which topology is operational?

Take a finite connected loopless simple graph $G=(V,E)$ with at least one edge. Edges are individual reversible **moves**, not arbitrary positive comparisons between values. Darts are ordered traversals. At vertex $v$ the entire variable input is the incoming arm $a$ and the present configuration $v$. Every incidence may start. For each $v$ install a permutation $R_v$ of its neighbors. One application is

$$S(a,v)=(v,R_v(a)),\qquad S^{-1}(v,b)=(R_v^{-1}(b),v).$$

Conversely a deterministic bijection on these darts respecting incidence has this form. Any bijection means recurrence on each orbit. Requiring every directed move from every start, conditional on continued application, means one orbit. If several moves share a requested event label, visiting every dart is sufficient for every realized label. It can be stronger than necessary. For a specific label the test is that it occurs in every orbit. Unforced activation still permits doing nothing. Permitting arbitrary inverse interleavings also permits indefinite bouncing.

Let $F$ count cycles of $S$ and $k=\sum_v(c(R_v)-1)$, where $c$ counts disjoint permutation cycles including fixed points. Write $\beta=|E|-|V|+1$ and

$$\xi(G)=\min_{T\text{ spanning tree}}\#\{\text{components of }(V,E\setminus T)\text{ with an odd number of edges}\}.$$

Here a cotree need not be connected. Isolated vertices have zero edges. With $k=0$ the exits are a rotation system. On outgoing darts let $\alpha$ reverse each dart and $\rho$ send $(v,a)$ to $(v,R_v(a))$. Then $S=\rho\alpha$. Placing each vertex's arms around a disk in its cyclic order and joining opposite ends of each edge by untwisted bands makes the service cycles exactly the boundary walks. Capping each gives a closed orientable cellular embedding with $2g=\beta+1-F$. This is the finite rotation form of N. H. Xuong, *How to determine the maximum genus of a graph*, Journal of Combinatorial Theory B 26 (1979), 217–225. The proof below uses no assumption that an embedding or rotation is physically supplied.

**Three sharp conclusions.**

* Among single-cycle exits at each vertex, $\min F=1+\xi(G)$.
* Starting with any $F$, the minimum number of swaps of two destinations at the **same junction** to make one service orbit is $F-1$. Here the swaps may split local cycles.
* Among one-service-orbit wirings, $\min k=\xi(G)$. More generally $F+k\ge1+\xi(G)$ and $F+k\equiv1+\beta\pmod2$.

These count cycles and edits. They give no bound on the number of bits required to specify the initial wiring.

## 2 · Independent lower proof by local alternating forms

Work over the rationals to detect independent edge coordinates. No physical weight or field change is imposed on the binary processor. Orient an edge arbitrarily and use antisymmetric flow coordinates $z_{\alpha d}=-z_d$. Require the sum over outgoing darts at each vertex to be zero. The space $Z$ of such flows has dimension $\beta$, since the nontree coordinates are free and the tree values are forced by balancing from the leaves.

Take one cyclic exit order at each vertex and cut it anywhere to obtain a list. On $Z$ put

$$\Omega(z,w)=\tfrac12\sum_v\sum_{i<j\text{ at }v}(z_i w_j-z_j w_i).$$

Rotating a list changes nothing by the zero sums. We prove $\operatorname{rank}\Omega=\beta-F+1$ directly.

For fixed $z$ the coefficient of $w_d$ is $p_d=\sum_{i<d}z_i+z_d/2$ at the tail $v$. The form vanishes against all balanced $w$ iff $p_d-p_{\alpha d}=\lambda_v-\lambda_u$ on $d=(v,u)$. Indeed a potential telescopes, and for the converse integrate the differences on a spanning tree, then use each fundamental cycle to check the remaining edge. Set

$$f_d=p_d-\lambda_v-z_d/2.$$

The prefix sum identity including wraparound gives $f_{\rho d}=f_d+z_d$. The potential identity gives $f_{\alpha d}=f_d+z_d$. Thus $f$ is constant on cycles of $\rho\alpha$. Conversely any such $f$ gives $z_d=f_{\alpha d}-f_d=f_{\rho d}-f_d$. This flow is antisymmetric and balanced. Telescoping along each list shows $p_d=f_d-f_{\mathrm{first}(v)}+z_d/2$, giving the required potential. The only face functions giving zero flow are constants, since both reversal and rotation then preserve them and $G$ is connected. The radical has dimension $F-1$.

Now write $\operatorname{rank}\Omega=2g$. The exterior power $\Omega^g$ is nonzero on $Z$ by the alternating normal form. Each summand of $\Omega$ is a wedge of two incident edge coordinates. Some term in the expanded power therefore consists of $g$ incident pairs whose $2g$ coordinates restrict independently to $Z$. In particular these edges are distinct. Deleting them leaves a connected graph, since otherwise summing the balance law over one side of a cut gives a nontrivial relation among the deleted coordinates. Take a spanning tree of what remains. Its cotree contains these $g$ pairs and just $\beta-2g=F-1$ other edges. Each pair lies within one cotree component. Every odd component needs at least one of those other edges. This proves $\xi\le F-1$, including $g=0$.

## 3 · Attainment and exact edits

In each cotree component pair adjacent edges leaving one over iff its edge count is odd. Root a search tree, processing vertices after their children. Pair the unassigned incident edges other than the parent edge, using the parent edge for the final odd one if needed. Only the root can have a leftover. Start with a rotation on the spanning tree. Its service boundary is a single cycle by leaf insertion or [38](REPORT-38.md).

Insert each adjacent pair $va,vb$ while keeping one service cycle. Inserting an edge into two specified corners cuts the boundary at those two positions and connects crosswise via the two new darts. It splits a single cycle, or joins distinct cycles. Insert $va$ first. The two corners at $v$ on either side of the new arm now lie in different cycles. Choose a corner at $b$ and insert $vb$ at the corner of $v$ on the other cycle. This restores one boundary. Each local cyclic order remains a single cycle. Finally insert each leftover anywhere, adding at most one boundary each. The lower bound proves equality for a minimum-deficiency tree.

A swap of two destinations exchanges two successors of $S$. Different cycles join and the same cycle splits, as verified for the two cut lists in [Service.lean](topology/Service.lean). If $F>1$ some vertex receives darts of different cycles. Otherwise each vertex would have a unique color, also on all its exits by bijectivity, so adjacent colors agree. This yields the exact $F-1$ cost. Each exchange also changes the local cycle count by one. Any wiring can be converted to a rotation in $k$ swaps, so $F+k\ge1+\xi$. Parity follows from $F\equiv1+\beta$ on rotations and preservation of the parity of $F+k$ under swaps. Starting with an optimal rotation, $\xi$ successive merges attain one orbit with at most $\xi$ excess cycles and the lower bound forces equality. In fact each of these merges must split a local cycle.

[Independent enumeration](topology/audit.py) tested all 771 connected labelled simple graphs on two through five vertices, all 27,960 rotations, exact integer ranks of twice the displayed form, all spanning trees and successive merges. Up through four vertices it also tested all 2,583 unrestricted tables. Two triangles joined by a bridge have even $\beta=2$ but $\xi=2$. A parity test alone would give the wrong answer.

**Incidence convention for a larger move graph.** The same argument applies to a finite connected multigraph with a nonempty dart set and a fixed-point-free edge reversal, including loops with two named ends. Index each local order by incident ends. Parallel edges have separate coordinates. A loop contributes opposite coordinates at its two ends and its potential difference must vanish, as tested by the loop flow. It never crosses a cut. Inserting a loop uses two corners of the same vertex, allowing both ends consecutively in a single corner, which splits off a one-dart boundary. The second edge of an incident pair can still use opposite boundary cycles at their shared vertex, including two loops. Connectivity, pairing and exchange arguments are unchanged. A one-vertex bouquet starts with a disk having one boundary before any insertion. Self-inverse *single* darts and unlabeled parallel moves are different state models. The edge-free graph has no service orbit.

## 4 · The signed-chain cotree for every length

Use three meanings on a positive plane, cyclically numbered modulo three, and a fixed first slot. Encode each of $n$ positive adjacent differences by its sign. Each sign word determines the remaining slots. An internal F18 move acts on the next slot, changing it to the third meaning. It keeps the following link positive exactly when the old signs are opposite, and then interchanges them. A terminal move flips the last sign. This gives precisely the graph asked about. This model assumes the three meanings and the ordered line of slots. More general positive triples can have the invisible displacement of [39](REPORT-39.md).

For $n\ge2$ there are $2^n$ vertices, $2^{n-1}$ terminal edges and $2^{n-2}$ edges at each of $n-1$ internal positions. Therefore
$$m=(n+1)2^{n-2},\qquad\beta=(n-3)2^{n-2}+1.$$
The cases $n=1,2$ are trees. For $n\ge3$ the cycle rank is odd, so at least one odd cotree component is necessary.

**First tree.** Orient a slide $10\to01$ and the terminal flip $1\to0$. Every such move lowers the sum of the distances of the ones from the right boundary (last weight 1) by one. At each nonzero word take the leftmost available such move, treating the right boundary as a zero. This reaches zero from everywhere and gives a tree.

**Exact decomposition.** Every nontree edge preserves the prefix through the first *internal* 10. It acts strictly within the remaining suffix. In fact an oriented move which is not first has a strictly earlier 10 disjoint from its positions. That earlier 10 persists, and no preceding digit changes. Conversely all moves strictly inside the suffix qualify. Thus the edge-bearing components are indexed by fixed prefixes
$$0^a 1^b 0,\qquad a\ge0,\quad b\ge1,$$
and the component with $j=n-a-b-1$ remaining digits is a copy of the whole connected $G_j$. Words without this prefix have no cotree edges. There are $n-j-1$ prefixes for a given $j$ in range. Only $j=1,2$ give odd counts, one and three.

**Local parent change.** For every word $0^a1^b01$ with $b\ge2$, replace its chosen parent by the last-bit flip. All choices still descend, so this remains a tree. The old and new parents are

$$
0^a1^b01 \ \longrightarrow\
\begin{cases}
0^a1^{b-1}011 &\text{old},\\
0^a1^b00 &\text{new}.
\end{cases}
$$

The new tree edge removes the only edge from a one-bit cotree component. The released old edge attaches one of its now isolated vertices to suffix 11 of the two-bit component indexed by $(a,b-1)$. This adds one edge to three. The assignment is bijective onto all two-bit components, with no other changes. Exactly one edge of odd component size survives, namely
$$0^{n-3}100\quad\longleftrightarrow\quad0^{n-3}101.$$
Therefore **$\xi(G_n)=1$ for every $n\ge3$**. This is a uniform recursive decomposition into smaller signed chains. It does not extrapolate from enumerated trees.

**Fixed repair address.** Carry out the pair construction of Section 3. Insert the last edge $(4,5)$ immediately after arm 2 at vertex 4. That arm always exists as the tree descent of 4. This splits the current orbit into two. Exchange the successors for arrivals from 2 and 5 at 4. The local order at 4 now has a singleton 5 and a cycle on all other arms. All other rotations remain intact. The service period is $2m$. An excess cycle counts the second part of this one local permutation, with no extra dynamic bit required *once the table and incoming arm are supplied*.

| Links | Vertices | Edges | Paired cotree groups | Service lengths before | After |
|---:|---:|---:|---:|---:|---:|
| 3 | 8 | 8 | 0 | 8, 8 | 16 |
| 4 | 16 | 20 | 2 | 24, 16 | 40 |
| 6 | 64 | 112 | 24 | 58, 166 | 224 |
| 8 | 256 | 576 | 160 | 826, 326 | 1,152 |
| 11 | 2,048 | 6,144 | 2,048 | 6,724, 5,564 | 12,288 |
| 12 | 4,096 | 13,312 | 4,608 | 21,344, 5,280 | 26,624 |

The lengths depend on insertion choices. [Generator](topology/tours.py) checks graph equality against physical three-color moves and constructs the tours through 12, checking the cotree through 16. The order on increasing neighbor numbers alone gives six service orbits at 11. [Cotree.lean](topology/Cotree.lean) proves the descent, first-parent move, exact suffix relation, exchange addresses, parity of the edge formula and final corner identities on arbitrary words. The component counting, alternating form and embedding arguments here are written proofs.

## 5 · A second obstruction, even after permitting splits

Complementing every sign is the simultaneous transvection fixing the first active profile and exchanging the other two. It is free on vertices and for $n\ge3$ reverses no edge, since an edge changes at most two bits. Suppose an installed dart permutation commutes with complementation. If it were transitive, complementation would be the half-period translation, since any commuting map on a single cycle is a power of it.

Choose one representative of each paired vertex. Each quotient edge has a bit telling whether traversing it changes the sheet of this double cover. Its reverse has the same bit. A half-tour would project to exactly one traversal of every quotient dart, including both directions of each edge. Their bits cancel in pairs, independently of order. It therefore returns to the original sheet, contradicting half-period complementation. [Service.lean](topology/Service.lean) checks this cancellation including arbitrary permutations. The proof works for any free graph involution with no edge inverted.

Consequently a controller confined to invariant readings of the present configuration and the incoming **arm index** cannot realize the repaired tour. For every such input the complemented state gives the same reading. One distinguishing binary reading within each complement pair suffices with full adjacent-triple access. Indeed $B(u_i,u_{i+2})$ is one for two equal signs and zero for opposite signs. The $n-1$ such bits recover the word up to complementation. Compare $u_1$ with a calibrated choice of one of its two possible values to fix the remaining bit. This charges the reference and its actual access. It does not derive a preferred sign or choose the wiring. The no-go concerns the specified dart state. An additional stateful controller changes the graph.

## 6 · Installation and operation

The generator uses the partial tour during installation to choose corners. At run time one input arm at the present word addresses one fixed local output. For a known named graph with degrees $d_v$, arbitrary local rotations admit exactly $\prod_v(d_v-1)!$ configurations. Unrestricted local permutations admit $\prod_v d_v!$. The ceilings of the base-two logarithms are sharp code widths for arbitrary settings with unconstrained decoding. They are not lower bounds on a specified algorithmic setting. A direct per-arrival output index table costs $\sum_v d_v\lceil\log_2 d_v\rceil$ bits with ordered neighboring ports in place. The constructed swap can be compiled into those entries. A fully observable variable dart needs $2m$ distinct states, or $\lceil\log_2(2m)\rceil$ bits including the configuration under an unrestricted codec. A physically supplied configuration with degree $d_v$ still needs the $d_v$ incoming distinctions locally for an invertible exit. The earlier six-state price at $n=2$ is recovered.

None of these widths includes loading data, the signed decoding network, site-specific wiring, a verifier, or activation. Nothing in F18 or F19 demands that a table be installed or applied. Connecting service orbits to an actual actuated site requires a separate argument.
