# Fault-tolerant curvature compass and explicit surviving-signal bound

Extends the [general curvature compass](GENERAL-CURVATURE-COMPASS-20270102.md) and connects exact geometric acquisition to the noise, physical-scale and source-read obligations of the larger Obelisk program. The initial n independent angular observations and scalar/volume read (if used) are trusted. Each extra observer delivers an entire calibrated angular block; faithfully received blocks are initially assumed exact. A missing block is flagged, an erroneous block can be arbitrarily replaced without a flag. All statements concern the residual algebraic curvature in the declared calibrated protocol, not physical tolerance to arbitrary detector or source faults.

## 1. General directions: exactly one extra direction per erasure, two per unknown error

Let m₀ be minimum extras needed after the initial n independent angular measurements to identify the 2 binom(n,4) residual (up to the global curvature scalar). For M≥m₀ choose generic strictly positive velocity coefficients so every m₀-subset of these M extras has full residual rank. Existence: each subset has a nonzero minor polynomial because some m₀ directions work; finitely many such nonzero polynomials are simultaneously nonzero on a dense open subset of the positive cone. Positive sums of initial future timelike velocities remain future timelike.

The resulting linear block read has minimum distance M−m₀+1, where distance counts different observer blocks between two residual tensors. At least that many blocks differ because any m₀ identify the residual. At most that many blocks must differ for some pair in **any** choice of M observers: m₀−1 observers cannot identify all residuals by the definition of m₀, so a pair exists agreeing on them.

Correcting e known erasures and t unknown arbitrary replacements is possible exactly when minimum distance is >e+2t. If two explanations both fit such received data they differ on at most e+2t positions; conversely a pair at distance at most e+2t can be made indistinguishable by erasing up to e changed positions, dividing the rest between two adversarial replacements. Thus the exact optimal additional observer count is

M = m₀ + e + 2t.

This is the standard block-code separation argument applied to the exact curvature observer problem. It is conditional on error-free initial reads, a single underlying tensor and known comparison coordinates. It makes no claim that such a calibration is physically forced by the primitive relation.

For the previously verified dimensions4–9, m₀=1,3,4,7,9,12. One unknown incorrect observer therefore requires 3,5,6,9,11,14 extras respectively. In 8D, append [13,45,77,5,18,91,22,31] and [9,66,33,2,21,88,76,11] to the nine previously published directions. Independently verified **all 55 two-observer deletions have residual rank 140 modulo prime 1,000,003**. Hence every pair of remaining exact nine-block panels is identifying over the reals. This supplies a concrete calibrated general-direction witness.

## 2. The exact distinct pair-sum fault table in arbitrary dimension

For a four-set with residual coordinates A,C, selected pair-sums from its three complementary matchings measure signed versions of A+2C, A−C, −2A−C. Each chosen observer edge contributes one of these rows to a unique Jacobi entry for that four-set. Let a≥b≥c be the counts of chosen edges in the three matchings (each count≤2). A nonzero residual on that four-set can annihilate at most one independent matching row, and it can annihilate the family of maximum size a. Thus its minimum number of changed observer blocks is b+c. For general nonzero residual select any four-set having a nonzero local component: each of those nonzero measurements occupies a unique entry in its observer block, so no other four-set can cancel it. A tensor supported on one minimizing four-set attains the global bound. Hence minimum block distance is exactly the minimum number of selected edges lying on a four-cycle, over all four-cycles of the complete n-vertex graph.

Let E be selected distinct pair-sums and H its complement. It follows immediately:
- distance≥1 (no errors): H has no four-cycle; optimum |E|=binom(n,2)−ex(n,C4), as before.
- distance≥2 (one known erasure): H cannot contain three edges of a four-cycle, i.e. a path of length three. Such a graph is a disjoint union of triangles and stars (including isolated vertices). A triangle cannot have an outside neighbor; every triangle-free connected component is a tree of diameter at most two. Its maximum edge count is n if n divisible by3 (triangles), otherwise n−1 (triangles and one leftover star). Thus optimum |E|=binom(n,2)−n+1[n not divisible by3].
- distance≥3 (one unknown error, or two erasures): any two missing edges lie in some four-cycle whether adjacent or disjoint, so at most one edge can be missing. Optimum |E|=binom(n,2)−1.
- distance≥4 (three erasures, or one error and one erasure): every edge included. Optimum |E|=binom(n,2).
- distance≥5 cannot be attained by distinct pair-sums. Repeated measurements are another contract.

For n=8, the exact one-unknown-error optimum is 27 pair-sum observers versus 11 general-direction observers, after the same trusted initial measurements. This is a substantial geometric observation-interface separation, not a claimed physical runtime comparison. Independent exhaustive small graph enumeration of the first four distance thresholds is recorded by the replay. The above proof covers arbitrary n≥4.

## 3. New signal bound for every surviving identifying pair-sum panel

An exact inverse rank is not sufficient for a physical detector: a signal may shrink to zero even when the mathematical inverse exists. A strong quantitative bound is possible **in the particular unnormalized residual coordinates above**.

Use the Euclidean norm on the coefficient list (A,C) per four-set induced by literal scalar coordinates, only as a specified analysis norm; this is not a claim that the physical tangent geometry is Euclidean. The pair-sum read in the chosen velocity basis has no cancellations between four-sets; each row with nonzero coefficient belongs to one quad and equals one of the three independent row directions with exact coefficients above, up to overall sign. For any identifying selected subset, each four-set includes at least two distinct matching rows. Their two-by-two Gram matrix is one of
[[2,1],[1,5]], [[5,4],[4,5]], [[5,1],[1,2]].
The smaller eigenvalue is at least 1 in each case. Keeping additional nonzero rows can only increase its minimum eigenvalue. Keeping all six possible rows per four-set (two copies per matching) yields total Gram [[12,6],[6,12]], whose largest eigenvalue is18. Consequently, for **every** identifying subset of the distinct pair-sum panel,
 
||residual||₂ ≤ ||calibrated residual read||₂ ≤ √18 ||residual||₂.

This is a dimension-independent conditioning guarantee on the declared unnormalized coordinate residual (condition number at most √18). It is not contradicted by the curvature compass using fewer general directions: the redundancy of the pair-sum menu produces a structured, well-conditioned map. If the actual observer velocities or output rows are renormalized, the known scale factors and basis transformations must be included. If their conditioning or physical radius degenerates, the physical detection bound can still fail, as the entropy recurrence shows. This directly identifies what calibration law is needed to turn the algebraic guarantee into an actual sensor guarantee.

In particular if e blocks are erased, t replaced arbitrarily, and aggregate noise vector on the honestly retained blocks has norm≤ε, choose a candidate residual fitting all but t received blocks with aggregate norm≤ε. Existence is guaranteed by the true residual. The intersection of the two accepted block sets omits at most e+2t blocks, so if the panel has block distance >e+2t it is identifying. The two predictions there differ by norm≤2ε, and the bound gives coefficient error≤2ε. This is an information-theoretic estimator bound, not an efficient decoding algorithm. A decoder derived by native minimum repair must separately achieve the task and charge the computation.

This brings together the historical five-velocity compass, exact observation/force, noise and physical scale rather than simply adding more exact rank certificates. The positive signal bound is for the pair-sum interface, while the cheaper 11-direction 8D design has exact rank deletion proof but no claimed comparable conditioning. Evidence of actual causal source attachment and calibrated stable scale remains necessary, precisely as Observer47, entropy47 and Ellis require.

[Exact replay](fault-curvature-verify.js) covers the 55 modular deletion checks and finite graph counts. No new Lean or native physical run, and no external priority claim.
