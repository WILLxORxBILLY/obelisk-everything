# Where an equality can travel

[Interactive graph, compatibility cube and cost curve](explorer.html) · [Formal and computational evidence](Evidence.md) · [Previous compatibility diagram](../atlas-3e80-cross/Atlas.md)

**The least physical placement that recovers an entire relative configuration has a graph-theoretic answer.** On any connected network in the model below, put an equality sensor at an edge incident to each cut vertex. An edge can serve both its endpoints. If there are no cut vertices, any one edge suffices. Every omitted cut vertex leaves an exact collision.

The same network has a second geometry. Keeping the classical record size fixed, invisible loops can increase the largest coherent matrix block by an exponential factor. A five-site path and a path closed into a triangle at the far end already separate these costs.

## Model and question

Take a finite connected simple graph G on n ≥ 3 named sites. Each site carries a value in ℤ/4. Exactly one site has a different parity from the rest. All such assignments are admitted. Choose either endpoint of each edge as its permanent pivot. A named request acts if its endpoints have opposite parity. If permitted it applies the [existing four-label crossing](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) in pivot-first order,

    B(a,b) = (2a−b,a) mod 4.

Refusal is distinguishable. The additional sensors, a subset S of actual graph edges, report ordinary equality of their endpoints at the current configuration, including before any move. No privileged choice of move is assumed. Two starts are equivalent when they give the same answer for every finite requested word, including availability. Considering all words is a prediction requirement. It is not a claim that one undisturbed trajectory executes all branches.

Factor out simultaneous t ↦ ±t+c. This is the [frame convention of the earlier pivot calculation](../context-1220/Cycle.md). It is essential to the target. It leaves the minority position x and n−1 majority high bits up to simultaneous complement. Indeed put the minority at 1. The remaining reflection exchanges 0 and 2. Thus the full relative state set X has n·2^(n−2) elements. The position is determined by the set of legal edges, its star. Distinct stars cannot coincide on a connected simple graph with at least three sites.

The question is which of the remaining n−2 independent binary distinctions survive the entire sensor history. The previous four-phase condition is unnecessary. Even cycles, odd cycles, arbitrary fixed pivots and both parities of n are included.

## 1 · The Junction Theorem

A block is a maximal biconnected piece, with every bridge also a two-vertex block. Write A for the cut vertices, d(v) for the number of blocks containing v, and D for the union of endpoints of the selected sensors. Define

    r(S) = Σ over blocks B meeting D of (|B|−2)
         + Σ over vertices v in A ∩ D of (d(v)−1).

Then

    Exact number of live predictive states       N = n · 2^r(S)
    Extra bits to recover the relative state    k = n−2−r(S)
    Exact labels in each residual fibre             2^k.

If refusal is implemented by a terminal sink, add one state for that sink. Counts here and below concern live states.

### Proof · Transport

Think of the minority as a moving vacancy among n−1 distinguishable majority tokens. This is a proof device. The physical labels do not include token names. A legal crossing slides the adjacent token into the vacancy. The nonpivot carrier changes high bit. Thus every fixed path transports the majority bits by a permutation and known bit additions, up to common complement. In comparing two starts with the same vacancy, the additions cancel. An equality test away from the vacancy reports one binary difference. A test involving the vacancy always answers false.

For a vacancy x, each block B has a unique entrance e_B. It is x if x lies in B, otherwise the first vertex of B reached from x in the tree of blocks and cut vertices. The sites B minus e_B partition all sites except x. Give the |B|−1 tokens at those sites the name of block B. A step in B changes only its own entrance and moves one of its tokens from the new entrance to the old one. Every other block retains its entrance and tokens. Consequently an arbitrary loop at x can permute tokens within blocks but cannot move a token between blocks.

### Proof · What one edge can compare

Fix sensor uv inside B. Define its set of blocks as B and **all** blocks incident to either u or v. Whenever an endpoint carries a majority token, its block belongs to this set. No other token can enter a comparison at uv.

Conversely the comparisons obtainable at this sensor connect all the tokens of that set. It suffices to start with the vacancy at u, since any initial path there just permutes the initial token names within their blocks and adds known constants.

* For a bridge there is a single token of B. Otherwise choose any vertex w of B other than u and v. A simple cycle through the edge uv and w exists. For example, subdivide uv and use two internally disjoint paths from the new vertex to w in the subdivided biconnected block. Start around this cycle from u towards the neighbour other than v. After one move the sensor compares that neighbour’s token with v’s. A full lap cyclically permutes the other tokens of the cycle. Repeating the lap and first step gives a connected cycle of comparisons on those tokens. Varying w covers the block and all these sets contain the initial v token.
* For another block C incident at u, move the vacancy into C. The sensor compares the token moved out of C to v’s token in B. If C is a bridge that handles its only token. Otherwise use the same cycle argument inside C starting along a chosen edge out of u. Each token in C can be brought to u, while v is unchanged.
* For blocks at v first move from u to v. The B token now at u remains the comparison partner during excursions into those blocks.

This proves connectivity, not that every pair can be placed at the sensor simultaneously. Connectivity suffices because binary differences add along paths. In particular a sensor with an endpoint at a cut vertex sees into every incident block, even if the sensor edge is a bridge.

### Proof · A common basis for every bank

Fix one reference token per block at each starting position. Inside B take its differences with the |B|−2 other tokens. At each cut vertex v select a reference incident block and take the d(v)−1 differences between its reference token and the other incident reference tokens. The resulting comparison edges form a tree on the n−1 tokens. Indeed the original block–cut incidence tree becomes a tree on blocks by contracting each cut vertex onto its chosen reference block. Attaching the internal token trees gives the claimed tree. Equivalently, attaching blocks successively at one cut vertex supplies |B|−1 new sites each time and never introduces an incidence cycle.

The tree differences are n−2 independent bits. Assign them arbitrarily and integrate from one token to obtain the labels up to common complement. A sensor uv recovers exactly the internal coordinates of all its incident blocks and the junction coordinates at u,v when these are cut vertices. These coordinates span every comparison that can reach the sensor by the preceding argument. For several sensors take their union. This gives the displayed mask and rank.

If a coordinate is missing, toggle all tokens on one side of its tree edge. Every other tree difference is unchanged. Thus every enabled word and every reading agrees while the target differs. If all required coordinates are present, integration is a decoder. Applying [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean), an extra label must distinguish every element of a residual fibre, and the omitted bits themselves attain that bound. ∎

## 2 · The Minimum Placement Theorem

For connected G, a sensor set recovers X iff it is nonempty and its endpoints include every cut vertex.

Necessity follows because an uncovered cut vertex loses d(v)−1 positive-weight coordinates. Conversely every block in a graph with more than one block contains a cut vertex. Covering all cut vertices therefore activates every block. In a single block a nonempty sensor is sufficient and an empty bank loses n−2 bits.

Let ν be maximum matching size. The exact minimum number of sensed edges is

    max(1, |A| − ν(G[A])).

Use a maximum matching of the graph induced by the cut vertices, then cover each unmatched cut vertex by any incident edge. In the converse direction assign each required vertex to one selected incident edge. Edges assigned two vertices form a matching. This proves the bound even if other chosen edges share endpoints. For a nonempty installed bank the exact further count is |U|−ν(G[U]) for the uncovered cut vertices U.

On a path this is ceil((n−2)/2). A star needs one. A cycle needs one. On two triangles sharing a vertex, sensing an outer edge recovers ten states at n=5. Moving the same sensor onto the shared vertex recovers all forty. On a path with n≥4, an end sensor exposes just one comparison, leaving 2^(n−3) possible relative starts per full future. A single loop closing the entire path removes this ambiguity at the same port.

## 3 · The Simultaneous Descent Theorem

Let F(S) be the set of activated tree coordinates and Q(S) the predictive record, including position. After choosing the same tree coordinates for all banks at each position,

    Q(S) = {positions} × {0,1}^F(S).

For banks S and T, write C for position together with their common coordinates F(S) ∩ F(T). Then

    Q(S ∪ T) ≅ Q(S) ×_C Q(T).

Two reports have a common start exactly when their positions and shared coordinates agree. Paste the remaining coordinates freely and integrate. Any common target recoverable from both records is already recoverable from C. Given two starts agreeing on C, paste the S coordinates of the first with the T coordinates of the second. The first decoder agrees across the first pair and the second across the second pair. This is a direct application of the recovery theorem. [Coordinates.lean](Coordinates.lean) verifies these implications for arbitrary binary coordinate masks.

This is also **dynamic descent** under the stated common named requests. Equal local records have equal available moves and equal successor records by prepending the request to future tests. The shared record is stable too. Paste an intermediate witness as above, then apply the same legal move to all three starts. The shared projections of their successors still agree. Thus compatible local observers can update independently with the same request and no exchange of additional bits. Initial compatibility and a common request are supplied. Private choices of actions are a different problem.

The same proof works for any finite family. Pairwise agreement on the overlaps is sufficient for a global assignment. The joint rank is the weight of the union, so a sensor's marginal gain can only decrease when more sensors are already installed. For any nonempty list of sensors the alternating inclusion–exclusion intersection weight counts coordinates activated by all of them. These identities use binary rank, the logarithm of the number of classes at fixed position.

**A shared bit with no shared sensor.** On the path 1–2–3–4–5 put one bank on 2–3 and the other on 3–4. With vacancy at 1 the four remaining tokens in order have consecutive differences d₁,d₂,d₃. The first bank retains d₁,d₂. The second retains d₂,d₃. The physical edge sets are disjoint. Their largest common record has ten states. Each bank has twenty states and their compatible product has forty. Exactly one bit repairs either projection, zero bits repair the pair. With no sensors there are just five states. Thus taking the intersection of physical edge sets would lose the actual common bit.

For three sites, one edge already reaches the sole relative comparison, together with the position. This recovers the [previous six live classes](../atlas-3e80-cross/Atlas.md). The earlier anonymous four-state phase deliberately discarded part of the position. It is outside the named-request convention here.

## 4 · The Invisible Loop Theorem

Now make a **specific coherent lift**. Take a complex orthonormal basis indexed by X, the relative configurations. For every named edge include its partial permutation on legal configurations, zero on illegal ones, and its adjoint. Include diagonal equality projectors of installed sensors. Let ℬ be the unital complex star algebra they generate. The theorem concerns this algebra of allowed operations. A machine that outputs just classical histories can still use classical memory.

Let N=n·2^r and k=n−2−r. At a fixed vacancy make a graph on its tokens from the activated comparison-tree edges. It has k+1 components. Let H be the group of token permutations effected by vacancy loops, ignoring known bit additions. H acts on these components. Let Ω be the set of even-cardinality subsets of the components. Then

    ℬ ≅ direct sum over H-orbits O in Ω of M_(N·|O|)(ℂ).

Every summand occurs with multiplicity one on the specified basis space. In particular the largest coherent matrix order is N times the largest such orbit. A faithful representation with an unrestricted classical sector label needs exactly this largest quantum dimension. Without splitting into classical sectors the minimum faithful dimension is the sum of all block orders, |X|. These are representation costs for the full algebra.

### Proof · Reduce the operators to a single fibre

Products of generators and adjoints give all word domains and all pulled-back sensor projectors. The domain of a step is its initial projection. Finite Boolean combinations of the diagonal tests separate the predictive classes, so all individual class projectors belong to ℬ.

Loops at a fixed vacancy implement arbitrary translations of the majority bits modulo complement. To toggle a specified token, walk along a simple path up to the predecessor of its site without touching the site. Traverse the last edge and back by the same crossing. Its square adds two to both labels. Return along the inverse prefix. The minority toggle is immaterial to the chosen frame, and the targeted majority toggle survives. This uses the [earlier out-and-back construction](../context-1220/Cycle.md). Inverses are available even as three consecutive applications of that edge. All sites are reachable, so all configurations communicate.

Choose a base predictive class F. Every class can be reached from F by one word, and that word maps the whole fibre bijectively onto the next fibre. Restrict it with the class projections. These partial unitaries and their adjoints supply matrix units between the N fibres. Inserting these units on each side of every generator identifies ℬ with M_N tensored with the algebra of returns to F. A product compressed to F is either zero or a fibre permutation, since all intermediate tests are fixed across a predictive class.

### Proof · Resolve the hidden translations

Choose as F the fibre at a fixed vacancy with all its visible tree bits zero. Its points form the binary group K of assignments constant on each of the k+1 components, modulo simultaneous complement. Thus |K|=2^k. Any loop is an affine map with linear part a token permutation. The linear part preserves K because two indistinguishable starts remain indistinguishable after the loop and its inverse. Component equality is exactly equality for all K assignments, so the components are permuted. In fact each touched block consists of tokens connected to one another, and a component containing such a block is fixed setwise. The other components are individual tokens of untouched blocks.

Since arbitrary translations are available, one can undo the affine offset of every loop. The restricted return group therefore acts by all K translations and the induced H permutations. In the Fourier basis on K, the characters correspond to even subsets of its components, because the total complement must evaluate trivially. The translation operators span all diagonal matrices in this basis by character orthogonality. H permutes the characters. Sandwiching a permutation between singleton projectors gives any desired matrix unit within an orbit. None connects different orbits. This proves the decomposition. ∎

## 5 · The Sharp Coherent Envelope Theorem

Fix n and a positive rank 1 ≤ r ≤ n−2. Write k=n−2−r and let D be the largest matrix order in the preceding theorem. Across all connected graphs and edge sensor placements at this rank,

    N ≤ D ≤ N · binomial(k, floor(k/2)),       N = n · 2^r.

**Both bounds are attained for every admissible n,r.** In particular the classical predictive size and the complete classical repair cost can be identical while the necessary largest coherent block differs exponentially.

For the upper bound, positive rank gives at least one component containing a visible comparison. That component is fixed by every loop, since the token set of each individual block is preserved. Specify a character by an arbitrary subset of the other k components, then set the fixed component's membership by the even-parity constraint. Orbits preserve subset cardinality. Their sizes are bounded by the largest layer of the Boolean cube.

For the lower construction use the path on vertices 0 through n−1. Sense edges (0,1) through (r−1,r). This activates precisely the first r junction bits. Every loop in a tree cancels by deleting consecutive backtracks at the permutation level, so D=N. There are 2^k separate blocks of that size.

For the upper construction keep the same stem through vertex r+1. Put a clique on r+1 and the k remaining sites. Keep the same sensors. When k=0 simply keep the path. The clique contributes no sensed bits. At vacancy r+1 the k hidden tokens can be arbitrarily permuted since the loop round each triangle based there exchanges the other two tokens. Hence every layer is a single orbit. The exact orders are

    N·binomial(k,0), N·binomial(k,1), …, N·binomial(k,k).

The ratio is at least 2^k/(k+1) by averaging the layer sizes. For rank one both families have 2n classical predictive states. At n=12 these are 24 states, yet the largest orders are 24 and 3,024. With a free classical flag the quantum widths are five and twelve qubits.

At rank zero the same orbit formula still holds. There need not be any fixed component, so the correct sharp maximum is n times the largest binomial(n−1,j) over even j. The complete graph realizes all permutations by triangles, and a tree realizes the lower bound n.

### The first strict separation

At n=5 sense the end edge 1–2 and compare two networks.

| Network | Classical states | Missing bits | Coherent matrix orders | Minimum qubits with sector flag |
|---|---:|---:|---|---:|
| 1–2–3–4–5 | 10 | 2 | 10, 10, 10, 10 | 4 |
| Same graph plus 3–5 | 10 | 2 | 10, 10, 20 | 5 |

At positive rank a strict difference requires k≥2, so five is minimal for this comparison. The second network admits a swap of the two unseen tokens. Two formerly separate sign characters are now exchanged by a physical return. The algebra contains the off-diagonal matrix units connecting them. They can no longer be assigned to independent classical sectors.

The [direct operator replay](operators.py) checks these decompositions without using the rank or the loop formula. Moving the sensor to 2–3 in the second network covers both cut vertices and yields a single order-40 block. The action menus of the two graphs differ. Equal classical cost does not mean identical named experiments.

## What the record forced

For the stated native crossing and access rules the exact placement, residual ambiguity, largest common record and coherent algebra follow from the graph and its token transport. Scalar equality readouts can leave an exponential coherent block invisible to classical state counting.

## What it did not force

This study supplies a graph, a one-minority sector, named requests, a fixed pivot on each edge, and equality tests. The quantum result additionally specifies complex partial permutations and their adjoints. If only the classical movie is required, the quantum lower bound does not apply. Exact preservation of the frame quotient is different from preserving absolute labels. No claim of physical time, mandatory execution or universal graph selection follows from a bare pairing.

## Exact minimum repair

For a general target bank add the coordinates of that bank missing from the source. For full recovery use k unrestricted classical bits or cover the remaining cut vertices by sensed edges as in Section 2. For faithful coherent sectors the required dimension is the largest orbit order times N. An added sensor can force a larger quantum block because it enlarges the operation algebra.

## Next foundational reduction

The calculation separates the contribution of the selected operations from that of the hidden labels. It leaves open which of these operation menus can themselves be derived without supplying the named graph or an equivalent source of access.
