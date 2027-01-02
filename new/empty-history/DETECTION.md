# A one-bit historical witness and its acquisition cost

The old charge law makes a measurable prediction if the initial total charge is known. No clock, supplied triple or calibrated channel enters it. The proof concerns **effective** F18 resident hits, a stable read of the endpoint and fixed initial information. A comparison queried by the auditor is not a token of the history being reconstructed.

## All-size charge balance

Let the resident list be x₁,…,xₙ with q(xᵢ)=1, S its XOR sum, B the polarization, m the number of positive unordered comparisons, and dᵢ the current positive degree. Then

    q(S) = (n mod 2) XOR (m mod 2).

A hit i→j changes S to S+xᵢ. Thus q(S) toggles by 1 XOR B(S,xᵢ), exactly when dᵢ is even. Equivalently the update flips dᵢ−1 undirected edges. A miss leaves everything unchanged. Telescoping gives

    q(S_initial) XOR q(S_final) = parity of all hits by then-even-degree actors.

This is a signed-grade invariant, with no interpretation as joules. It holds at all sizes without injective slot profiles. For a connected tree m=n−1, so q(S_initial)=1 for every n. The observed cube has n=8,m=12 and charge zero. Even if one only knows the initial charge was one, **at least one effective hit is necessary**. Among the 85 shortest tree histories the number of hits by then-even-degree actors is 1,3,5,7 with frequencies 21,35,27,2. These are counts, not probabilities. This bit gives no occurrence proof if its initial value is unconstrained. [Two identical hits](data/Collision.obl) even restore all the rows.

## The exact price of rejecting the tree at the cube

Use the eight slot names in their original order. A linear-profile read is B(u,v) on XOR profiles fixed by the reading algorithm, where u,v are binary masks of slots. Otherness and the final Boolean decoder are allowed. No hidden turn, charge oracle, or table-dependent choice of profiles is free. The detection task is a certificate on the cube answer branch, against **all relabellings of the E₈ tree**. A relabelled target transports the certificate. The algorithm need not classify every possible graph on all answer branches.

Four reads suffice. For masks (1,2), (7,11), (31,47), (127,191), XOR their answers. This gives the parity of all 28 edges on *every* table. In general pair successive axes and add the XOR of all previous axes to both arguments of each pair. The previous sum paired with itself vanishes. Every other term appears once. [Native checks on the tree trajectory](data/ParityTree.obl), [derived formula](data/Sum.obl) and [Swift Core and rank audit](data/parity.json) are reproducible. Core proves necessity among the four supplied probes. The next argument gives the lower bound even among arbitrary linear-profile probes.

Index the 28 unordered edges lexicographically from bit zero. A read is a linear functional with coefficient matrix uvᵀ+vuᵀ, of rank two for independent arguments. There are 10,795 such nonzero probes, one per binary plane. The all-ones edge mask J corresponds to the matrix with zeros on its diagonal and ones elsewhere. It has rank eight because its square is I in even dimension over F₂. So computing the whole parity on unrestricted tables needs at least four such probes by subadditivity of rank. Differences within the tree orbit alone span the 27-dimensional even-weight subspace, witnessed in [parity.py](parity.py). Thus parity is also the only nonzero linear functional constant over the whole tree orbit.

The last observations alone do not exclude nonlinear or adaptive decoders. Here is the stronger check. For each of the 40,320 labelled trees take its edgewise XOR v with the labelled cube. J·v=1. For two distinct probes u,w keep all v for which both dot products vanish. A third probe q separates all the remaining trees from the cube iff q+J annihilates their linear span. If that span has rank 26, its annihilator is exactly span(u,w). But J cannot be a sum of at most three rank-two probes. In the other cases explicitly test all third probes.

[mixed.cpp](mixed.cpp) uses the 48 cube symmetries. Choose the lowest integer mask among the images of either of the first two probes. Rename to make that probe first. The other mask is strictly higher. This covers every distinct pair with some redundancy. Of 3,388,313 tested prefix pairs all but 16 have rank 26. All 16 have rank 25 and none admits a third separator, by [explicit enumeration](data/mixed.log). Repeated and zero probes can only weaken a test. Any adaptive algorithm on the specified target follows one branch. A tree matching those answers traverses the same branch. Thus the minimum is four. In arbitrary even dimension 2s the unrestricted parity price is s by the same rank argument. The stronger tree-promise result was checked only at eight.

## Partial observation of a longer past

Take the tree as the only allowed origin shape. Recompute distances outward from it. The cube is the **only shape at distance nine**. For each choice of raw pair reads agreeing with the cube, which alternative endpoint has the shortest explanation? This is a different question from measuring the initial charge.

| Number of raw reads available | 0–3 | 4–5 | 6–7 | 8–9 | 10–14 | 15–19 | 20–28 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Maximum provable lower bound on hits | 0 | 1 | 3 | 5 | 6 | 8 | 9 |

[Witness panels and multiplicities](data/certificates.json) give six optimal four-read panels, the square faces of the cube, and 282 optimal twenty-read panels. These are certificates of a lower bound. There is no upper bound on elapsed hits because an effective double turn is invisible.

[certificates.cpp](certificates.cpp) assigns every labelled reachable table its minimum tree distance at the index equal to its disagreement mask with the cube. Other entries start at infinity. At each bit replace entries containing that bit by the lesser of their old value and the value with that bit deleted. Induction gives the minimum over all submasks after all 28 passes. The unread mask permits precisely these disagreements. Taking maxima by read count covers all 2²⁸ panels. Exact storage is 256 MiB for the main array. The computation uses 28·2²⁷ pairwise minima, in addition to generating labelled entries. This is exponential in the number of candidate reads. No efficient general search is implied.
