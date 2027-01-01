# Fresh width two · a precision boundary and two reusable checkpoints

[Compiler](fresh.py) · [Restartable record](stream.py) · [Independent grid reduction](grid.py) · [Checks](check.py) · [Replay log](replay.log)

Run `python3 -B check.py` in this directory. No dependencies beyond Python 3.10+. All functions operate on an explicit list. Use `('D',i)` to draw and XOR a fresh prefix at sites i and i+1 with equally counted lengths 0,1,2. Use `('T',i,b)` to condition on the actual current site bit. The optional known translation `('F',i)` can be absorbed into the tap constants. Start at zero. No persistent hidden label, controllable stop, postselection probability, or large lookup table is assumed. The output is an offline population query. The stream updates a population record, with no claim to generate an actual draw or undo discarded information.

This is the single-origin, no-reuse, two-site fragment of [Gaps](../../blueprint-dec21/GAPS.md). Unlike the [final-observation pairing argument](../../blueprint-dec21/INDEPENDENT.md), every declaration can occur between draws. The algorithm does not require bounded observation width. All claims here are written proofs and independent Python checks.

## 1 · A direct support test, no general matching oracle

Give each individual tap its own vertex, representing the window since the preceding tap on **that site**. Take the requested bit XOR the preceding bit (initially zero) XOR known translations in this window. This gives the demanded parity. A draw's two sites contribute to the next respective tap only. The scan in `windows` identifies both endpoints, using a common unconstrained dummy −1 for a site never tapped again.

Toggle the left demand per draw. This changes the three contributions from 00,10,11 to 10,00,01. Thus a draw is an edge that selects its left endpoint, neither, or its right endpoint, respectively. Parallel edges remain distinct. There is a witness **iff no connected component is a tree consisting solely of odd-demand constrained vertices**, counting isolated vertices as trees. A forbidden component has more requirements than edges. Conversely root a spanning tree at the dummy or any even vertex. For an all-odd component with an extra edge, root at one end of this extra edge and select the root with it. Give every odd non-root its parent edge, selecting that vertex. Leave all other edges unused. Each constraint now has exactly the required parity. This also proves the explicit witness algorithm.

Separate *positive mass* from reachability. For positive mass, erase only the unavailable local lengths of weight zero. Zero choices fail, one gives a fixed translation, two give a base translation and one optional simultaneous toggle of two endpoints (possibly the dummy). Contract these toggle edges first. They generate all even differences within a connected component, by bottom-up leaf correction on a spanning tree. In the dummy component they can achieve every constrained difference. The remaining full menus induce the previous graph problem on the quotient including possible loops. Lift the chosen edges and finish by the same leaf correction. The unweighted query never drops a zero-weight draw. The tests `witness(events)` and `witness(events,weights)` cover both. Union by size with path compression is near linear after the site lookup. Deterministic sorting of site addresses also suffices with a logarithmic factor. Store linear many indices plus one trit per draw for the offline witness.

For a final conjunctive query, run support with all requested taps, then support for each single complemented tap. The latter disjunction is the complement witness. Keep these bits separate, including the unsatisfiable conditioning case. This is `force`.

## 2 · Linear-bit restartable exact support

For an active line of n sites append one hypothetical final tap per site with unknown output x. A tree component forbids just one simultaneous pattern on its active boundary sites, namely the x making all its demands odd, provided every older internal demand is odd. If it has no boundary this is a permanent contradiction. Cyclic components and components with an internal even demand impose nothing. Different forbidden patterns now have disjoint supports.

These clauses are a **canonical coarsest full-support record** when every terminal word can be queried. Their forbidden partial assignments are exactly the inclusion-minimal partial assignments with no extension. In fact, unless a whole forbidden assignment is contained in a partial assignment, complete each intersected clause by disagreeing at one remaining coordinate. The disjoint supports allow simultaneous completion. Empty support has its own code. Every different support has a separating terminal query, and equal supports update equally under all subsequent fresh operations.

The stream never builds the history graph. Initially each site individually forbids 1. A known flip toggles that site's forbidden bit if present. For a draw, first toggle the left bit. When both endpoints have distinct clauses, replace them by the union. If they have the same clause or an endpoint is free, drop any touched clause. These are precisely tree merger, cycle creation and absorption by an unrestricted component. A tap pins the old terminal. If it disagrees with the clause pattern drop that clause, otherwise delete the coordinate and report failure if no coordinate remains. Add a new unary clause fixing this site to the pinned value. This accounts for the absolute baseline of its next window.

The boundary blocks are noncrossing. Draw vertical site lines with one segment per interval between taps. Draw short horizontal links for the adjacent draws in chronological order. The resulting planar components reach the terminal boundary in noninterleaving blocks by planar separation. Alternatively the elementary update rules merge only blocks touching at adjacent positions, delete positions and insert singletons, which preserve noncrossing. Encode each site as free, or its forbidden bit together with first and last flags. A stack recovers every block. Therefore 4n+1 bits suffice. At least n are necessary for n≥2, since all singleton word supports are reachable by two independent prefix draws on each adjacent pair followed by complete pinning (the XOR of two length-two prefixes achieves every two-bit pattern). The program stores Python objects internally and exports this logical code as tags, without claiming bit-packed RAM use.

## 3 · Parity and the quadratic-bit checkpoint

Let each constrained window have a formal symbol z with z²=1. Write t=z−1, hence t²=−2t. A draw with weights (a,b,c) contributes

    a z_left + b + c z_right = (a+b+c) + a t_left + c t_right.

An unobserved endpoint uses z=1. The desired coefficient of the product in the z basis is precisely the mass at the normalized demand d. Unit weights give count. Modulo two, repeated t vanishes. Thus surviving terms choose a matching from draw vertices to window vertices covering every demanded window. The unmatched draw factor is the weight sum and unmatched window factor is 1−d. Edge factors are the endpoint weights. This equals the binary determinant with those monomers on the diagonal and weighted incidence and its transpose off the diagonal. Reverse the first permutation cycle of length at least three to cancel it. Each remaining transposition contributes a square, equal to the edge value in the binary field. For unit weights eliminate the identity draw block. With incidence H (windows by draws), the answer is

    det(diag(1+d) + H Hᵀ) mod 2.

This is a polynomial algorithm even for repeated, conflicting and intermediate probes. Dense elimination of order r takes O(r³) bit operations by elementary methods.

For arbitrary future unit-weight calls, keep a symmetric binary matrix B with n boundary positions and at most n interior positions. Its terminal parity at x is det(B+diag(x,0)). Initially B=I. A draw adds a left diagonal toggle and the outer product of its two-site incidence. This follows directly from the site-window graph. To see the update remains valid after compression, the determinant of a symmetric binary matrix is the monomer-dimer sum just proved. Toggling both off-diagonal entries for i,j adds the principal minor with i,j removed. The complete update also toggles the right diagonal. Hence the value at x becomes precisely the sum of the old values at x, x XOR left, and x XOR both. A tap substitutes the requested value into the old boundary diagonal, moves it to the interior, then creates an isolated boundary vertex enforcing that value.

Eliminate each nonsingular interior principal pivot by symmetric Schur complementation. Over the binary field every unit diagonal or nonzero off-diagonal with zero first diagonal supplies a one- or two-position pivot. The factors are one. This preserves determinants identically for all boundary values. When the interior block becomes zero, dependent interior rows imply identically zero parity, which stays zero under every continuation. Otherwise at most n interior rows remain. This gives a reusable record of O(n²) bits with O(n³) elementary work per update. A partial terminal parity query sums over unspecified bits by deleting their rows and columns, using multilinearity in the boundary diagonal. Parity is not a support test.

[stream.py](stream.py) exports both records. It tests 161,280 terminal assignments after successive serialization and restoration. Undo of general population deletion would still need the old record or a sufficient complement. No inverse history is inferred from the terminal matrix.

## 4 · Any fixed number of low bits, including arbitrary integer weights

**Theorem.** For every fixed k≥1, the bottom k bits of the surviving count and of its nonnegative integer product mass are computable in polynomial bit complexity. [low](fresh.py) does this without consulting an exact total. The dependence on k is substantial.

Expand the same product modulo 2ᵏ. A window chosen s≥1 times contributes (−2)^(s−1) t. The sum of all excess multiplicities must be less than k to survive. Therefore at most 2(k−1) draws touch multiply chosen windows. Enumerate precisely this subset and its endpoint assignments, requiring at least two choices at each selected window. If the excess is e<k, the combined scalar is the edge-weight product times (−2)^e times one sign per multiply chosen window (positive for d=1 and negative for d=0). Delete those draws and windows. Every remaining assignment is an ordinary matching. Its edge factors now include the same site signs, with monomer factors as in §3. Only precision k−e is needed. There is neither a factorial overcount nor a lost assignment, since the full expansion uniquely identifies the multiply chosen windows and all draws assigned there.

**The matching subroutine.** For symmetric edge weights A and monomer weights d write Z for the sum over all matchings. Work modulo 2ᵏ. To add c times vertex i to vertex j, for all h outside i,j put

    A'_{jh} = A_{jh} + c A_{ih},    d'_j = d_j + c d_i,
    A'_{ij} = A_{ij} − c d_i²,

and mirror the edges. Then

    Z' − Z = 2c [ d_i Σ_h A_{ih} Z_{−ijh}
                  + Σ_{h<l} A_{ih} A_{il} Z_{−ijhl} ].

Indeed the terms from two unmatched copies cancel against the edge correction. With exactly one copy unmatched both orientations contribute equally, as with two distinct partners. The minors omit the indicated vertices. Thus each correction is computable at one fewer bit, with the current pre-update weights. Subtract it to recover the original sum.

* An odd monomer allows elimination of all other monomers by vertex additions with its modular inverse. In even order the one remaining monomer cannot be used. In odd order it must be used. Drop its weight or remove its vertex accordingly.
* Once all monomers are even, an odd edge p,q lets us clear every other edge from p by copying q into each corresponding neighbour. The monomers stay even. The unmatched-p case costs one fewer precision bit. The matched case must use p,q and removes both at full precision.
* If all coefficients are even, expand on one vertex. Every term costs one fewer precision bit. Precision one uses the determinant. The empty partition sum is one.

There is no full-precision branching. With N equal to draws plus taps plus one, there are O(N²) additions at a given precision before following lower-precision calls, each requiring O(N²) lower-precision minors. Thus N^O(k) arithmetic operations suffice including the outer enumeration. Tables reduce modulo 2ᵏ immediately. Input scanning and copying, ordinary modular arithmetic, and a recursion stack of polynomial size in N,k and the explicit input length suffice. No claim of polynomial work for growing k follows. The identity and matching algorithm here are elementary derivations, without a claim of priority for general matching implementations.

## 5 · Full exact count is already hard when every requested bit is zero

This proof gives a separate route via ordinary grid drawings. It uses polynomially many parallel draws. The [bounded-repetition study](../pairs/) uses another reduction.

Start from counting independent sets in planar bipartite graphs of maximum degree four, #P-complete by [Vadhan, Corollary 4.2 item 3](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/salil/files/complexity_counting_sparse_regular_planar_graphs.pdf#page=11) ([DOI](https://doi.org/10.1137/S0097539797321602)). Apply a polynomial orthogonal grid drawing to each connected component, laying them apart. This is the standard constructive four-plane graph drawing result, e.g. [Handbook of Graph Drawing and Visualization, Chapter 7, Theorem 7.3 and the visibility construction](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf). Sort and compress distinct x and y coordinates, so lengths stay polynomial. Original vertices remain points, paths are internally disjoint. Extra grid adjacencies between unconnected vertices need no physical draw.

**One grid instance suffices.** For n original vertices set q=2n+3, scale the drawing by 4q and, in the middle of the first scaled unit segment of each edge, replace one step by the long way around a rectangle of width one and height (q+1)/2. These detours stay inside disjoint disks of radius q about the respective segment midpoints. Distinct original unit segments have scaled midpoints at least 2√2 q apart, and no other segment approaches within 2q. Each resulting path length L is 1 modulo q.

With T=[[1,1],[1,0]], independent sets assign edge compatibility T. Summing over internal vertices of a path gives T^L. For Fibonacci numbers F₀=0,F₁=1 the identity T^q=F_q T+F_{q−1} I implies

    T^L ≡ F_{q−1}^{(L−1)/q} T  (mod F_q).

Consecutive Fibonacci numbers are coprime. Remove the product of those invertible scalar factors from the subdivided count modulo F_q. This recovers the exact original count because F_{2n+3}>2^n by repeated doubling. Coordinates and intermediate integers have polynomial bit length. The code takes a legal unit-segment drawing for this geometric conversion. The preceding drawing algorithm is a cited theorem, not implemented here.

**Issue only fresh draws and zero taps.** For a grid vertex (x,y) use site x+y (shift nonnegative), center time t=4(x−y), and a tap requiring 0 at t+3. At every edge the two sites differ by one and the two times by four. Draw on the lower site and its immediate neighbour at the midpoint time. Serialize ties arbitrarily within each time. Centers on a given site differ by at least eight, so every edge reaches exactly the two intended next taps. A time here means a sorting key, no physical clock assumption. Use h=2(⌊N/2⌋+1) fresh draws at each edge, where N is the number of grid vertices. The resulting target and normalized demands are all zero, since h is even.

For each sign assignment σ to the N windows use the elementary parity projector that averages σᵐ over the two signs to test whether m is even. Each normalized draw contributes 1+σᵤ+σᵥ. The values are 3 on two positive vertices, −1 on two negative vertices, and 1 otherwise. Since h is even, the exact survivor count C obeys

    2ᴺ C = Σ_{S subset V} (3^h)^{|E[S]|}.

The units digit in base 3^h gives the grid independent-set count with no carry because 3^h>2ᴺ. Only one receiver call is needed after the source instance, with N taps and h times the number of grid edges in draws. The output takes O(N²) bits since grid degree is bounded. The entire transformation is polynomial. Two bits per draw with code 3 rejected give a unique polynomial witness string, proving #P membership. The conclusion is #P-completeness under polynomial-time Turing reductions. The reduction image always has a legal history (all lengths zero) and odd count (paired identical incidences cancel in §3). Even the low-bit algorithms therefore cannot justify an unrestricted exact polynomial claim.

[grid.py](grid.py) builds the actual chronological command stream, regenerates all incidences from it and compares the raw history DP with direct independent-set enumeration on every subgraph of the 2 by 3 grid. For the larger path subdivision it verifies the second modular recovery against the path recurrence and generates the 45,581-operation instance. No exact count run on that larger instance is claimed.
