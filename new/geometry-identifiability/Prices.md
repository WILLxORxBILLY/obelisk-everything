# What an authenticated observation buys

[Main theorem](README.md) · [Growing family](Growth.md) · [Exact panels](evidence/panels.json) · [Decision laboratory](index.html)

A link carrying two actual profile identities, an answer to a question about two opaque site tokens, and a scalar length stripped of its endpoints have different prices. All minima below specify the interface. Counts exclude training, detector precision, the purchase of a roster and physical restoration unless explicitly included. No external naming capability is inferred from an internal algebra.

## A · Positive link certificates in the named register

Give the verifier the comparison law on the actual profiles, a fixed known basis size $n$, and the promise that the unknown unordered basis generates the observed closure. Legal starts are *all* such bases. Authenticate a positive site link by disclosing its two stable profile identities, both certified to be places. The numerical value on that named edge may also be given. Require the actual site set in this address space. Assume no isolated vertices.

**The sharp minimum is the edge-cover number $n-\nu(G)$**, where $\nu$ is maximum matching size. With positive heterogeneous prices the answer is minimum-weight edge cover. This is a certificate, so its provider knows the frame. Acquisition from a blind oracle is a different experiment.

*Proof.* If every place has appeared, the known size closes the roster. Its whole table follows by the supplied $B$. If a place $x$ was missed, choose a neighbor $a$ and replace $x$ by $x+a$. This column operation keeps independence. The join is positive and the reverse join with $a$ is positive, so the full generated set is unchanged. All reported edges have the same named endpoints and comparisons. Any unconstrained positive link values already reported can be copied on them. The site set has changed. This proves the exact covering criterion. Extend a maximum matching by one edge per unmatched vertex. Conversely delete redundant edges from any cover until each edge has an endpoint of degree one. The remaining components are stars, and taking one edge per component proves the lower bound. With variable costs the same necessity and sufficiency give the weighted version.

Even for **shape only** this proof costs four receipts on each of the three examples against the full fibre. Every omitted vertex has a neighbor of degree at least two. There are no triangles, so the slide adds $\deg(a)-1$ edges and loses none. Perfect matchings on the cube and ladder are 01, 23, 45, 67. On the branch take 01, 34, 56, 27. This lower bound does not apply after restricting the alternatives to exactly those three graphs. Under the complete cube locality promise the sharp two-receipt improvement is proved in the main text.

If the data give only an anonymous *positive subgraph*, test injective edge-preserving embeddings, including all authenticated noncontacts if present. For example the ladder sits in the cube by deleting the two longitudinal closing links. The branch sits in the ladder via the slot images (0, 1, 3, 2, 4, 6, 7, 5). Consequently no positive-only observation internal to the ladder can certify it against a cube without extra exclusions. A supplied *complete* list uses a stronger premise. The three unit-edge histograms have different sizes, so even counting the links would suffice with that access. An isolated unit number carries no shape information under the unit-link promise.

## B · Pair queries without profile coordinates

Supply eight distinct site tokens that can be readdressed. There is no mapping from tokens into the comparison bank and no ordering by geometric position. The hidden graph is an arbitrary relabelling of one of the three. A contact query $C_{ij}$ authenticates the full bit of adjacency, including a sound negative. A length query $D_{ij}$ authenticates the exact shortest-path distance in **unit links**, including shortcuts outside the queried subgraph. It subsumes contact. Reading an individual link does not provide a path minimum. Probes are repeatable. The objective may be just the shape or the whole numbered adjacency matrix. Determining that matrix still does not bind the tokens to actual profiles.

| Objective | Fixed contact only | Fixed distance only | Adaptive contact only | Adaptive distance only |
|---|---:|---:|---:|---:|
| Shape | **21** | **18** | **15** | **9** |
| Numbered adjacency | **27** | **24** | See recurrence | See recurrence |

Here is the exact fixed tradeoff. Each pair lists total queries $t$ and how many must be upgraded to length $l$ among them. Larger panels than the pure-contact optimum are dominated.

| Shape $(t,l)$ | Numbered adjacency $(t,l)$ |
|---|---|
| (21,0) | (27,0) |
| (20,10) | (26,8) |
| (19,12) | (25,12) |
| (18,18) | (24,15) |

For uniform positive prices $c$ per contact and $d\ge c$ per length, minimize $(t-l)c+ld$ over the corresponding column. For shape the lower envelope is $\min(21c,18d)$, with the 19-query option also attaining the tie at $d/c=7/6$. For the numbered table it is $\min(27c,9c+15d)$, crossing at $d/c=6/5$. If $d<c$ use only distances. Integer weights are not required. The data file gives one optimal panel per row as `[goal,total,length_count,length_mask,omission_mask]` with goal 0 for shape and 1 for adjacency. Bit positions enumerate $(0,1),(0,2),\ldots,(6,7)$ lexicographically, starting at zero. Unmasked pairs are contact probes.

### Proof and independent checks

1. There are 840, 10,080 and 40,320 distinct numbered tables by orbit-stabilizer. [probes.py](probes.py) also constructs them directly. The distance matrix determines its adjacency, so deduplication is sound.
2. With contacts alone, two omitted disjoint pairs can be the closing edges that turn the ladder into a cube. A family of pairwise intersecting edges on eight vertices has size at most seven. Indeed it is contained in a star or triangle. The seven-edge omission star works. A deleted vertex leaves edge totals 9 for the cube, 7 or 8 for the ladder and 4, 5 or 6 for the tree. For a numbered answer, any two adjacent omissions can instead hide the branch permutation swapping 1 and 7. Only pairs 01 and 07 change, **even among distances**. This leaves at most one omission for contact-only identification of the numbered graph. One works since no two numbered graphs differ in only one edge.
3. Closing the ladder changes distances precisely between its two end rungs, on all four cross pairs. In the cube the four-step rail closes into a four-cycle. Only the old end-to-end rail distance falls, from 3 to 1, with the same possible unit offset across rails. For any two omitted disjoint pairs, the two other edges of this four-cycle must contain a length upgrade. Either complementary matching can play this role by reassigning the end tokens. Thus the omission graph can contain no four-cycle. The certified catalogue shows at most eleven omissions. In the numbered problem the branch swap further requires that omissions form a matching.
4. Enumerate one representative per omission graph on eight vertices using the independently verified exhaustive catalogue. The support is closed under every permutation, so this loses no optimum. For each candidate first measure contact on all remaining pairs. In each resulting fibre, every two different goals require a length upgrade on some surviving pair where their distances differ. These are all the constraints. An empty constraint rejects the omission set. Remove supersets. For the remaining family $\mathcal C$ choose one constraint $A$ and compute
$$
f(\mathcal C)=1+\min_{i\in A} f(\{D\in\mathcal C:i\notin D\}),\qquad f(\varnothing)=0.
$$
Every solution pays for at least one member of $A$ and the recursion constructs a solution. The preliminary closing-edge constraints alone are used only for lower-bound pruning. The program checks the final panels a second way by projecting all trials and testing disjointness or injectivity. No lower bound relies on a heuristic choice of upgrades.

**If the three-shape promise is removed**, the full 1,242-shape fibre requires all 28 pairs in a fixed panel even for shape and even granting distances. Take $K_8$ missing 01 and 02, then remove 13 as well. Both pass the algebra and generation tests. Their distances differ only on 13. Move that pair to any omitted position by renaming. All contacts suffice. [Check](growth.py).

### Adaptive proof

For the finite set $P$ of currently possible numbered trials and residual budget $b$, a homogeneous goal succeeds immediately. A mixed set at zero fails. Otherwise try each query splitting $P$ and accept iff **all** nonempty answer children succeed at budget $b-1$. Use induction on budget. At the root any first pair is equivalent by permutation symmetry. Cache on an actual permutation of the previous colored answers. The cache key retains every tested pair and answer, so even a poor canonical order can only cost speed. No availability of a hidden frame to the interrogator is needed.

[adaptive.py](adaptive.py) excludes budgets 14 and 8 respectively and constructs [contact](evidence/contact.json) and [length](evidence/distance.json) trees at the next depths. It runs every numbered trial down the saved decision rules to check every leaf. Internal nodes store the lexicographic pair index and an answer dictionary. Leaves 0, 1 and 2 denote cube, ladder and branch. These trees use a paid token roster and adaptive transcript. They are not programs for preparing that roster. A measured time to follow an edge has not been equated with hop distance.

## C · General cost, partial contacts and real lengths

For a fixed finite panel, each observation covers the pairs of competing cases it separates. Minimum weighted cover of all unequal-target pairs is exact for jointly obtainable deterministic observations, by the same recursion with prices. For adaptive repeatable probes with a finite support and strictly positive costs, start with $V(P)=0$ on homogeneous sets and otherwise use
$$V(P)=\min_i\left(c_i+\max_{z:P_{iz}\ne\varnothing} V(P_{iz})\right)$$
over splitting queries, using infinity for an empty menu. For destructive measurements include accessible states, input bindings, public refusals, common coding and restoration in the information state. Use the corresponding successor instead of merely deleting candidates. On a finite machine finite-depth reachability with terminal obligations gives the winning policies. With positive lower-bounded action costs and a finite upper bound one can search to that cost. An unrestricted real dynamics need not admit such a finite reduction.

A complete authenticated direct-link domain reveals exactly the edges and, on connected nontrivial frames, the places. With arbitrary positive **weights** a full shortest-distance table need not reveal the links. A redundant edge of weight at least the alternative path can be invisible. For each candidate graph take positive variables $w_e$. A measured entry $d_{ij}$ imposes every simple path sum at least $d_{ij}$ and at least one equal to it. This finite union of linear regions, intersected with the other observations and divided by lawful automorphisms, is the exact weighted fibre. Bounds on measurement error replace equality by the appropriate interval conditions. A finite number of finite-bit measurements cannot generally select arbitrary continuous weights exactly.

If every edge is strictly shorter than any alternate path, positive lengths recover precisely the pairs with $d_{ij}<d_{ik}+d_{kj}$ for every third site $k$. Every nonedge has a shortest path with an interior vertex. A tied indirect route would contradict strictness for an edge. For a concrete failure inside this fibre, weight the ladder edges one and add the two cube closing links with weight three or more. All distances remain identical. No number of shortest-distance measurements resolves these geometries without a stricter premise. For known finite templates with bounded independent coordinate errors $\epsilon$, the sharp robust test is the least max-gap between competing observation vectors exceeding $2\epsilon$. A common midpoint defeats equality. This is the same error-ball principle as in [the collapse calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48b453b4edbb04413d2e150b329df182f49ff0/new/network-holonomy/Bridges.md).
