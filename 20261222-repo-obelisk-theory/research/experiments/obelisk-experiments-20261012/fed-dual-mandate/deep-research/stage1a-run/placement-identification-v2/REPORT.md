# Placement identification v2

**Result: height has no finite scale under the current anchor procedure. The legacy fit check accepted that failure. A tested successor check now rejects it.**

Zero model requests. No saved reader data was refit. A is fixed and was not fitted. No frozen input or earlier result was changed. Evidence: `IDENTIFICATION-RESULT.json`, sealed by `INPUT-FREEZE.json` before computation.

## Why height has no scale

- The fitter writes each position as `s = x / beta`. H0 is fixed at 0, so it adds nothing to any row. **Beta enters only rows that contain A.**
- Theory places A at the apex and reserves the apex for A. No expression can occupy it. The reader prompt states "The fixed reference A is H1" (line 2 of both placement prompts).
- OpenAI and Anthropic ranked A strictly higher in **17 of 17** scoreable comparisons; 3 were insufficient. Their reasons cite A's role as the ends.
- DeepSeek gave 2 ties and 1 "A lower" out of 10. Its "lower" response contradicts its own reason. Its ties treat stated goals as constitutive role, which is the known height/fidelity confound.
- When A never loses or ties, increasing beta always raises the likelihood. No comparison set of this kind can stop that.

## All four saved e2e-v1 axes

An exact linear-program test (Albert–Anderson existence condition) shows that **no axis has a finite maximizer**.

| Axis | Cause | Legacy record |
|---|---|---|
| Height | A wins 9/9; beta → ∞. Separately, u91's only scored row is a loss (Anthropic j008, already diagnosed as unsupported). | success, beta 66.8 |
| Departure | 20 rows fit one ordering with ties and no reversal. Too little variation, not shown to be structural. | success, beta 68.1, "positive definite" |
| Global/local | Pole anchor wins 8/8; position term also improves. Cause not separable at 18 rows. | success, beta 68.5 |
| Output/input | Same. | success, beta 68.7 |

The legacy check needs only a small gradient with beta inside its box. Along a separation ray, the gradient vanishes before the cap. The `1e-8` eigenvalue tolerance also labelled the separated departure fit "positive definite". No point was admitted from these fits, so no released result is wrong.

## Successor check

`fit_guard.guarded_fit` tests existence first, then flat (unidentified) directions, then runs the unchanged fitter and its legacy box check. It returns `no_finite_maximum`, `not_identified`, `optimizer_failed`, or `finite_maximum`. A passed check is a numerical precondition only. It is not placement admission, calibrated uncertainty, or interval validity. Future fits must use it. `preparation-v2/full_graph.py` is unchanged.

Tests: 14/14 successor tests passed, including a reproduction of the legacy false pass on a known fixture. The unchanged earlier suites also pass: `test_separation` 8/8 and `test_fit_rows` 1/1.

## Fixtures on the preregistered Stage 1a height graph

Degree-24 calibration graph, about 439 A rows per replicate, 20 replicates per regime. These are software fixtures, not semantic truth.

| Simulated reader behaviour | No finite maximizer | Legacy check passed | Height error, items / P-layer references |
|---|---|---|---|
| Preparation generator (A sometimes loses) | 0/20 | 6/6 | +0.006 / +0.038 |
| A always wins | 20/20 | 6/6 | −0.431 / −0.763 |
| A always wins; P-layer ties 5% | 10/20 | 6/6 | −0.340 / −0.597 |
| A always wins; P-layer ties 20% | 0/20 | 6/6 | −0.273 / −0.473 |
| A always wins; P-layer ties 40% | 0/20 | 6/6 | −0.252 / −0.431 |

A larger graph does not help. Ties with A restore a number but not a valid scale. Breaking separation through A is therefore necessary for a finite scale, but not sufficient for a valid one. This refines the "required next information" in identification-v1.

These numbers reproduce, exactly, the exploratory scratch run preserved in `exploratory-scratch/`.

## Interval evidence

Every admitted height midpoint answer is insufficient (4/4). Departure midpoints were answered by every reader.

**Erratum to the saved `findings.interval` text:** DeepSeek answered **two** height midpoints, not one: `placement-fresh-v1` and `placement-axis-batch-v1/height`. Both chose "closer to A". Both reasons cite stated goals ("states the mandate ends"; "explicitly promotes the H1 ends"), which is the fidelity confound. The rows in `saved_interval_answers` are correct and control. The result file is write-once and was not edited.

## Limits

This is a structural and numerical diagnosis on exposed synthetic material. It supplies no coordinates, calibrated region, interval validity, reviewer qualification, or Stage 1a completion. How height obtains a scale is a scope decision recorded in `DECISIONS-AFTER-RESEARCH.md`.
