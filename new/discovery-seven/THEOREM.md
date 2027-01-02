# Exact price of eliminating eighth turns

On the [original signed instrument](../discovery-exact/THEOREM.md) require at most seven turns on every trial. Keep the warm cap of 24 operations, cold cap of 25, exact answers on all inputs and the full cost of every handoff. Each stable unknown is fresh, independent and uniform among 4,320 possibilities. **The minimum limiting expected mean is 2.8913265666447314 turns**, rounded. Its excess over the unrestricted movement optimum is **4.16422107700525 turns per million trials**.

[Exact rational penalty](evidence/penalty.json) · [Prices](evidence/final.cost) · [Proof log](evidence/proof.log) · [Paid controller](evidence/plan.txt) · [Lean checks](evidence/Budget.log)

## Lower bound

Use the prior [character and neighbor arguments](../discovery-recursion/STATE.md), [two-frame lemma](../discovery-joint/TWO.md), [handoff transport](../discovery-internal/SIGN.md) and [third-turn cut](../discovery-exact/CUT.md). Each query costs one, and each actor transforms all ten readers at unit cost. Any indefinitely valid boundary must allow a three-turn covering word. Indeed an absence-first path requires 15 misses and four independent hits, with at least two moves after its first hit. This leaves at most three moves before that hit. Every support still invisible at all visited charts could force another absence. The reconstruction retains all 4,104 candidate frames in 89 comparison orbits. Giving the controller all of them as exits is optimistic.

For the proposed orbit prices b compute a lower bound on turns plus b of the exit. Work in sums over 270 supports. Signed extensions give identical conditional subproblems up to known reference signs, even for policies steering on signs. In each of the first three frames give the appropriate departing group free observations and its optimal unbounded continuation. This relaxation still allows every seven-turn policy. Unrestricted shortest paths are computed by the inherited reverse Dijkstra comparison.

At the third move **reserve the four independent hits and enforce both residual limits**. After k prior misses there are at most 17−k misses plus moves and at most four moves. In [the cut](cut.h) either k is at least K and the actual continuation can be restricted to the fully invisible set with 17−K remaining units, or k is smaller and every resulting survivor set is enumerated, retaining its smallest proven k. In this second case release each earlier group for free at the first positive grade absent from the final survivor set. That test can occur at least as early as the first actual hit. These relaxations require no reading order or assumed saturation.

[The paid search](seven.h) accepts an independent hit against the reserve. A miss debits the joint remainder only. A move decreases both counters. Moving before any hit at this stop would contradict the common adverse path. After a hit try all eight actions. A forced independent hit can be taken early by simulating later redundant observations. The other informative observations are compared without imposing a priority. The earlier feasibility test ignores the new ceiling, so only its negative answers can prune. Reject insufficient span or parking room using the smaller counter. At one support all useful hits are forced. Since the verified price spread is below one, its cheapest free path minimizes movement and can be paid exactly when it fits. Free prices prune a choice only when it cannot improve an attained bound.

First try the fully revealed prefix comparison. Whenever it fails to match, compute the detailed cut. The final exact run prices all 89 starts, refining five and considering four feasible competitive options at 759. The C++ certifier checks that the lower price at each i equals 270(g + bᵢ) with scaled GMP integers. The conditional inequalities telescope, leaving only a bounded endpoint term. This applies to randomized, signed and history-dependent decisions. No assumption on the new stationary frequencies is needed for the lower bound.

## Attainment

The [historical Obelisk repair routine](../discovery-exact/repair.py) generates 267 minimum prefix probe sets. It uses the finite core and original language to verify covers, one-probe deletions, derive, force, other and change. The [resulting probes](evidence/probes) replace 37 provisional selections and drive [the constructor](policy.cpp). Every real early group must attain its optimistic price with both limits enforced. The final signed replay checks every row, endpoint and path budget. All candidate starts survive. This proves the matching upper bound by the same telescoping argument. Cold identification also fits seven moves.

Lean checks the tree with two counters, its price identities, the exact rational subtraction and negative controls. The lower comparison is a mathematical proof backed by exhaustive C++ computation, outside the Lean kernel. The signed instrument, uniform demand and resource prices are explicit inputs. The search and optimization method are additional mathematics.

## The handoff explains the sign of the result

Only types 759 and 2936 change immediate turn totals or transition counts between the two published policies. For each type let Δc and ΔP be the changes in immediate mean and transition probabilities, new minus old. Multiplying the two Bellman equations by the old stationary mass π₀ gives

    g₇ − g₀ = π₀ (Δc + ΔP b₇) = π₇ (Δc + ΔP b₀).

[Independent rational accounting](penalty.py) checks both forms. At the old occupation, the immediate change is **−1.884618** turns per million. Changed destinations cost **+6.048839** future turns per million. The positive penalty comes from the frames delivered to subsequent objects. The decomposition compares these two controllers and does not assume uniqueness of the new policy.
