# Recovering the bank without prescribing eight coordinates

[Exact historical register and algorithm](../native/README.md) · [Coordinator's ten cases](https://github.com/WILLxORxBILLY/obelisk-everything/blob/efc318ad6d3f026e9d13702740ee4f0e7700eb07/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md) · [Native production](native.py) · [Orbit and collisions](orbit.py)

## From otherness to two cells

F1–F8 and D1–D4 give finite comparisons, XOR and the operational quotient. Begin with attained positions and the binary space C of available read columns under other. Identify reads equal on every position. No constant is added. Use change to test pairwise overlap. We choose the following experiment.

1. Take a nonempty **minimal even cancellation**. There are evenly many positions. The parity of every available linear read is zero over all positions. No nonempty proper even subset has that property.
2. No position is silent for every read. There is no linear read always equal to one.
3. Connect two positions when an available read singles out exactly that pair. Require two disjoint such reads in each connected component.

The last demand means two local contacts can be supported on disjoint positions in each active component. It asks neither for a number of components nor a particular group, grade rank, tensor product or metric. This is a specified resource question. F1 alone supplies none of these existence or continuation demands.

**Least-source theorem.** The admissible banks are precisely the two independently even blocks of odd sizes at least five, up to relabelling and redundant read names. In particular the smallest bank has ten positions, rank eight and is unique in these senses.

Indeed put 𝟙 for the whole set. The even part of C⊥ is exactly {0,𝟙} by minimality. Since 𝟙 is absent from C, the annihilator contains an odd vector. Its support and complement are odd, span C⊥ by the parity map, and hence impose exactly separate evenness. A singleton would be idle. The pair graph is the disjoint union of two complete graphs. Two disjoint edges in each impose the claimed bound. Conversely these blocks have precisely the stated annihilator and witnesses. The overlap form B is alternating and nondegenerate, because the radical on each odd block vanishes. On a minimal even cancellation the absence of the constant one is equivalently nondegeneracy, since its presence would already give a nonzero radical.

Removing the disjoint-contact test allows 3+3 and 3+5. Requiring it on just one side allows 3+5. Allowing a silent singleton outside active components permits 1+5. Allowing one as a read permits the full even code on four points with a radical. Without minimality, three separate odd blocks and a fourth odd block give a different even cancellation. Repetition of an attained row in a bank of size above two is itself a smaller even cancellation. The result characterizes the minimal source under explicit operational requirements, without deriving their occurrence.

**Charge choice.** Count positive positions in pairs and take parity, q(x)=wt(x)/2 mod 2. Equivalently require every elementary two-position read to square to minus and let overlap give the commutator. Polarization by intersection proves equivalence since these edges span. Changing the refinement by a linear form remains possible if the elementary square convention is dropped. One minus cell has five singular four-subsets and ten charged edges. The joint space has 120 charged grades, consisting of 20 local edges and 100 products of an edge with a four-subset in the other cell. The 136 singular grades including zero split into 1+10+25+100. Each real signed cell is M₂(ℍ) and together they give M₁₆(ℝ) by the [previous algebra proof](../quaternion/tomography/TOMOGRAPHY.md). This classifies a possible real representation after specifying the signed multiplication.

F18 by an edge acts as transposition of its two positions. Local edges cannot supply any mixed actor by positive production. Thus the reduction also exhibits a missing physical input. With local stock in both cells **one** mixed seed suffices by the independent permutations, and zero fails. A hot production a+b is Tₐb and conjugation transports the whole operation. A second route from the supplied historical eight grows 8 → 20 → 68 → 120. The native run obtains the ten rows and the actual eight-bit chart from those pinned specimens. The order of ten positions is supplied there. The dual points in the original numerical coordinates are

    231 37 38 33 6 9 18 115 143 36.

Under B a position is the complement of its singleton in its own block. Hence the two cliques reconstructed from the [minimum anomaly root](relative/ROOTS.md) and the least source determine one another. Both determine the 36 measured singular grades (allow zero independently in each clique), with the remaining 100 hidden. Conversely the two cells are intrinsic to this panel. Form its comparison graph, omitting zero. A pure vertex has degree 4·6=24. A mixed vertex has degree 2·4·2=16. Thus the ten degree-24 vertices recover the support, even without marking the factors. The [spin proof](SPIN.md) explains why the characteristic class itself sees the hidden 100.

## A calibrated count is a test of the moving root

At any split, ask the two charged questions a,c with B(a,c)=1 on all ten positions, once each. Let the common-answer counts be (A,B₀,C,D) in order 00,01,10,11. Set p=C+D, q′=B₀+D, h=D. Encode the second answer by ±1 with zero positive. Then its mean d, within-first-cell variance U, explained variance V and convention for squared radius are

    d = 1−q′/5
    U = 4 AB₀/[10(A+B₀)] + 4 CD/[10(C+D)]
    V = 1−d²−U = (10h−p q′)² / [25p(10−p)]
    r² = 1−V.

These are finite sums. For the variance identity subtract the two conditional means, square and multiply by p(10−p)/100. Conditional counting entropy is the sum, over the two rows (a,b), of ((a+b) log₂(a+b) − a log₂a − b log₂b)/10. If the F09 sensitivity uses complementary binary pairs, U/4 is the mean conditional product of the two fractions. It is not a Shannon bit. Observing the same table after an arbitrary change of multiplicities is an additional assumption.

| Counts | Ordered pairs on base | d | U | V | r² |
|---|---:|---:|---:|---:|---:|
| 1,3,3,3 | 3,600 | −1/5 | 9/10 | 3/50 | 47/50 |
| 3,1,1,5 | 1,000 | −1/5 | 19/30 | 49/150 | 101/150 |
| 3,1,5,1 | 1,000 | 3/5 | 19/30 | 1/150 | 149/150 |
| 3,5,1,1 | 1,000 | −1/5 | 19/20 | 1/100 | 99/100 |
| 7,1,1,1 | 120 | 3/5 | 11/20 | 9/100 | 91/100 |

The five possibilities also follow directly. Both weights are 2 or 6. Odd intersection is one for two edges or one edge, and three or five for two sixes. The five radii give the full table for this hot-pair contract. Each reveals whether each actor is local. Even one question at an unknown future chart can therefore be reused with calibrated known changes of frame.

**Sharp known-target result.** At the base, query the pairs (1,2) and (4,35). Two readings of 91/100 force the exact unordered split. No one hot pair suffices. No three individual weight records suffice even with negative answers. To verify, [orbit.py](orbit.py) closes the two cells under eight turns, stores predecessor witnesses, and checks every one of 1,451,520 extensions against the adjacent panel. It tests every one-, two- and three-reader subset of the 120 using intersection of the exact matching masks. Minimum remaining fibre sizes including the target are 2016,216,16. Deleting one of the displayed four leaves 66,16,16,16. The ordered hot-pair orbit has 6,720 elements. Its representative on the whole split orbit has five fibres of sizes 216,1800,1800,1800,6480. Transitivity transports both lower and upper bounds. Adaptivity on the fixed acceptance path cannot improve these minima.

For arbitrary unknown input a single fixed hot pair with reversible preturns and returns suffices **over time**. The orbit covers every ordered hot pair. A greedy list of 67 conjugated pair requests separates every position. No optimality for this list is asserted. Distinct unsigned positions are therefore distinct future profiles in the sense of F20–F22. All these counts remain blind to the final sign. Under bounded additive radius-squared noise the minimum separation for full decoding is 1/300, giving strict error tolerance 1/600. For verifying 91/100 alone the gap is 3/100. At equality midpoint ambiguity defeats the scalar tests. Each setting consumes ten paired observations if each case must be visited. Repeatability, known transformations, stable scale and support coverage are essential. Four extra copies of a 00 row preserve the even-form and half-weight parities but change 91/100 to 269/294. The [continuous optimum and discrete 16/21 recurrence](../recorder/scale/SCALE.md) concern different objectives. No Euclidean calibration, absolute clock or spacetime curvature follows from this table.
