# Where eight turns become compulsory

[Feasibility screen](necessity.cpp) · [competitive choices](evidence/rigidity.out) · [exact equality search](rigidity.cpp)

Types 759 and 2062 each force deliberate deferral. Every valid policy from either type leaves at least 48 supports after its third movement on the all-absence prefix. Fully observing the earlier frames would leave 24. To see this, [enumerate](evidence/necessity.out) the feasible small-k residuals in the [cut](CUT.md). In the large-k case even the smaller 24-support blind set is infeasible with eight remaining misses plus turns. The 48-support lower bound alone does not show that any optimum can attain it.

Under the exact relative prices the conclusion sharpens. Retain every option whose optimistic price is at most 270(g+bᵢ). Recheck the suffix. Only two words at 759 and one at 2062 survive. **All require exactly eight prior misses and 60 survivors.** Every one of these options already has its optimistic price equal to the optimum. Therefore the actual continuation must attain the free value on this 60-support branch.

For each free residual, split immediately on a visible informative coordinate and maximize required depth over possible answers. If the frame is exhausted, retain all exact minimizing moves and take one plus the minimum of their depths. They descend strictly in price. At full identification the spread below one makes shortest parking mandatory. The resulting depth gives an optimistic lower bound even for a policy skipping readings. If it reaches the conditional minimum it can be simulated with the free observations and must still use only equality actions. This forces **eight** total turns on at least one input at 759 and **seven** at 2062. The paid witness achieves both.

## An exact read penalty

A surviving support L has 15 neighbors. If k earlier misses left T, exactly 15 minus its degree in T neighbors have been discharged. No hit has occurred on this branch. At most one such neighbor is separated per miss. Consequently at least

    Σ over L in T of (k + degree in T − 15)

misses in support units cannot earn a neighbor charge. In all three surviving options this number is 12. The [pairing argument](../discovery-feedback/MEAN.md) charges 3,105 reads in support units even before those redundant misses. Thus the expected reading count at either price-tight start is at least 3,117/270. The signed replay attains equality. Both conclusions are conditional on reaching the indicated type and attaining its price.
