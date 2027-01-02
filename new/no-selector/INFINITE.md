# What becomes of the fully active beginningless tree?

In the [previous construction](../separate-ancestry/LIMITS.md) the union of parent choices has no source. The assignment vₓ=x moves on every route. Its **selected graph** still contains information. Here “intrinsic” means invariant under automorphisms of the supplied data. For a random selection require its probability law to be invariant. All histories below are sets of explanations on the given acts. Recurring copies or timestamps add structure.

## No anonymous random version of the previous tree

Let H be any countably infinite connected positive-production-closed family of distinct nonzero profiles. Use no marks. Fix x for the analysis. Its decompositions are unordered pairs {a,a+x} with B(a,x)=1. There are infinitely many. Otherwise there would be only finitely many neighbours of x, and every silent y different from x is a sum of two such neighbours by the common-neighbour argument in [Collapse](COLLAPSE.md).

**One native turn transports any decomposition to any other, fixing the output.** Choose representatives a,u from the two pairs. Swap u for u+x if necessary so B(a,u)=1. Then T_{produce(a,u)} interchanges a and u, fixes x and interchanges the other two parents. It preserves the whole family and comparison. Hence the stabilizer of x is transitive on its infinite menu.

For any invariant countably additive law choosing almost surely finitely many explanations per output, every menu is empty almost surely. To see this, truncate to outcomes with at most m pairs at x. Each candidate has the same probability p of being selected on that event. For any N different candidates, Np≤m. Thus p=0. Take the countable union over candidates, m and x. This needs no independence, uniform finite cap, finite expected degree, acyclicity or computability. An ordered choice would induce an unordered one. A finite invariant set of first acts is likewise empty by transitivity on H. For deterministic acyclic choices, even unlimited menus fail, since every hot edge can be reversed by a turn preserving the data.

The result even survives a finite list of arbitrary hint versions permuted by the symmetries. Union the finitely many menus across those versions before applying the argument (or average the transported laws uniformly). A scalar fixed by the group with no relation to the labels cannot pick a parent. Supplying actual named profiles is different.

## Finite named evidence and deterministic selection

Use the full countably infinite dimensional separated alternating binary space V, all nonzero profiles, and any finite tuple of named profiles spanning W of dimension k. Fix W pointwise. A history may contain arbitrarily many positive explanations at each output.

The orbits are singletons inside W and one infinite class O_s outside W for each signature s=B(x,–)|W. Indeed two outside points x,y with the same signature and B(x,y)=1 can be swapped by the turn at x+y, fixing W. For a silent pair choose z outside W of the same signature meeting both. If x,y are independent modulo W, this finite system is consistent by independence. Otherwise x+y lies in W and s(x+y)=0, so the two extra equations agree. Finite independent comparison constraints are onto by separation, with infinitely many solutions. Use the two swaps via z. Their actors x+z,y+z are silent to one another, so the product is an involution. Every signature occurs.

An invariant acyclic graph descends to an acyclic graph on these **2^(k+1)−1** orbits. Otherwise lift a quotient cycle from one representative and reverse the endpoints of the resulting path by the involution just constructed. Therefore every path has at most 2^(k+1)−2 edges. Moreover some outside orbit must be a source. Take an earliest outside orbit in any topological sort of the quotient. Inputs entirely in W could not produce it. Thus infinitely many individual sources are unavoidable.

### Sharp number of source orbits

The least possible total number of source orbits is **max(1,k)**. Signatures add under production. Starting with source orbits, induction on the finite quotient must generate the whole dual of W, requiring at least k signatures. For the upper bound start with the outside orbits for a basis of signatures (O₀ alone at k=0). For arbitrary outside x of signature s+t, choose a of signature s meeting x with a and a+x outside W. This is possible by independence of x modulo W and avoidance of two finite cosets. The two inputs have signatures s,t and produce x. Thus all outside orbits appear, including O₀. For each nonzero w in W take an outside a meeting w. Both a and a+w are now present. At each step include the whole transported set of explanations with previously reached input orbits. This construction can need infinite menus.

The minimum number of *outside* source orbits if all W is freely available is **max(1, dim R)** for R the radical of W. Restrict signatures to R for the lower bound. Choose lifts of a basis on R for the upper bound. If R is nonzero, any chosen signature s is nonzero on R. Adding a w in W with s(w)=1 shifts s by B(w,–)|W. Every shift vanishing on R occurs this way, since one may toggle w by a radical vector seen by s. The outside signature sum construction then finishes. If R=0 and W is nonzero, start with any nonzero s. The affine hyperplane s(w)=1 spans W, so the shifts from it together with s and signature addition suffice. For W=0 one orbit is all acts.

## Random selections after finite marking

Even a correlated invariant law with almost surely finite menus per output now forces sources, provided the sampled graph is acyclic. At x, apply the orbit calculation with W enlarged by x. A parent outside W+span{x} has infinitely many images fixing x. The unordered pair also has infinitely many images. The truncation proof excludes all these choices simultaneously. Almost surely:

* Each w in W has only W parents.
* Each outside x can only have pairs {a,x+a} with a in W and B(x,a)=1. All its ancestors lie in the finite space W+span{x}. Every path ending there has at most 2^(k+1)−2 edges.

In each outside coset of W, every point silent to W is necessarily a source. The remaining points, if any, require at least one more source in that coset. This is exact simultaneously. The graph of nonisolated points with adjacency B=1 is connected. For two distinct silent-to-each-other nonisolated points x,y choose w in W seen by both (the two nonzero binary functionals are equal or independent). Then x+w meets both. Pick a uniform root and a uniform spanning tree of each finite nonempty component, independently across cosets. Direct away from the root and supply the difference of each adjacent pair from W, leaving W as sources. This law is invariant. It is a sharpness control with explicit randomness. It does not reuse the earlier one-child constraint.

## Where the obstruction ends

Drop the finite-menu requirement for a random law. Give each act an independent continuous uniform number and take all positive pairs below their output in that order. Conditional on value t>0 at x, the disjoint candidate pairs succeed independently with probability t², hence infinitely many succeed almost surely. Countability gives this for all x. This invariant law is acyclic and source-free. Every admitted route moves in the identity assignment. The extra random order is information. It shows why invariance in distribution alone cannot force a beginning.

[ancestry.py](ancestry.py) tests direct native transports at [120](data/TransitPorts.obl) and [255](data/TransitFull.obl) acts and checks the remaining pairs on the acquired table. It also checks orbits of turns fixing the first k independent ports for k=0,…,6. The [ledger](data/ancestry.json) distinguishes finite examples from the countable proof. See the [finite exception](PLANE.md).
