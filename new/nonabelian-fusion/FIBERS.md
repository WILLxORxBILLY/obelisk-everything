# The normalized comb chart

[Fibers.lean](Fibers.lean) constructs the equivariant product used on a comb chart of [O §§1–2](THICKENING.md). With $d=n-3$ named internal edges and all external colors τ, the coordinates of a fusion vector are indexed by exactly the valid words of length d in [Grading](Grading.lean). The exterior root color is τ because one of the n vacuum-block inputs has been moved to the output by rigidity. The local model uses the full coordinate space, which can be restricted to a sufficiently small invariant polydisk.

## What is computed

Choose the orientation in which the ratio of the vacuum character to the τ character on edge i equals the character of its normal root. Normalize the linear action by dividing out the character of the all-τ vector. This normalization only needs a constant scalar representation of the local group. It does not extend the top Hodge line as a flat line.

For $g\in\mu_5^d$ and a valid comb word a let $V(a)$ denote its set of vacuum positions. In a parallel frame the normalized action on root coordinates s and fiber coordinates x is
$$
(g\cdot s)_i=g_i s_i,\qquad
(g\cdot x)_a=\left(\prod_{i\in V(a)}g_i\right)x_a.
$$
Theorem coarse_orbit identifies equality of fifth powers of coordinates with equality of orbits. The stabilizer is free to rotate precisely the zero coordinates. On the fiber, comparing the all-τ coordinate with the coordinate having only vacuum i recovers each $g_i$ even up to a common scalar. These singleton words exist for every d and i. Thus faithful also gives projective faithfulness for every stabilizer in the chart.

Theorem line identifies the full joint eigenspace of a word with its coordinate line. Applying the commutation of a Hodge splitting with the rotations, one_type places each line in a unique piece. Allow a single node i to smooth while keeping every other character fixed. Theorem cut shows that precisely those coordinates agreeing away from i remain. For any valid pair differing by that edge, movingRank identifies the whole joint eigenspace with the span of those two kets, and proves complex dimension two by a linear equivalence with the two coordinate readings. This gives the actual submodule to which the rank-two four-point argument applies at the comb. It does not identify the flat connection on the whole four-point curve.

Suppose the first Hodge index decreases by one when one τ edge changes to vacuum between two valid words. Both adjacent edges, when present, must then be τ. This is exactly the rank-two four-point input. Removing the first remaining vacuum at each step proves
$$p(a)=p(\text{all-}τ)-|V(a)|.$$
Theorem grades_forced uses this calculation to identify each corresponding projection range with the actual coordinate submodule E of the specified depth. Restriction to its coordinates is a linear equivalence. Theorem dimension computes its complex dimension as $\binom{d+1-j}{j}$ with the zero convention from Grading. The first four E dimensions for six through nine labels are respectively $(1,3,1,0)$, $(1,4,3,0)$, $(1,5,6,1)$ and $(1,6,10,4)$. At ten labels E of depth four has dimension one.

## First derivative at the origin

Evaluate the first Higgs map on a nonzero all-τ vector. After dividing by its source-line character, this gives an equivariant map T from the root tangent space to the normalized fiber. The i-th tangent vector transforms by $g_i$, which singles out the one-vacuum word at i. Thus each axis maps into its own coordinate line. The hypothesis that all these axis derivatives are nonzero makes T injective with range E of depth one. Theorem chartIso combines this calculation with the forced grading to construct a linear equivalence onto the second Hodge piece. Its top piece has dimension one.

The nonvanishing hypothesis cannot be replaced by equivariance alone. For $d\ge2$ the linear map sending the first basis vector to zero and all others to their singleton kets intertwines every root rotation and has rank $d-1$. Coarse differentiation gives an even sharper failure since $s_i\mapsto s_i^5$ has zero derivative at zero.

The formal model needs the geometric identification of the flat chart with these coordinates by ribbon continuation, a polarizable Hodge splitting at the origin, the four-point gap and derivative result, and identification of T with the actual derivative. It does not assign a flat Hodge decomposition on the entire chart. The coarse-orbit equality is a set-level statement. Holomorphic descent and gluing on the global stack are separate issues.

## Ordinary vector bundles on a manifold cover

[Bundles](Bundles.lean) implements a Mathlib VectorBundleCore over the entire comb uniformizer, with fiber indexed by the actual channel words. The single parallel frame has identity transitions. The independent fifth-root stabilizers act on the **total space** by the linear representation rotations covering their action on the root coordinates. The theorem combAction identifies this action in the trivialization with the two formulas above. A coarse quotient by isotropy is not used as a vector space.

For the global construction, work on an ordinary atlas after killing inertia, as in [the finite cover calculation](VARIATION.md). Supply locally constant continuation functions on overlaps satisfying the group cocycle identities and a linear representation on the same Fibonacci fiber. The flatCore construction forms the continuous linear transitions, proves the vector bundle laws and identifies the induced coordinate changes. For the graded bundles use continuous local inclusions and left inverses of frames of the sizes computed at the origin. For two indices i and k take the transition from i to k to be
$$ C_{ik}=R_k T_{ik} P_i $$
where T is flat transport, P inserts the graded frame and R reads it. No equality between the two frame images is required in advance on the boundary. If they agree under T on a dense part of the overlap, continuity of both sides gives $P_k C_{ik}=T_{ik}P_i$ everywhere. Injectivity of the frames then gives the cocycle law, so each grade has its own Mathlib vector bundle. The inclusion theorem verifies compatibility with the actual total-space trivializations. The rank calculation transports the comb dimensions to fibers in this model.

The inputs include the atlas, actual continuation cocycle, representation and local frames of the prescribed sizes. On a polarized variation one gets such frames locally by choosing independent columns of the varying projections and inverting the corresponding minors. The existence of those projections and global identification of the continuation data are still geometric obligations. In particular nineRanks is a dimension theorem for the constructed bundles in those frame sizes. Fibers.grades_forced supplies the independent argument for those sizes at the comb. The flat bundle and graded bundle proofs are topological. They do not turn the Hodge splitting into a flat or holomorphic splitting.
