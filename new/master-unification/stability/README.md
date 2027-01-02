# Master X · How fast can a returning detector forget?

[Master index](../INDEX.md) · [Atlas](atlas.html) · [Seven plates](plates.pdf) · [773 statements and 859 links](graph.json) · [Cross-session handoff](HANDOFF.md) · [Replay](logs/replay.log)

**At a fixed clean score and fixed admissible balance defect, halving the excess overlap costs quadratically in the worst case.** The order holds even where the limiting device changes from complementary sectors to two six-dimensional sectors with four transient levels. Those levels alter the threshold even if neither protected input visits them. At a defect of one quarter even perfect clean readings and identical tags can preserve a bit forever.

## Which experiment?

Use [VIII’s completed comparison sequence](../reset/SENSOR.md). On the installed signed carrier the last four of eight readings give sixteen fresh labels. Isolate the earlier record. The full participating hidden memory has at most sixteen levels. Test the fixed joint unitary with the tag processor bypassed, fresh tracial visible input, some hidden preparation and a rank-one visible pass. A lower score bound h>15/16 forces exactly sixteen hidden levels.

In service, eight labels send σ₀ and eight send σ₁. Each tag is fresh given the label and independent of the incoming memory and reference. A common quantum channel D consumes memory and tag before the fixed joint unitary, leaving only the memory. Discard the old visible output. Nothing else may return. Let f bound the **root** fidelity of the two tags from below and ε bound both ‖D(I⊗σⱼ)−I‖∞ from above for the unnormalized identity. These are physical and statistical premises. The finite comparison grammar alone supplies no instrument, reset, clock or continuation.

## Exact result

Write b = 1 − (1−ε)(1−2√(h(1−h)))/8. The following conditions are necessary and sufficient for the stated bounds to force complete forgetting uniformly over compatible devices.

| Conditional defect | Required root fidelity | Obstruction |
|---|---|---|
| 0 ≤ ε < 1/5 | f > B = b | Two complementary eights |
| 1/5 ≤ ε < 1/4 | f > B = max(b, √(2/3+ε)) | Eights or two sixes and four transient levels |
| ε ≥ 1/4 | No guarantee | Two fives and six transient levels at h=f=1 |

At equality the old bit can persist. Below threshold the data allow such a device. For example, at h=1 and f=.92, the guarantee holds at ε=.199 and fails at ε=.200. The threshold changes from .899875 to √(13/15). These are worst-case implications of bounds, not a diagnosis of an individual failing device.

* [Exact classification](sharp/README.md) derives the surviving ranks and supplies explicit processors and joint permutations. A clean score at or below 15/16 is independently defeated by the [sealed-level construction](../reset/MIXING.md).
* [Critical power theorem](POWER.md) proves that for δ=f−B>0 twelve prescribed calls contract trace distance by at most 1−K(h,ε)δ² for some K>0. The worst number of calls for any fixed half diamond error in (0,1/2) is Θ(δ⁻²). Forward output supports and the backward distinguishing measurement coincide across a step in every perfectly surviving limit. This is what prevents tiny transient populations from spoiling the power. The all-regime coefficient K is implicit.
* [Numerical rate](RATE.md) gives the weighted contraction 16A exp(−γN) for ε<1/7. It separately prices variation ξ within a group. [Full-range bound](sharp/ROBUST.md) gives an explicit eleven-call contraction throughout the two-group region, with very conservative constants. For a fixed device the comparison state is the unique stationary state, which can be biased. For a prescribed sequence compare against that sequence started on one fixed input. A transcript-dependent switch or a bypass return changes the experiment.

## Use the algorithm before pricing the apparatus

[Original words, charges and judgments](../native/README.md) · [Algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) · [Program source](native.py) · [Reader receipts](data/native.json)

1. The historical Rust interpreter reissues the signed cycles and terminal profiles in E and U. The suffix target tested against all nonzero linear comparisons is recoverable only at rank eight from mask 8. The neighboring collisions (8,9) and (0,7) force the split between a rank miss argument and a tag overlap argument. The [full census](data/ranks.json) includes arbitrary subsets and all four decoders.
2. At the transient cut the static record cannot allocate one shared address. The reader supplies the missing group distinction. One change product and otherness recover the two sector assignments. Reversing the group [in the native bank](data/FlipE.obl) changes precisely address 10. Moving weight a there flips each bit with probability a/12 through the issued permutation, giving the matching slow family.
3. [Unknown raw tag](GUARD.md) changes the physical route. Three private signs fail on all fourteen slices when one parity returns. Four signs and four change products attain correlation at most 1/2 on all thirty conditional slices. Two squared actions from six shared grades execute every shift on measured branches. This needs private control, an exogenously chosen parity, independent signs, per-label and per-parity balance, and no further return.
4. [Balance audit](BALANCE.md) detects every single-output bias with 17 commuting panels, 15 phase-sensitive and 50 positive turns per sweep under the two specified starting frames. Real linear readings alone miss 120 directions. [Calibration](calibration/README.md) converts a clean arm and a tag-pair arm into a confidence margin. Balance and source continuity cost separate interventions.

## From guarantees to calls

For h≥.99, f≥.96, ε≤.01, within-group row trace distance ξ≤.00001 and the true and modeled balance bounds in [§4](RATE.md), the [directed calculation](rates.json) gives γ≥0.0000267953 and **306,178** completed calls sufficient at 1% half diamond error. In the modified service with h≥.99 and the stronger per-branch defect cap .01, **516** calls suffice even with arbitrary raw tags. These are upper bounds under distinct premises.

| Per completed call | Detector reads | Positive turns including dispatch | Remaining charges |
|---|---:|---:|---|
| Ordinary | 8 | 49 | Tag, D, joint unitary, discard and isolation |
| Private shift | 12 | 81 | Same plus private dispatch, parity extraction and cleanup |

For the IX noiseless 47+26 all-pass menu, the certified joint margin exceeds .00053375158964 at 5% risk. With .001 possible inflation on each arm the .02 margin needs 71 clean trials and 35 pairs under the fixed all-pass rule. These costs omit the separate calibration of ε. A confidence claim needs actual outcomes and the declared sampling design. There were no physical shots.

## Replay

Run from this directory inside the Git repository with the pinned Git objects available. With Lean 4.36.0 on PATH and Python 3.12 with NumPy, run

```bash
bash replay.sh /path/to/obelisk-lang
python3 -B rate.py --point .99 .96 .01 .01 .00001
python3 -B atlas_check.py
```

Omit the executable argument to build the [historical readers](../native/build.sh) with Rust, Cargo and Swift. The replayed Rust executable had SHA-256 `2ea7a2b34d1f6b8f91569b90f7f3fabf5af257b06fec3c9e947e5fb1b8724fa9`. The atlas is self-contained. Extract the complete release directory for its relative proof links. Regenerating the PDF uses Playwright, Chromium and Poppler. The numerical tables are deterministic. Browser PDF metadata may vary.

* [Native](logs/native.log), [bias](logs/balance.log), [perturbation](logs/power.log), [boundary](sharp/checks.log) and [calibration](calibration/pair.log) runs include 1,243 judgments counting reissued specimens, repeated twice with all opposite controls repeated twice. Expected exits are 0 and 2. [Independent controls](logs/controls.log) include the 272 signed effects and 73,984 ordered products per chart.
* Lean checks **38 components** across [rate](Rate.lean), [power](Power.lean), [guard](Guard.lean), [sector](sharp/Sector.lean), [margin](calibration/Margin.lean) and [tolerance](calibration/Tolerant.lean). The general operator proofs, subsequence argument and resource lower bounds are written mathematics. Axiom dependencies are printed in the logs.
* [Opening](intake/README.md) and [closing](intake/closing.json) branch comparisons cover 88 heads at the closing cut. The [graph](graph.json) retains prior status and source pins. Peer proof review was selective. [Browser checks](logs/atlas.log) exercise the controls at mobile and desktop widths.

**Next question.** Make the twelve-step matching argument effective with an explicit quadratic coefficient through the rank-six transition and its tie with the complementary obstruction.
