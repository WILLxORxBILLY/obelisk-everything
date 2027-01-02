# Pluto is the ninth planet — a source-conditioned Obelisk replay

**[Open the offline 3D replay](replay.html).** The reference **A** is the sentence in the title. Wikipedia provides observations of what a passage says *about that sentence*. The simulated object is the response of an Obelisk state to those observations—not Pluto’s orbit, the public’s belief, or the 2006 vote.

## Try the decisive comparison

The replay opens on **step 22 of 70**, the [August 24, 2006 edit at 13:41:22 UTC](https://en.wikipedia.org/w/index.php?oldid=71593165&diff=71593296). The parent used both present-tense ninth-rank language and demotion language. The child says Pluto **“was until recently considered”** ninth. It reports a former classification rather than endorsing it today.

1. Choose **Section** and click a tile to read the density inside the cone. Move the azimuth slider to see another pair of meridians. **3D field** shows the same 2,688 probes in space; drag to orbit and select a fixed exterior cell to inspect its activation and geometry. The bright tip is near-apex sampled intensity, not a vote or a measurement at A itself.
2. With the step and camera unchanged, switch **Trajectory** from **Source-conditioned · α = 0** to **Omit just the Aug 24 passage · α = 0**. The quote stays on screen. The operation changes from conditioning on the passage to withholding it. Both fields change. Go back one step: they agree. The **Difference vs no input** button is a *different* comparison: it subtracts the trajectory with **all** observations withheld, at the same α.
3. **Hilbert path** shows three fixed observables of the state, not the cone’s physical coordinates. **Browse the source passages** includes the texts that did not supply a new observation. Time advances by declared model ticks, not in proportion to the gaps between revisions. After gaps longer than seven calendar days the model starts a new segment from the same stipulated prior.

## What the intervention established

These are differences between two executions of the same finite model, not estimates about people. The 21 saved states before the selected observation matched exactly. At the observation the comparison was:

| Maximum absolute change at the fixed sites | Principal α = 0 | Alternate α = +1 |
|---|---:|---:|
| Interior point intensity (model units) | 4.77634 | 3.37065 |
| Exterior cell activation (model units) | 0.026576 | 0.026216 |
| Interior shape after dividing each field by its own maximum | 0.07584 | 0.10995 |

Thus the field was not merely multiplied by a brightness factor. In the principal source-conditioned opening frame the interior point readings range from **0.08933 to 25.35918**, median **0.32851**, on a non-equal-volume sampling grid. The continuous field between samples is not observed. [Full-precision intervention](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/engine/f085a7ffb519a4d3/checks/single_withheld.json`).

At a fixed camera in Chrome, the single omission changed **29,435 of 499,220 canvas pixels**; **11,000** changed by at least three levels in one RGB channel. Rotating the camera did not change the model values. Resetting it restored the exact original pixels. The offline file and a script-capable sandbox with WebGL disabled both worked; with JavaScript off, a labeled saved frame and numeric readings remain. All **490** displayed frames were compared to the lossless runs (**1,317,120** interior samples). The worst absolute display approximation across all branches was **0.00596** model units. Use the lossless arrays for analysis. [Final release measurements](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/integration/pair-final/release-check.json`) · [browser checks and captured frames](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/integration/browser-v4/checks.json`).

## What “color” changed, and what it did not

A quotation, a qualified assertion, an attributed question, an appeal and an unknown role are different relationships to A. No hue stands for truth. Scope matters: advocating *planet* status without specifying *ninth* was not admitted as advocacy of the whole sentence. Neither a repeated clause nor a revision about another body becomes a new observation just because the vocabulary overlaps.

The historical replay uses **13** admitted contextual observations out of **47** annotated passages at **39** revision IDs. Eight are retrospective reports; the others are one each of conventional order, qualified assertion, nested quotation, attributed question and remembered order. The other **34** remain inspectable without a write. The 22 activity-only ticks also add no semantic observation. In the July 2015 sample, the ninth-planet clause on July 13, 14 and 18 was already present verbatim in each immediate parent. That rules out a fresh observation from those three saves, not every edit that month. [Source packet, exact spans and limits](data/README.md).

A diagnostic held the words **“Pluto is the ninth planet,”** their address, A, target and prior fixed, then changed only the declared observation phase from assertion to attributed question. From a symmetric starting state the peak interior difference was only **8.9 × 10⁻¹⁵** at α = 0: no distinguishable density change. After one common earlier observation, it was **4.44114**, with exterior activation difference **0.004821**. Ignoring the role gave exactly zero difference. This is a constructed control anchored to two real passages, **not** a historical transition or evidence that the phase measures anyone’s stance. [Role controls](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/engine/f085a7ffb519a4d3/checks/matched_roles.json`).

## What is measured, learned and stipulated

- **Recorded:** public revision times, pinned source text and 4,361 revision-metadata rows across eight English Wikipedia page IDs. The latter are editing activity, not statements of belief. No comparable Google Trends index series was recovered. The viewer distinguishes a 2006 gaining-query rank and two 2015 reported search-count bounds; none drives the fields. [Google evidence](data/trends.json).
- **Learned:** eight fixed cell addresses derived from pre-2005 English Wikipedia wording. Positions are not validated semantic distances. The annotation, not lexical overlap, admits a relationship to the whole A. [Placement results and stress tests](placement.md).
- **Simulated:** the supported `ObeliskSystem` carries a mean and covariance and evolves with an installed `ApexReference`. Eligible contexts condition the state through active native ports. The exterior reading is `Tr(R Eᵢ)` and the interior reading is `diag(Q R Q†)`. The principal construction has eight cell and twelve interior directions. The two α values, the phase coding, unit observation target, variance, clock, capacity and prior are **stipulations**, not inferred from English. [Model contract](model_contract.md) · [simulation](simulate.py).
- **Not established:** which α, placement or encoder is correct for this proposition; consensus or population belief; a calibrated forecast; convergence of the continuum field. Refining the approximation changed interior density within each α by as much as the coarse between-α contrast. **Do not interpret the magnitude of that contrast as resolved physics.** [Refinement](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/engine/f085a7ffb519a4d3/checks/refinement.json`).

## Why the November attempt failed

The shipped page dereferenced `meshes.interior.pos` before initialization. The renderer drew a thin slice and completed **zero frames**. Fixing initialization alone was not enough: on the repaired diagnostic copy, removing **all 25 ledger rows before startup changed zero pixels** at a fixed camera. The rings had separately hard-coded counts, and the tick marks were not model observations. `L1=0`; no placement, operative apex or field history was installed. The later PNG was separately drawn, not a captured simulation frame. The historical files are preserved unchanged. [Forensic report, screenshots and controls](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/old-audit/README.md`).

## Reproduce offline

For the frozen December environment, capture archive, and full byte-for-byte check, use the [clean-checkout reproduction instructions](../../reviews/pluto-offline/README.md). The individual commands below run inside the restored replay workspace.

Opening `replay.html` requires no install, local server or network. To regenerate it from the source packet, use the project Python with NumPy, SciPy, threadpoolctl and Pillow. From the repository root:

```sh
P=.venv/bin/python
D=$(mktemp -d)  # Keep the recorded runs intact; use fresh output directories below.
$P -B lab/pluto_reference/data/verify.py
$P -m lab.pluto_reference.simulate
$P -m lab.pluto_reference.simulate --withhold wiki-71593296-lead --out "$D/withheld"
$P -m lab.pluto_reference.build_replay --withheld-model "$D/withheld/model.json"
$P -m unittest lab.pluto_reference.test_field_probes lab.pluto_reference.test_frozen_input lab.pluto_reference.test_simulate
```

The principal [manifest](model.json) and its nearby `model_fields/` shards are lossless. The simulation also archives each branch’s construction, operations, operators, full states and input fingerprints. `from lab.pluto_reference.model_io import load_model` validates and expands the lossless fields. For fresh browser evidence, supply a **new** output directory, Node, Playwright, and an installed Chromium. Set `PLAYWRIGHT_PACKAGE` / `CHROME_PATH` if they are not in a default location.

```sh
node lab/pluto_reference/check_replay.cjs lab/pluto_reference/replay.html "$D/browser-new"
$P -m lab.pluto_reference.verify_replay --withheld-model "$D/withheld/model.json" --browser "$D/browser-new"
$P -m lab.pluto_reference.model_checks --out "$D/engine-check-new"
```
