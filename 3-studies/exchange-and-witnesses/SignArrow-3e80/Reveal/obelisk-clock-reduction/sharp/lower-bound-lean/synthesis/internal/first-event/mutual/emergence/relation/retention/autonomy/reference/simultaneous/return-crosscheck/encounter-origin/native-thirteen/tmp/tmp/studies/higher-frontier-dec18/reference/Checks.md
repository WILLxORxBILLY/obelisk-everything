# Verification and scope

[Study](README.md) · [Final audit](audit.log) · [Replay script](replay.sh) · [Manifest](SHA256SUMS)

The files in this folder were produced against the v7 cache and the v6-wt native and local packages. No Lake build was used. The canonical checkouts, algorithm packages and preceding studies are inputs. Paths in scripts are relative to this study. No upload of the local research to a third-party model is needed.

## Reproduction

Run `bash replay.sh --audit` here for hashes, saved theorem and receipt checks, link checks and the small adversarial tests. `bash replay.sh` reruns the three new Lean probes one file at a time with Lean 4.36.0, one worker, warnings as errors, and the shared read-only cache. It then runs the new calculations and the local Chrome view test. `bash replay.sh --full` additionally replays the earlier study and adjacent controls in scratch copies. Calculation scripts regenerate study output files. A changed upstream study can trigger a hash check.

## Evidence

| Question | What was checked |
|---|---|
| Prior failures | [Prior study hashes](baseline.txt), [preceding study replay](prior-replay.log), [anonymous samples](hidden-check.log), [18 neighboring controls](fixtures.log), [closed, free and wire-duality controls](adjacent.log). The [topic queries](queries) were run against the guarded guide and closed routes. |
| Port capacity | [Probe.lean](Probe.lean) has eight new theorems including the raw terms, finite quaternion rules and two-element fibre criterion. [Log](Probe.log). [Rational projective examples](ports.log). |
| Four-entry test | [Seam.lean](Seam.lean) has four theorems using the existing decoration and change-of-bulk results. [Log](Seam.log). [All 216 cases](entries.log) include two different models, with 192 gauged and 24 central cases. [Unknown sector](unmarked.log). |
| Four-crossing test | [Width.lean](Width.lean) has six theorems for the lower bound and two local truth tables. [Log](kernel-width.log). The all-length argument, complexity and the reduction from braid words are [written](Four.md). The calculation uses integer Clifford coefficients as an independent target for a decoder that only receives unsigned subword answers. [Direct bracket smoothing for the main witnesses](smoothing.log) also checks negative crossings. [Word checks](width.log), [pooled collision](blind.log), [window search](paths.log). The exploratory [interval search](interval_test.py) has a state cutoff. Its [output](intervals.log) is not used for any lower bound. |
| Ray reconstruction | [Gram check](gram.log) includes 3,686,400 pair entries and 15,360 signed generator steps at five strands. The arbitrary-dimension argument and countermodel are [written](Geometry.md). |
| Interactive geometry | [View](index.html), [headless browser test](view.log). The visualization recomputes both four-coefficient trajectories, checks all 256 subsets for this witness and evaluates the example two-site gauge changes. |

All 18 new theorem reports have empty dependencies or subsets of propext, Classical.choice and Quot.sound. The formal verification covers the statements in the three Lean files. It does not convert the Python calculations, the general reconstruction theorem, the raw-query lower bound or any experimental feasibility assumption into kernel theorems.

## Native Obelisk

The [tool list](local-list.json), [finite schema](core-schema.json) and [native schema](native-schema.json) are saved. Each request was run with the native engine and rerun with the receipt as `expected`. The local `core_compile` operation was checked separately on the same finite tasks.

| Family | Request | Expected digest replay | Results |
|---|---|---|---|
| 24 versus 48, port repair, site tests and prefix pair | [Initial](native.request) | [Checked request](checked.request) | [Receipt](checked.result) · [summary](native.log) |
| Distinct anonymous objects with and without matching | [Initial](unmarked.request) | [Checked request](unmarked-checked.request) | [Receipt](unmarked-checked.result) · [summary](unmarked.log) |
| Cyclic windows and all lower widths | [Initial](width.request) | [Checked request](width-checked.request) | [Receipt](width-checked.result) · [summary](width.log) |

The finite solver sees the case tables, candidate probes and allowed transitions. Its one-bit results on collision pairs certify those rows. Universal lower bounds require the separate algebraic arguments. For the 24 versus 48 tasks the memory count preserves every allowed future observation, whereas a current collision compares only the immediate readings.

## Literature and method

The primary-source links are beside their claims in the [overview](README.md), [proof](Four.md) and [geometric supplement](Geometry.md). The formal target and comparison oracles were taken from the workspace. External paper searches supplied context. Pendar required renewed authentication. No model vote, paid external computation, or unrelated classical lab simulation was treated as proof.
