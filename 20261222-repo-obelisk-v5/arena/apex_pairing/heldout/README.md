# Held-out angle prediction from the sealed pairing contrast

**Conditional on decision 1.** This follows [the one-anchor four-pad experiment](../README.md) and uses the calibration protocol from [PR #43](https://github.com/WILLxORxBILLY/obelisk-v5/pull/43). It uses the 2,048-bin order-10 extension from #47 as its training set. The original order-5 forecast in #47 still fails its angular truncation test.

The calibration anchors are the 40°, 45° and 50° results for I−II on the exterior and interior. Both diagonal volume conventions are tested separately. All fits use the same 45° two-power basis on the respective sheet. The runner knows the geometry to assemble the stiffness matrices. It strips the angles from the response records, and the predictor uses only the opaque records and registered anchors. The angle labels enter when scoring the saved predictions. This is a held-out simulation in a declared family.

## Results

**Conditional on decision 1.** The exterior fit met both frozen criteria on all four rows. The interior interpolation met the 0.5° angular-error criterion on all four rows and missed the registered ±0.002 fit band on all four. The joint prediction likewise met the angular-error criterion but failed the registered two-coordinate rectangle in every case. The rows are two holdout angles under two numerical volume conventions.

| Target | Diagonal area | E fit | I fit | E angle | I angle | Joint angle | Frozen result |
|---:|---|---:|---:|---:|---:|---:|---|
| 42.5° | equal | -0.34891914 | 1.12964298 | 42.5140° | 42.6491° | 42.6475° | E pass, I and joint fail |
| 42.5° | integrated | -0.34895248 | 1.12953044 | 42.5134° | 42.6491° | 42.6474° | E pass, I and joint fail |
| 47.5° | equal | -0.38098564 | 0.87740546 | 47.4307° | 47.6326° | 47.6282° | E pass, I and joint fail |
| 47.5° | integrated | -0.38104998 | 0.87727867 | 47.4303° | 47.6325° | 47.6281° | E pass, I and joint fail |

The exterior maximum absolute angle error was 0.06973°. Interior fits fell below their registered centers by approximately 0.00845 at 42.5° and 0.00599 at 47.5°. After the fact: the registered midpoint is the chord of a convex calibration curve. The registered anchors' second difference (0.0573) implies a chord excess of about 0.0072, 3.6 half-widths, before any held-out solve. The ±0.002 width copied from #43 corresponds to ±0.035–0.044° on this sheet against ±0.30–0.32° on the exterior. The interior and joint failures therefore test the linear-midpoint band rule rather than the presence of angle information. Also after the fact, a quadratic through the three anchors puts both interior fits within 0.0013 (−0.00129, +0.00117) and inverts to 0.023° and −0.026° errors. The joint maximum angular error was 0.14745°. The projection weights exterior and interior equally in fit units. Since the interior fit varies more steeply with angle near these anchors, it has more influence on that projection.

The slope-blind mean and the fixed 40°, 45° and 50° rivals are a floor: the [band audit](check.py) guarantees their bands miss any record that passes its own band, so their zero coverage restates that the fits moved far from the anchors. The constant angle prediction was 45°, with 2.5° error on both targets. The fixed angle predictions missed by 2.5° or 7.5°. No rival used held-out tuning. After the fact, the stronger rival is a single-preparation reading with no pairing contrast: on the exterior, reading I lands inside the band at both angles (errors −0.32° and −0.245°), and reading II also lands inside it (−0.56° and −0.32°). So the exterior pass shows precision (0.014° and 0.069° for I−II), not angle information specific to the pairing contrast. #43's simpler exterior point-pad fit reached 0.080° under the same protocol. This test reads the exterior and interior sheets separately; #47's summed-sheet reading is not tested here.

All eight sheet checks passed the order-9→10 rule. The largest change in any held-out pairing contrast was 0.600%, below the frozen 2% allowance. Maximum linear solve residual over 84 responses was 7.54e−12. The prediction file was saved and hashed before scoring joined the label map ([manifest](manifest.json): raw, prediction, label and score hashes with UTC times, the #47 base commit 879e62f, and the resume of two interrupted M21 workers). The fit and band registration was committed locally at 10:38:13Z, before the solve began, and first pushed at 10:39:58Z, before any held-out record was complete. This is evidence for exterior interpolation at two tested angles in the registered isotropic sealed family. It leaves the stricter joint forecast failed and preserves #47's separate frozen angular-cutoff failure.

## Replay

From the repository, use NumPy and SciPy to run the evaluator. Use the optional Accelerate backend in [the parent replay](../README.md) for the full sparse solve. The four response files each hold both diagonal conventions. Keep the label file outside the raw response directory.

```sh
python3 arena/apex_pairing/heldout/evaluate.py calibrate /path/to/apex-pairing
mkdir -p /tmp/pairing-holdout/raw
python3 arena/apex_pairing/heldout/evaluate.py simulate 42.5 E H79 > /tmp/pairing-holdout/raw/H79-E.jsonl
python3 arena/apex_pairing/heldout/evaluate.py simulate 42.5 I H79 > /tmp/pairing-holdout/raw/H79-I.jsonl
python3 arena/apex_pairing/heldout/evaluate.py simulate 47.5 E M21 > /tmp/pairing-holdout/raw/M21-E.jsonl
python3 arena/apex_pairing/heldout/evaluate.py simulate 47.5 I M21 > /tmp/pairing-holdout/raw/M21-I.jsonl
python3 arena/apex_pairing/heldout/evaluate.py predict /tmp/pairing-holdout/raw > /tmp/pairing-holdout/predictions.json
printf '%s\n' '{"H79":42.5,"M21":47.5}' > /tmp/pairing-holdout/labels.json
python3 arena/apex_pairing/heldout/evaluate.py score /tmp/pairing-holdout/predictions.json /tmp/pairing-holdout/labels.json
```

[Forecast](forecast.md) · [Frozen anchors and bands](registration.json) · [Band audit](check.py)
