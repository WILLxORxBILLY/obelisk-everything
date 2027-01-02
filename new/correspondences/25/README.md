# Correspondences 25 · Six contacts force exact comparison

[The construction](Six.md) · [Sharp lower bound](Five.md) · [Private reset and physical identity](Source.md) · [Sources](Sources.md) · [Replay](Replay.md) · [Handoff](Handoff.md) · [Download](release/Obelisk-Correspondences-25.zip) · [Four plates](Plates.pdf) · [Interactive atlas](atlas.html)

**Six raw contacts are necessary and sufficient for a universally sound heralded trial** in the stationary closed hidden-qubit model of [47f4e89b](../24/README.md), with signed pair gates and measurements, fresh paired ancillas and classical feedback. Success is announced and exact. Failure is detected before touching the payload. The supplied controller can repeat with no private reset. The construction succeeds with probability 1/17 per trial independent of the incoming memory. Early rejection gives **70 raw contacts in expectation** per delivered comparison. This expectation is an upper bound on optimum cost.

The previous obstruction remains true for every sequence of comparisons and simultaneous flips alone. Its two products have different image lines modulo five. The new device makes coherent **sums** of products with signed coefficients by interleaving three paired preparations and selectively reading them.

![Contact diagram](schedule.svg)

## How the algorithm found the six slots

Apply [Algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md#L1323) to the failure in Papers 24. See the [32 words and F1–F22](Register.md).

1. **Formulate and strip.** X consists of stationary reversible completions of the same retained comparison. S gives the two sharp operands and their F2 disagreement. The target T includes future interference and reuse. Sharp XOR alone has the old F16 collision between a coherent comparison and a detector storing both occupations forever. Supply the finite closed interface explicitly. Price occurrences and records separately from native word counts.
2. **Identify the exact missing distinction.** F15 requires that a later crossing see the right sign. For a selected output, every amplitude orthogonal to the desired state must vanish for every hidden update. Unfold any fixed measurement transcript into words indexed by the unobserved first occupations. The permitted paired operations force nonzero history amplitudes to have equal magnitude on a binary affine support. Reducing phases modulo $1+i$ turns cancellation into a finite binary kernel question.
3. **Force the threshold.** At five contacts the only nonzero kernel weights are 6, 6 and 12. None is a power of two. At six exactly three affine supports pass, of sizes 4, 8 and 16. Read the eight surviving words as columns of a history table. The six slots are $x,y,\bar x,z,\bar y,\bar z$. They use only three occupations and their otherness against 1. This is how the order is obtained. An adjacent swap actually fails.
4. **Lift and compose.** The all-minus signed sum vanishes by a two-by-two matrix identity. Its other seven Walsh components exhaust the probability. In each setting, retain a nonempty subset of variables and test the rest for minus. Fold the live occupations by XOR using free pair reads. The unwanted output sign always picks out exactly the vanished component. Its partner can vary. The selector covers all seven partners without learning which hidden matrices are present. Apply the resulting state to the four data endpoints, perform the known signed correction and restore the auxiliary pairs.
5. **Challenge the source claim.** Operational return on the declared data wires is exact. A particular setting even restores the hidden qubit for the earlier counterexample. The identity of an unobserved material carrier still fails F16. Replacing a carrier inside every exposed cut leaves every continuation unchanged.

![Interference plate](spectrum.svg)

## What changes for the exceptional turn?

* For 197 on 013578 the earlier two-comparison factory now takes at most 140 raw contacts in expectation. On opening link 92 the complementary 2469 implementation takes 70 and avoids the marked 78 pair. These are constructive costs under the reported wiring. The six-contact minimum concerns the comparator from scratch.
* For the explicit quaternion obstruction the selective branch 101 has private action $-64I/125$ and success probability $4096/15625$ when using its report-independent updates. Both the cat and the private state return exactly on that attempt. Other devices can have zero probability in that setting. Independent knowledge of a physical source cannot be obtained from these amplitudes.
* A general three-level memory requires at least ten contacts for the same universal task. No single exact finite-stopping compiler can cover every finite dimension with no bound. One hidden level of additional capacity can therefore invalidate the six-contact certificate.

**Scope.** Physical occurrence, bounded worst-case success time, material provenance and free phase calibration remain unproved. The proof assumes a real sharp contact, no finer leakage, calibrated signed pair operations, isolation and a controller. No external experiment was run.
