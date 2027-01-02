# Exact interpolation with one switching row

The [two segments](FRONTIER.md) each join policies L and R which differ at just one warm start s. This permits a stronger realization than time sharing. For **any rational fraction α** of the way from L to R, use a single accumulator. It only changes on visits to s. Choose the R tree on the indicated fraction θ of those visits.

    l = stationary mass of s under L
    r = stationary mass of s under R
    θ = αr / ((1−α)l + αr) = u/v in lowest terms

Start with residue 0. Add u to the residue at each visit. On reaching v subtract v and use R. Otherwise use L. This decision occurs before the first reading. The [Lean invariant](Rotor.lean) gives 0 ≤ nθ − count(R) < 1 at every visit count n. No coin, observation, reset or movement is required for this decision.

| Segment | Switch row | θ for the midpoint | Bits of residue | Error in cumulative expected turns | Error in expected event count |
|---|---:|---:|---:|---:|---:|
| A → M | 2936 | 0.50001140945 | 629 | < 0.771 | < 0.0112 |
| M → B | 759 | 0.49999087208 | 629 | < 0.780 | < 0.0149 |

Error bounds apply to **all** interpolation fractions and warm horizons, from any legal start. They are absolute deviations from horizon times the target averages, with no claim about random fluctuations on individual runs. For α = 1 use R directly, including for hard elimination at B. The intermediate regulator is a mathematical controller with [reference arithmetic](rotor.py). It is separate from the fixed packed image of B. The midpoint needs 79 bytes if the residue is tightly packed, plus two immutable constants, code and the alternative decision subtree. A single visit uses a 630-bit temporary at most, a comparison and at most one subtraction after addition. A rational with a larger denominator can require more memory. The instrument objective charges reads and movements only.

## Why visit weights require correction

For either reward, let x and y be its biases under L and R, and let Δ = gR − gL be the difference of mean rewards. In the L balance equation replace the action at s by R. The residual (immediate reward + expected next bias − bias − gain) becomes Δ/r since multiplying by R's stationary law cancels the biases and all other rows. Conversely the L action has residual −Δ/l against the R equation.

Use bias (1−α)x + αy and the same interpolation of gains. The residual vanishes outside s. Each L visit gives −αΔ/l and each R visit gives (1−α)Δ/r. The stated θ cancels the drift exactly. Using α directly fails at every interior point here since l and r differ. On any trajectory the sum of these conditional residuals is bounded by |Δ| / min(l,r) using the accumulator invariant. Taking expectations and telescoping adds at most max(span x, span y). This proves the table and gives O(1/N) error in each expected average. Bounded martingale differences again give almost sure convergence.

[Exact audit](rotor.py) checks stationary balance, all signed row totals, the supporting equations, the off-policy residuals for both rewards, and the failure of naive mixing. It runs 60,000 updates across six settings. [Constants and bounds](evidence/regulator.json) use exact rationals. The result uses standard average-cost bias equations and deterministic rounding. Its specific content is the single-row implementation and finite error constants on this instrument.
