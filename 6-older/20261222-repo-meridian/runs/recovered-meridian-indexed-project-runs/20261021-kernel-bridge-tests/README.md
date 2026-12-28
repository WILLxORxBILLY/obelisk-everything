# Specifying a kernel bridge by what it must preserve

This study turns the open connection between kernel dynamics and A-relative expression into small discriminating tests. It does not adopt a physical interpretation of A, an activation-to-shape law, or an L2 definition.

**Recommendation:** stop expanding the physics catalogue for now. Specify what a proposed geometric representation must preserve, construct matched states that challenge that claim, and retain the smallest representation that survives over a declared regime. A bridge can be useful for a mean response and wrong for a constraint or a future trajectory. That distinction is testable now.

[Predeclared protocol](protocol.md) · [Exact batch results](results.json) · [Independent review](review/review.md) · [Labelled review follow-up](review-followup.json) · [Native geometry check](native-geometry-results.json) · [Completion audit](verification.json)

## 1. What connection are we specifying?

There are two different links, not one unexplained influence of A:

1. **A physical or formal response law:** what kernel state and couplings determine a specified observable?
2. **A representation:** which parts of that state are retained in the geometric expression or another compact description?

The test is whether the representation preserves what the response requires. If two states have the same proposed representation but different target responses, that representation is insufficient for that target. For prediction, also ask whether matched representations under the same inputs can evolve into different future responses. This reuses the [projection-closure distinction](../20261021-kernel-excitation-study/mathematics/analysis.md) rather than inventing a new principle.

The target must be named first: mean participation, structural compatibility, instantaneous power and future response are different candidates. We can compare those interpretations without deciding the final vocabulary in advance. Nor must we first solve every possible A. Start with one fixed A and explicitly declared admissible cases.

## 2. A result using the existing geometry—not just a physics analogy

A simple centroid is not a lossless replacement for multiple expression points in the implemented opposition operation.

Take two admissible points outside the cone and replace them by their mean. For a particular query point inside the cone, one member opposes it, but the mean does not. The mean still preserves the average bilinear pairing: the loss occurs when the question is whether **any member opposes**, rather than what the average pairing is.

The exact [source-level check](native-geometry-results.json) uses the unchanged `package/src/obelisk/geometry.py`:

| Representation | Pairing with the same query | Opposes? |
| --- | --- | --- |
| First expression point | 1/8 | No |
| Second expression point | −3/40 | Yes |
| Mean point | 1/40 | No |

Thus **a centroid can preserve an average while erasing a constraint-sensitive distinction**. This does not mean physical kernel parts must become expression points, nor that centroid representation is forbidden. It tells us what a lossless-compression claim for this operation would have to overcome. Historical approvals are not used as authority; this is a probe of an available formal operation.

This makes constraint preservation immediately exploitable. If a proposed kernel must retain the effects of all represented parts, investigate its support/extreme contributions rather than assume its mass or excitation centroid suffices. Existing polarity/support-geometry work should be reused for that branch. If it is meant to represent an average contribution instead, the mean may be appropriate—but that is a different meaning.

## 3. One controlled physical response probe

For the first transport batch, hold A and H fixed and give a kernel five fixed material compartments. Each stores nonnegative excess energy relative to a fixed bath. The masses and positions are assumptions held constant, not experimental discoveries. The kernel is prepared and then allowed to lose energy through declared passive channels.

The response is outward power, not L2:

$$
P=\sum_j g(x_j)e_j,\qquad \dot e_j=-g(x_j)e_j.
$$

Here e is stored excess energy and g is a transfer rate. A simple conduction realization gives g proportional to inverse channel length: [OpenStax §1.6, Eq. 1.9](https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer) states conductive power kS(T−T_b)/L. With equal constant heat capacities, negligible channel storage and the explicitly chosen normalized length L=1+x, this gives g(x)=1/(1+x).

That length mapping is an assumption. Finding position-dependence after inserting it is not evidence that Obelisk has this coupling. The useful question is instead which compact descriptions preserve the known response, and which matched cases expose their loss of information.

Constant, affine, quadratic and discontinuous positive coupling fields supply diagnostic controls. They are alternative declared mechanisms, not a claim that one A must permit every material law. The batch uses 600 fixed configurations, exact rational arithmetic for static comparisons, and analytic exponentials for source-off trajectories. No fitting, training or empirical observations are involved.

## 4. What the first batch establishes conditionally

### A centroid has a definite domain of usefulness

For nonnegative energies with total E>0, define excitation centroid mu and energy-weighted variance s². A standard moment/Taylor expansion gives the following exact or bounded results; these are not newly discovered Obelisk laws.

| Coupling over the allowed support | Instantaneous response information |
| --- | --- |
| Constant | Total energy is sufficient |
| Affine | Total energy and excitation centroid are sufficient |
| Quadratic | Adding variance is sufficient |
| Smooth, more general | Curvature and spread control the error of centroid reduction |
| Discontinuous across the kernel | Smooth small-kernel bounds do not apply |

These statements concern all admissible energy allocations on the declared support. Restricted families, including a single excited compartment, can need less information. The relevant condition is the coupling's values on the support, not a universal assertion about its formula everywhere.

For the inverse-distance witness, two patterns have the same total energy, mass center, excitation centroid and physical extent, but power is **1 versus 16/15**. Energy placed at the middle and energy split between the ends are not interchangeable under curved coupling. A second pair also matches variance and the third central moment, yet gives **61/60 versus 64/63**. A few spatial moments are useful approximations, not automatically exact sufficient statistics for every response.

### Correct now does not imply predictive closure

Under the affine diagnostic coupling, two states share total energy, centroid and initial power **4**. At normalized time 1, retained energy is **0.2706705665 versus 0.3052151588**. Their initial summary predicts the initial output exactly but not the later trajectory. The missing spread enters the evolution of the centroid and therefore future power.

This is a particularly cheap discriminator: match the proposed state description, not merely the initial reading, then observe a later response under the same mechanism and inputs.

### Small kernels can justify approximation—but only locally

For g=1/(1+x), the centroid approximation has the bound

$$
0\leq P-Eg(\mu)\leq \frac{E s^2}{(1+x_{min})^3},\qquad x_{min}>-1.
$$

Here x_min may be the smallest compartment position; using only energy-carrying support can tighten it. A second-order correction has a similarly checked bound using the absolute third central moment. The controlling feature is **variation of the coupling across the kernel**, not cone height alone.

In the declared symmetric example at center 1, R/H=0.4 gives **4%** relative error using energy and centroid, reduced to **0.16%** by including spread. At R/H=0.025 the corresponding errors are **0.015625%** and **0.00000244140625%**. These are exact consequences of this selected coupling and pattern, not general accuracy guarantees or adopted tolerances.

A contact-step negative control defeats the claim that small R/H is sufficient by itself. For a kernel that keeps straddling the contact, centroid relative error remains **9/11** as size shrinks. The labelled follow-up confirms this under both threshold conventions and with the centroid moved off the exact threshold. A kernel shrinking about a fixed center away from the interface would eventually lie on one side; we do not claim every small kernel fails.

### Apparent center movement need not be material movement

Under passive differential loss,

$$
\dot\mu=-\operatorname{Cov}_{e}(x,g).
$$

With decreasing coupling, energy is depleted faster on the more strongly coupled side, so the excitation centroid shifts toward the weaker-loss side. In the matched inverse-distance example it changes from 1 to **1.0662743942** at time 1, while every mass remains stationary. This is differential depletion, not migration, attraction or a force from A. Constant coupling gives the expected no-drift null.

## 5. A constructive alternative: summarize response modes, not just spatial centers

The post-review check gives a useful positive construction. In the two-rate contact model, group the energy in compartments with rate 1 and the energy in compartments with rate 10. Those two amounts obey a closed pair of decay laws. Different spatial patterns—and even different excitation centroids, **3/4 and 9/8** in the checked example—can have identical group totals and identical aggregate energy trajectories.

That suggests a candidate **response-mode bridge**: retain how much occupies each dynamically distinct channel, rather than assume one location summarizes everything. It is exact here because rates are equal within each group and there is no internal exchange. It does not define modes as Obelisk rays, cells or L2 components.

Finite-state scope matters. Starscream's review correctly distinguishes instantaneous readout from future prediction, but its statement that no finite moment list closes affine dynamics is too broad for this fixed five-position system. Five raw moments recover all five energies through an invertible Vandermonde system; the follow-up verifies recovery exactly for all eight patterns. This assumes known distinct positions and exact moments; it does not establish good numerical conditioning or recovery from noisy observations. The no-uniform-finite-summary issue concerns unrestricted distributions/support. We retain that qualification rather than adopting an unnecessarily pessimistic conclusion.

## 6. What is genuinely exploitable next

The low-hanging work is preservation and intervention testing, not a larger catalogue of metaphors.

1. **Highest-value next experiment: add conservative internal exchange to this same small system.** Keep A, boundary couplings and initial rate-group totals fixed. Compare different internal energy arrangements. Test whether the two response-mode variables remain predictively closed under a symmetric exchange network, and whether an asymmetric network breaks that closure. This asks what internal organization actually needs to enter the state. It requires neither a new lab stack nor a claim about real kernels. This follow-up is proposed, not executed.
2. **In the model-native geometry branch, compare mean-based and constraint-preserving summaries separately.** Reuse existing polarity/extreme-constraint work. A centroid preserving a reading-like mean is not evidence that it preserves all opposition or admissibility relations. Do not silently make activation alter—or fail to alter—shape.
3. **Only then test transfer to another A or physical constitution.** Keep the response's meaning and units explicit, and ask which correspondence survives without redefining the target. Same numeric scale or same cone outline is not transfer evidence.

The semantic decision worth bringing back to the user is not which arbitrary formula looks elegant. It is **what an expression must preserve: an average contribution, a constraint relationship, a predictive state, or explicitly separated outputs**. We can explore the consequences of each in parallel without prematurely making one carry all the others.

## Evidence, review and limits

The [protocol](protocol.md) and [configuration](configuration.json) precede the main batch. [check_bridges.py](check_bridges.py) retains 600 configurations and 3,284 implementation assertions; [results.json](results.json), [grid.csv](grid.csv) and [grid.json](grid.json) expose the outputs. Starscream's [independent derivation and exact checks](review/review.md) support the conditional mathematics. Numerical passes verify implementation of those relations, not their physical applicability to Obelisk.

The [labelled review follow-up](review-followup.json) retains 40 checks, 20 contact sensitivities, exact finite-state reconstruction and rate-bin closure. It preserves the original batch byte-for-byte and records the review qualifications. Zero-spread patterns are labelled degenerate: 375 of the 600 grid cases have nonzero spread. The variance correction is N/A at the discontinuity, never silently set to zero.

The separate [native geometry probe](native-geometry-results.json) compares exact fractions with the existing predicate implementation. Its first package-level import failed because this shell lacks installed distribution metadata. The successful retry loads the unchanged, dependency-free geometry source directly; this is a source/predicate test, not an installation or whole-package acceptance test. Both logs are retained.

No result identifies L2 with power, establishes the physical meaning of A, selects activation weights or an activation-to-shape relation, or validates a real system. The advance is a set of conditional, inspectable obligations and positive constructions for specifying a bridge instead of guessing one.
