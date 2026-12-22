# Test 1b: edit verification and saved-data feasibility

## Closing verdict

**Edits: substantive pass, with a minor protocol-coverage qualification. Load-bearing “orders, not graded differences” claim: fail as stated. Cheap kill: partial sensitivity work is runnable now; the full Blocks 2–3 interval test is not established as runnable on saved data alone.**

The corpus contains numeric reader scores, derived coordinates and magnitudes, and categorical midpoint/equal-difference answers—not just pairwise orders. That does **not** establish interval validity. It does mean that “cannot support equal-difference at all” is too strong, and that some diagnostic work can use existing data. Numeric availability, statistical identification and independent interval validation are three different questions.

Read-only review, 2026-11-04. Only this new note was written. No reader/model requests, historical-analysis replication, or sensitivity refits were performed.

## Source identity and current path problem

The audit's literal root `obelisk/experiments/obelisk-experiments-20261012/` is absent from the assigned workspace at inspection time. I located and read the requested export at:

```text
/Users/will/Developer/obelisk/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012/
```

Below, **D** means that absolute root plus `fed-dual-mandate/deep-research/`. All five requested artifacts there have SHA-256 hashes **identical** to the corresponding entries in the previously saved workspace [mapping](../runs/experiment-path-provenance-20261104/mapping.json). Thus this is a content-identity check, not an assumption that a similarly named export is equivalent. The audit links nevertheless need another relocation correction or a restored workspace source mapping; this review did neither.

## 1. Per-edit verification

Locators refer to the inspected [empirical audit](empirical-audit.md).

| Claimed revision | Verification and exact text | Verdict |
|---|---|---|
| Separate identification/admissibility from interval meaning | L108: “Test 1 — Is the repaired placement procedure admissible for numerical release?” L120: “Pass means admissible for numerical release **only**; it does not authorize distances, angles, derivatives or a geometric arm, which require Test 1b.” L124: “Test 1b — Does an identified number carry interval meaning?” | **Pass.** Test 1 remains, reframed; Test 1b is added, not a literal replacement of the Test 1 heading. |
| Designed-distance triples | L138: “Use triples at (x, x+d, x+2d) over several d. Ordering success is not counted; an ordinal-only system can order these perfectly.” | **Pass as proposed design**, not evidence that such saved triples exist. |
| Affine versus monotone rival | L139: “Fit an affine recovery and a monotone alternative under equal complexity control chosen in advance.” | **Pass.** |
| Gauge/reference swaps | L140: “Re-run with a legitimate alternative anchor, different admissible priors, and a data-only arm where feasible.” It requires “difference estimates, not just order” to remain within tolerance. | **Pass as text; saved-data feasibility overclaimed below.** |
| Coverage and repeatability | L141: “Nominal 95% intervals must cover the criterion value at the preregistered exact-binomial rate” and “Independent re-collection on held-out items must give between-run variation of differences consistent with the reported interval width”. | **Pass.** |
| Designed bridge | L126: “This is the bridge no gate currently carries, and it is a separate study from identification: a procedure can recover finite, stable numbers and still license only order.” L147 requires equal-difference tolerance, affine/monotone comparison, swap stability, coverage, repeatability and two families passing. | **Pass as a protocol sketch**, not an executable/preregistered study or result. |
| Fixed-ray version qualification | L63: “the fixed-ray framing is Run 1's own theory version, not a current requirement. The later cell model withdraws the fixed-ray restriction”. The paragraph retains composition controls without restoring that constraint; L97 likewise says stable-identity replay “does not assume a fixed ray.” | **Pass.** This agrees with the cited theory audit finding 4; I did not independently re-prove the theory history. |
| Ordinal work independent of Test 1 | L106: “The ordinal branch — Test 2, then a Test 3 arm on order-only outputs — does not wait on numerical work and is not blocked by a Test 1 failure.” L122: “Failure of this gate blocks numerical release only; ordinal work proceeds.” | **Pass.** |

**Issue-thread wording not fully realized:** “one rival per block” is not literally implemented. L135 maps R2 to affine/monotone, R3 to swaps, R5 to coverage/repeatability, and R4 to transport to held-out real material. But the four numbered design blocks do not specify a distinct real-material transport arm for R4. Held-out repeatability in block 4 is not itself a designed-to-real transport comparison. This is a small design-completeness caveat, not absence of the requested bridge.

The thread's assertion that the bridge is *genuinely uncrossed rather than merely undesigned because the artifacts hold only orders* does not survive the field audit below. The document actually makes the narrower but still inaccurate claim about the “saved order-release artifacts” at L149.

## 2. Artifact field audit

### A. `D/real-data-v1/run1/RESULT.json` — both graded numbers and categorical material

The `"pools"` object is keyed by item ID. For `"x5c718ca6"` it contains:

```json
{"n":3,"departure_narrow":0.0,"departure_narrow_sd":0.0,
 "departure_broad":0.0,"M1":0.25,"M3":0.25,
 "M4":0.29388888888888887,"M4_sd":0.10549559700600931,
 "band_probs":[0.033,0.727,0.193,0.04,0.003,0.003],
 "bands":[2,2,2],"scores":[29,20,25],
 "dir_mean":[0.6666666666666666,0.16666666666666666],
 "dir_stat":9.694999865129084,"direction_resolved":true,
 "angle":14.036243467926479}
```

Types: `"scores"` and `"bands"` are integer arrays; means, SDs, probabilities, angle and mapped measures are floating-point numbers; `"direction_resolved"` is boolean. `"states"` additionally contains numeric `"gap"`, `"iota"` and `"mean_share"` under measures such as `"M4_narrow"`. `"agreement"` contains numeric `"alpha_score"`, `"alpha_band"`, etc.

This is not merely an ordinal analysis of otherwise unused scores. `analyze_run1.py` L67–74 explicitly defines `"M3"` from median numeric scores divided by 100, `"M1"` from bands and `"M4"` from probabilities, then uses these in placements and state summaries.

Reader-level confirmation: `D/real-data-v1/run1/execution/run1-b00/openai/answer.json` has `"batch_id"` and `"judgments"`; its first row has `"height_score":29`, `"height_band":2`, `"height_probs":[0,88,11,1,0,0]`, `"global_local":2`, `"output_input":0`, and categorical `"departure_narrow":"none"`, `"departure_broad":"none"`. `instrument.py` specifies a 0–99 height score and −2…2 direction ratings. These are graded elicited ratings, not externally validated metric distances. Departure categories are numerically mapped downstream; that mapping does not create interval truth.

### B. `D/real-data-v2/run-b/ANALYSIS-B.json` — numeric fitted magnitudes and diagnostics, plus statuses

Actual keys include `"G0"`, `"G1"`, `"G2"`, `"coverage"`, `"cutpoints"`, `"G3"`.

- `"cutpoints"."c"` is a float array `[-5.701583156817375,-3.8260858103282445,-0.5935477794169328]`; `"theta_lo"` and `"theta_hi"` are floats. `"cutpoints"."h"` maps 180 content IDs to floating-point fitted values, e.g. `"C-1073":-0.19414592393496843`.
- `"G3"."angle_deg"` maps IDs to floating-point angles, e.g. `"C-1073":224.02766917576363`.
- `"G2"."height"` contains numeric `"slope":1.081823543251285`, `"brier":0.27078129121376554`, `"brier_skill":0.5466596282274294`; `"classes"` contains numeric `"bias"`, numeric-array `"ci90"`, integer `"n"` and boolean pass flags. These quantify prediction of reader comparison outcomes, not known semantic distances.
- `"G0"` contains string statuses: pooled height/global-local `"finite_maximum"`, separate-family fits `"no_finite_maximum"`; `"ideal_order_violations":22`, `"pass":false`.

Supporting `FIT-B.json` contains `"scores"` objects, numeric `"beta"`, `"position_bias"`, `"tau"` and `"gradient"`. In contrast, the raw B judgments are categorical pairwise choices: an inspected `execution/B1-global_local-0118/deepseek/VALID.json` has `"result"."pairs"."P01"."answer":"first"`, with `"spans"` and `"reason"`. `fit_b.py` specifies a Davidson comparison model and fixed anchors. Numeric latent outputs therefore exist, but their interval interpretation is conditional on that model and anchoring—not independently observed distance truth.

### C. `D/real-data-v2/run-c/ANN-REPORT.json` — numeric reliability statistics, not item-level graded coordinates

`"controls"` contains integer `"correct"`/`"presented"` and boolean `"passes"`; `"fields"` contains `"q1"`, `"q2"`, `"q3"`, `"q4_reach"`, `"q4_later"`, `"q5"`, `"q6_mixed"`, `"q7_changed"`, `"q7_contingency"`, `"q7_scheduled"`.

Each field has floating-point `"alpha"`, a float-array `"ci95"`, a string `"use"`, and boolean `"fails"`. Example: `"q7_changed"` has `"alpha":0.5341370185239636`, `"ci95":[0.4229426995384442,0.6358110455019104]`, `"use":"fails"`, `"fails":true`. Top-level `"units":316`, `"moments":57`, `"moments_with_A1":30`, `"moments_with_MC1":52` are counts; `"A3_T5a":"abstain (N7)"` is a string.

This report contains numbers, but they are reliability estimates/counts, not item-level distances. It cannot supply an independent equal-spacing criterion merely because alpha is numeric. This inspection does not assert what every underlying C annotation file contains.

### D. `D/stage1a-run/placement-order-release-v1/REPORT.md` — orders **and recorded interval-task judgments**

The opening disclaimer is accurate: “It gives no coordinates, no interval meaning, and no qualification.” But the report also has a section explicitly titled **“Interval tasks: recorded, not interval evidence”**, listing midpoint and equal-difference responses. Examples: admitted height midpoint answers are insufficient; departure midpoint answers are closer to S-O; departure equal-difference answers say the purpose gap is larger.

Its backing `ORDER-RELEASE.json` has `"judgment_rows"` (290 rows): **240 `"pair"`, 20 `"midpoint"`, 20 `"equal_difference"`, 10 `"repeat"`** under `"task_kind"`. Row keys include `"run"`, `"reader"`, `"id"`, `"axis"`, `"display"`, `"response"`, `"reason"`, `"citation_ids"`, `"quotes"`, `"evidence"`, `"roles"`, `"relation"`, `"release_kind"`.

A height midpoint row has `"display":["H0","u17","H1"]`, `"response":"insufficient"`, `"release_kind":"interval_record"`. An equal-difference row has `"display":["u17","u42","u17","u68"]`, `"response":"equal_distance"`. Thus even this narrowly named artifact is **not pairwise-orders-only**. Responses are categorical gap judgments, not numerical distance magnitudes or successful equal-spacing validation. `"admitted_expression_coordinates":0` and `"interval_validity":false` remain explicit.

### E. `D/stage1a-run/placement-identification-v2/REPORT.md` — numerical diagnostics, fixtures and saved interval responses

The report includes numerical beta estimates (66.8, 68.1, 68.5, 68.7), simulated recovery errors, tie rates and counts; these are estimator diagnostics, not admitted semantic coordinates. It says “No saved reader data was refit” and disclaims interval validity.

The backing `IDENTIFICATION-RESULT.json` has `"saved_e2e_v1_axes"` with `"fixed_coordinates"`, `"finite_maximum_possible"`, `"improving_direction"`, `"legacy_saved_fit"`, etc.; `"fixtures_stage1a_height_graph"` includes numeric `"legacy_betas"`, `"mean_P_ref_height_error"` and `"mean_item_height_error"`, as well as boolean/status fields.

Crucially, `"saved_interval_answers"."rows"` contains **22 rows: 11 `"midpoint"` and 11 `"equal_difference"`** under `"kind"`, with `"items"`, `"response"` and `"reason"`. `"items":["H0","u17","H1"]` is a recorded triple; another row has `"items":["u17","u42","u17","u68"]`, `"response":"second_larger"`. The report's erratum correctly says two DeepSeek height midpoints were answered. These records partly overlap the order-release inputs and are not independent replication.

## 3. What can run cheaply today?

### Runnable without new reader requests: sensitivity and constraint checks

1. **Numeric transformation sensitivity:** use Run 1 `RESULT.json` `"pools"` (and the underlying `execution/*/*/answer.json` rows plus `ITEMS.json` for item context). Apply prespecified monotone transforms to scores and examine which conclusions about differences, averages or geometric summaries change while order survives. This demonstrates dependence on scale assumptions; it does **not** compare against an independent true distance.
2. **Existing interval-response compatibility screen:** use `ORDER-RELEASE.json` `"judgment_rows"` and `IDENTIFICATION-RESULT.json` `"saved_interval_answers"."rows"`, retaining reader, axis, display and response separately. These support checking candidate coordinate predictions against recorded midpoint/gap constraints and identifying abstentions/confounds. Much of the departure contrast is zero-gap versus endpoint/full-departure, which cannot discriminate affine from many nonlinear monotone alternatives. Height has insufficiency and disagreement, and no admitted finite scale. This is diagnostic, not a powered interval qualification.
3. **Model-based gauge/anchor sensitivity refits:** B's `execution/*/*/VALID.json`, `KEY-B-COMBINED-POSTCLOSE.json`, `fit_b.py`, `FIT-B.json` and `analyze_b.py` provide categorical comparison rows, mappings and a fitter. Alternative numerical constraints/priors can be investigated on the same observations. `FIT-B.json`/`ANALYSIS-B.json` alone are not sufficient raw input for arbitrary refits. Finite pooled estimates do not repair the failed separate-family gate. This review inspected the data loader and a raw record, but did not verify execution/dependencies or implement such refits.

### Not runnable as the full proposed Blocks 2–3 test on these saved data alone

There are **recorded triples**, but I found no qualifying bank of independently keyed, positive equally spaced designed distances `(x,x+d,x+2d)` over several d with matching saved judgments. The existing height triple is not independently known to be equally spaced. A 0–99 rating and fitted comparison coordinates are not substitutes for that criterion. Pure pairwise orders alone cannot distinguish arbitrary monotone recodings from affine interval structure without additional assumptions; a fixed probabilistic comparison link adds model-based constraints, not independent semantic calibration.

A numerical gauge change is not the same as changing the **semantic reference**. Reusing answers to “departure from A” as though they were judgments relative to B changes the question without observing its answer. The inspected records do not establish a matched alternate-reference judgment bank. Consequently L149's “Block 3 needs no new collection” is unjustified unless narrowed to a computational gauge/prior sensitivity diagnostic under an unchanged semantic reference.

**Collect/specify:** an independent criterion and explicit unit; nonzero equally spaced triples across several d and two prespecified families; associated graded responses or midpoint/equal-difference judgments with item, axis, family, reference, display and replication IDs; matched judgments under any substantively changed reference; held-out real-material transport cases; independent repeat collection; criterion-linked uncertainty/coverage with enough triples for the declared precision. Existing items can be reused where appropriate, but a newly asserted equal-spacing key cannot be treated as historical independent ground truth.

**Feasibility verdict:** partial diagnostic bridge work is possible today. The claim that no gap evidence exists is false; the claim that full interval qualification is already possible is also unsupported. No saved-data cheap-kill result was produced by this review.

## 4. Quick overreach pass and recommended correction

- **Correct L149:** both the “orders, not graded differences” assertion and unconditional no-collection claim overrun the artifacts. Suggested replacement: “Saved data permit numerical transformation and gauge-sensitivity diagnostics, and include limited midpoint/equal-difference responses. They do not yet establish independently keyed equal spacing or matched semantic-reference swaps; those parts require additional criterion design and, where the judged question changes, collection.”
- **Keep the negative measurement conclusion**, but justify it by failed identification/family gates, inadequate or confounded interval answers, and absent independent calibration—not by nonexistence of numeric/gap fields. The audit itself already acknowledges raw numeric scores at L57 and positive probability calibration at L84, making L149 internally misleading.
- **Repair current source locators.** The prior link checks were real recorded checks, not proof of current resolution. Five requested files now resolve only at the recovered absolute root above; their identity with previously inspected sources is verified.
- **Clarify R4 transport arm** before treating “one rival per block” as a completed design.
- No further material overreach was found in the sampled B/C numerical summaries, identification disclaimer or order-release scope. This is not a renewed full-corpus audit or independent replication; unsampled source claims and preregistration chronology remain outside this check.

## Verification record

Parsed the five requested artifacts where JSON, plus both backing placement JSON files and one Run 1/B reader record. Checked numeric examples, row-kind counts and five content hashes programmatically against the saved provenance mapping. Read the revised audit and the integration review; checked the version-qualification citation in the theory audit. No source or audit edits.

| Requested artifact, relative to D | SHA-256, matching prior mapping |
|---|---|
| `real-data-v1/run1/RESULT.json` | `f507bd852829cb99e87a2c94ed9729672f4f44f7cf1793c758fe78b84a4a851c` |
| `real-data-v2/run-b/ANALYSIS-B.json` | `dbf9fbd8adb93b0c3c90410d55de79b1ae503a75f6bdc24da8e722f8065a5824` |
| `real-data-v2/run-c/ANN-REPORT.json` | `6cf078b38849fed9eb6d3e123cb31bc23b08a0ae44414fd062c7e6a62019323b` |
| `stage1a-run/placement-order-release-v1/REPORT.md` | `22f0d1797738bff08c79d935346520eb62142fb6163acc2873dbc0832daf8e19` |
| `stage1a-run/placement-identification-v2/REPORT.md` | `4a812366cd388f93f8ce41c23d40f7ba256ce8d823f4190e3d12ab1e374b4745` |

Confidence is high on field contents, quoted edits, artifact identity and the narrow rejection of “only orders”; moderate on feasibility beyond these inspected inputs because no refit was run and no exhaustive alternate-reference search was undertaken. Please attach contrary data or scope objections beside this note before treating the missing-data finding as corpus-wide.
