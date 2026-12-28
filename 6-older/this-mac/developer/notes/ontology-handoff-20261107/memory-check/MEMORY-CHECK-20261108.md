# Memory check on the BLM record, 2026-11-08 (agent-written)

Ruling served: Billy, 2026-11-08, "it fucking obviously needs to carry memory across moments."

A descriptive check, not a fitted model: does the record itself show memory across moments? Run on the development rows only (time_to up to 2021-01-01, the first part of the frozen chronological split in `../../cone-model/ml_pipeline/`); the validation and holdout rows were not read. Script: `persistence.py` here, run with `/Users/wrm/Developer/boyd-jeff/.venv/bin/python persistence.py`.

## Result

| Question | Same fact, consecutive moments | Reference |
|---|---|---|
| (a) Cosine between consecutive octant-mass change vectors Δq_t and Δq_{t+1} | n = 18, mean 0.354, median 0.909, 67% positive | change vectors of different facts: n = 229, mean 0.085, 54% positive |
| (b) Correlation of consecutive angular displacements of a fact's weighted mean about the centre | n = 20, correlation −0.120, 45% same sign, typical step 21° | none needed; near zero |

## Reading

- **Mass movement carries memory.** A fact that moved its mass in some direction between two slices mostly keeps moving the same way at the next slice (median cosine 0.91). Change vectors of unrelated facts show no such alignment. A first-order operator on the current masses cannot see this, because it conditions on where the mass is, not on where it was going. This is the signature of the one-parameter memory form: Δq_{t+1} = φ Δq_t + noise, with φ > 0, a state extension by the previous slice.
- **Direction about the axiom does not.** Angular steps of the mean position are uncorrelated from one moment to the next. So the memory is in the radial and depth movement (toward or away from the axiom, up or down the constitutive axis), not in the direction around it. This runs against the active-matter expectation in report N, finding 3, that memory sits on orientation; on this record it sits on the mass flow.
- **Caveats.** Eighteen pairs from six facts; pairs that share a slice are not independent; a steady drift (a fact institutionalising over a decade) produces the same signature as momentum and the two cannot be told apart at this size. The check says memory is worth fitting, not what its coefficient is. Fitting φ, and testing it against stay-put on the validation rows, is a pipeline step under the existing process and is not done here.

## What this implies for the model

The least form that answers the ruling and the record together: state at a moment = (current masses, previous masses); step = the existing six-parameter per-axis walk applied to the current masses, plus one memory coefficient φ carrying the last change forward. Seven parameters. Testable as the earlier candidates were, time-ordered, against stay-put, which it generalises (φ = 0 and a zero walk is stay-put).

Note on counts: the record is 40 transitions from 7 facts, 33 with a predecessor (20 in the development rows, 6 validation, 7 holdout), per report L. The 18 consecutive pairs above are the development rows' lagged pairs with nonzero change on both sides.
