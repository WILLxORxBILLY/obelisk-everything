# How many acts cannot come from earlier positive acts?

For a strict total ordering of a finite nonempty family of distinct acts, call x a **source** if no two strictly earlier members a,b have produce(a,b)=x. This counts every available prior explanation, without assuming an origin, applying a round or picking an actual parental pair. A source need not be chronologically first. In particular the first two acts are sources. Chronology is a variable in the theorem.

## Exact all-rank law

Take every nonzero profile in a nondegenerate binary alternating space of rank r. The minimum source count over *every possible ordering* is

    2                if r = 2
    r + 1            if r ≥ 4.

The rank is even. To see this, split off a positive pair and its orthogonal complement recursively. The same argument shows all nondegenerate alternating forms of the same finite rank are isometric.

**Reduction to generation.** Scan an order. Every act belongs to the positive production closure of its sources by induction. Conversely, list generators first and then fresh outputs in any derivation order. This gives at most as many sources as generators. Thus the two minima coincide. This argument is about possible earlier explanations, even if no construction trace is retained.

**Lower bound.** Production never leaves the span. If there are just r sources, they form a basis eᵢ. Derive the unique binary quadratic refinement with Q(eᵢ)=1 by

    Q(Σ xᵢeᵢ) = Σ xᵢ + Σᵢ<ⱼ B(eᵢ,eⱼ)xᵢxⱼ.

Expansion gives Q(x+y)=Q(x)+Q(y)+B(x,y). Positive production preserves Q=1 when both inputs have it. Yet in rank at least four two orthogonal independent nonzero vectors exist, for instance one from each of two orthogonal planes. Either one has Q=0 or their nonzero sum does. Contradiction. The refinement is derived from any proposed minimal source set. No charge law was supplied.

**Attainment.** In rank two, a positive pair makes the third vector. For r≥4 use even subsets of r+1 sites under symmetric difference, with B parity of intersection. This form is alternating. Its only possible nonzero radical vector would be the full set, which has odd size. Use r path edges and one four-set. Positive production of two edges sharing an endpoint makes the edge between the other endpoints, so the path yields every edge. Producing a set against an edge meeting it once replaces any one member. Hence a single k-set yields all k-sets. A k-set and a four-set meeting once give a (k+2)-set, possible whenever k+2≤r. Induction gives every nonempty even set.

If arbitrary other also counts as a parental explanation, the minimum drops to r by spanning and forming subset sums. Admitting arbitrary auxiliary constant profiles for free would change it again. Neither number measures the cost of starting a machine. This is equivalently a generating problem for binary symplectic transvections under conjugation by each other. No general novelty claim for the group-theoretic count is needed.

## What the actual eight ports force

[births.py](births.py) uses movements acquired from the original evaluator to reconstruct comparison with arbitrary profiles by bilinearity. It asks [Blind.obl](data/Blind.obl) to recover the predicate nonzero from comparisons with all products of positive port pairs. Native covers returns the collision **0 versus 255**. The program takes its nonzero witness as the additional candidate. No list of initial charges is used. The eight named ports on their own yield exactly 120 nonidentity maps, including the ports. Thus the 120-act family has minimum eight sources by span.

| Menu | Seed count | New outputs by nesting depth | Total | Native verification |
|---|---:|---|---:|---|
| Ports | 8 | 12, 48, 52 | 120 | [Original.obl](data/Original.obl) |
| Collision witness and ports | 9 | 20, 88, 136, 2 | 255 | [Full.obl](data/Full.obl) |

Every production is checked on actual parent expressions, as is the corresponding turn exchanging them. A separate scan tests every possible earlier explanation for every act. The levels are a way of displaying a witness order. They carry no timing assumption. [Ordered parents, layers and complement](data/births.json) · [Native charge recovery and cold control](data/Boundary.obl).

**How special is 255?** The eight ports define a connected cube. A profile blind to every positive edge product must have identical comparisons at both ends of every edge, hence a constant reading on all ports. The nonzero such profile is unique because the pairing is nonsingular. Each port has odd degree, so the sum of all eight profiles has all-one readings. It is precisely 255. It is the only nonzero profile invariant under all port symmetries, by vertex transitivity and independence of the ports.

All 135 missing nonzero profiles have Q=0, and **any one** suffices as an additional source. For two different such profiles x,y with B(x,y)=1, the profile x+y already has Q=1 and is in the original closure. Thus produce(x,x+y)=y. On the missing set the comparison graph has degree 64 and diameter two by exhaustive check, so at most two such steps suffice once the original 120 are available. Choosing one extra profile invariantly forces 255. It is already available as an other expression. The restriction to positive production is essential to the ninth-source cost.

**A conditional first.** If one insists that a chronology on the full cube family have a *single* first act selected equivariantly from the original unlabelled port geometry, that act must be 255. The displayed witness puts it first. Permuting the order of the nine sources changes its position without changing the source count. An invariant singleton first choice is weaker than an invariant total order, which is impossible under a nontrivial finite permutation action. The original 120 alone do not even allow that singleton choice. Removing the port frame restores all symplectic symmetries and the obstruction of the elementary triangle.

The closure scan stores O(N²) pairs for N acts and tests each new pair once, apart from rescanning already seen pairs at each depth. The full conjugation check uses N²r basis tests. The diameter audit takes O(N³) elementary set work in the worst case. N=2^r−1 in the full family. Listing all those acts is exponential in r.

## Every possible first act attains the minimum

Forget the marked ports as privileged structural data. Given any two nonzero profiles s,x, if they meet, the native turn with actor produce(s,x) interchanges them. If different and silent, choose z meeting both by independence of their two linear functionals. Two such turns suffice. These maps preserve comparison and transport positive products. Applying one common isometry to an entire minimum-source order preserves its source count while carrying its first position to x. This proves transitivity in every nondegenerate finite rank. It transports an order as a mathematical object. It is not a round updating residents.

[origins.py](origins.py) transports the exhibited order to **all 255** possible first masks and independently scans for every possible earlier pair in each order. All have exactly nine sources. [Transport.obl](data/Transport.obl) evaluates the transporting expressions. [NoLabel.obl](data/NoLabel.obl) refutes recovery of a particular first label from the common data. [Transport paths](data/transport.json) suffice to regenerate every order from the one in [witness.json](data/witness.json). Brute force verification costs O(N³) for N candidates and N² earlier-pair tests per candidate using membership lookups. This is independent of choosing a first label equivariantly from a marked frame.
