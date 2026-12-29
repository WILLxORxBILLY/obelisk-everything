# Obelisk research handoff

Use branch **research/obelisk-shared-boundary-5d1b7f0-7e7d98cd** in WILLxORxBILLY/obelisk-everything. This branch descends from [codex/consolidated-20261228 at 5d1b7f0](https://github.com/WILLxORxBILLY/obelisk-everything/commit/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). The underlying collection and its earlier frontier remain available via [START-HERE](START-HERE.md) and [FRONTIER](FRONTIER.md). The studies under new/ are subsequent research. No result here adds a law to the register.

## Publication through Parent Bit

[All 21 follow-up studies, complete inventories and replay instructions](new/receipts/through-parent-bit/README.md) · [Parent Bit](new/parent-bit/README.md) · [Original cumulative ZIP](new/receipts/packages/Obelisk-Parent-Bit.zip)

This handoff covers the five studies below plus 21 later studies. Start with the [Parent Bit result](new/parent-bit/README.md) and its [verification record](new/parent-bit/Run.md). The original cumulative ZIP omits two companion studies. Both are available separately in the index.

**Earlier shared-boundary finding.** In the shared-end example, the old XY distinction can be recovered from the boundary readings exactly when both QX and QY have been used. Either order works. The same target is impossible from the last bit alone with only remote turns. Nothing in that conditional result causes a further meeting.

[Source and commit receipts](new/receipts/STUDIES.json) · [Complete file hashes](new/receipts/SHA256SUMS) · [Original packages](new/receipts/packages/) · [Shared-boundary derivation](new/shared-boundary/README.md)

## 1. Execution and selection

[Study](new/execution-selection/README.md) · [Proofs](new/execution-selection/Execution.lean) · [Assumptions and replay](new/execution-selection/REPLAY.md) · [Results](new/execution-selection/evidence/results.json)

- **Assumptions.** The positive pair is witnessed. The counterexample fixes the witnessed step, the present record and two named total turns. Deterministic selectors depend on the present record. The general test takes the permitted set and earlier record–action constraints as inputs. A well-defined result of a turn does not require the turn to occur.
- **Open.** Which interactions are admitted, and what intrinsic state would select one when several remain compatible? A canonical first witness is a proof convention.
- **Verified.** 55 native judgments and 55 reversed controls, 89 Lean dependency reports. [Raw certificates](new/receipts/execution-selection/).

## 2. First principles

[Study](new/first-principles/README.md) · [Interactive walkthrough](new/first-principles/FirstPrinciples.html) · [Native example](new/first-principles/OnePair.obl) · [Lean replay](new/first-principles/replay.py) · [Checks](new/first-principles/LeanChecks.log)

- **Assumptions.** Two positive anchors generate four comparison profiles, including zero. A restricted three-case test explicitly omits zero. The paid gate budget, signed order and meridian chart are separate supplied realizations.
- **Open.** What determines the permitted cases and surviving record? The archived emitter loses the zero-gate budget in one negative certificate.
- **Verified with an exception.** 19 native judgments, 19 reversed controls and 27 printed Lean declarations. Lean rejects the automatically emitted ZeroBudget claim even after the unused import is removed. [Three independent proofs](new/first-principles/ZeroBudget.lean) check the actual zero-budget claim. [Original diagnostics](new/receipts/first-principles/).

## 3. Preservation

[Study](new/preservation/README.md) · [General proofs](new/preservation/Principles.lean) · [Exact cases](new/preservation/Plane.lean) · [Replay](new/preservation/REPLAY.md) · [Results](new/preservation/evidence/results.json)

- **Assumptions.** The example fixes b → a ⊕ b, two named turns and the full present comparison record. Recovery across unknown counts uses one decoder, all tested origins and the empty suffix. A separate transfer keeps only one prescribed final probe. Positive-only choices and larger menus are controls.
- **Open.** Does the expression itself require that specific record or transfer? A uniquely successful continuation need not be enacted.
- **Verified.** 85 native judgments, 85 reversed controls, 132 Lean dependency reports. [Raw certificates](new/receipts/preservation/).

## 4. Two ends

[Study](new/two-ends/README.md) · [Interactive selector](new/two-ends/Selection.html) · [Geometry](new/two-ends/Ends.lean) · [Policies](new/two-ends/Policies.lean) · [Replay](new/two-ends/REPLAY.md) · [Results](new/two-ends/evidence/results.json)

- **Assumptions.** Rational active lines have independent ends. Ordered composition uses distinct nonparallel port IDs. The four-state uniqueness test holds A fixed, admits every successful right composition among AB, AC, AD, AE and assumes a deterministic moving policy with witnessed AB → AC. One decoder of the present line has to preserve some nonconstant original answer at every unknown count.
- **Open.** Which output is retained? The unique pairing depends on the four-state bank, continued motion and unknown count. The composed line omits its junction even though either participant may retain more.
- **Verified.** 126 native judgments, 126 reversed controls, 176 Lean dependency reports. The [selector check](new/two-ends/check-selection.cjs) covers 27 policies. [Raw certificates](new/receipts/two-ends/).

## 5. Shared boundary

[Study](new/shared-boundary/README.md) · [Star.obl](new/shared-boundary/Star.obl) · [Information theorem](new/shared-boundary/Channels.lean) · [Autonomous choice](new/shared-boundary/Recall.lean) · [Replay](new/shared-boundary/REPLAY.md) · [Results](new/shared-boundary/evidence/results.json)

- **Assumptions.** The deterministic Expr interface separates put, take and private state. The star compares AQ, QX, QY, QZ by shared ends over 16 profiles. Only the AQ comparison is exposed. The target is the old XY comparison or all future observations. The complete reading sequence, the last bit, a selector seeing only the present bit and a peer with private memory are distinct tests. Raw numerical scores are audited separately from native Boolean witness verdicts.
- **Open.** Does the constitution of a particular expression determine its observable interface, which distinction must survive, and a local update capable of the required change? The binary star and normalized rational meeting are separate realizations. No universal execution obligation follows.
- **Verified.** 100 native judgments, 100 reversed controls, 221 Lean dependency reports including reused proofs. [Raw certificates](new/receipts/shared-boundary/).

## Verify or resume

Run from the repository root. These checks cover the committed studies, original packages and raw evidence. They do not require a build.

```sh
git rev-parse HEAD
git merge-base --is-ancestor 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d HEAD
sha256sum --quiet -c new/receipts/SHA256SUMS
python3 new/receipts/check.py
```

For proof replay use the linked instructions for each study and a fresh output path. Lean 4.36.0, Rust and Cargo 1.90.0, and Python 3.12 were used. The Rust evaluator uses the archived obelisk-core stand-in. Its isolated raw certificates import an unavailable StandardComplexity module. The checked copies omit that import under the collection's existing procedure. The first-principles ZeroBudget exception is separate. Printed declarations overlap between studies. Numbers are verification records, not a count of independent results.

Open HTML files locally after checkout or extraction. Each ZIP preserves the replay inputs, so the studies can be rebuilt even with a shallow checkout that cannot retrieve the pinned base objects. Raw files in new/receipts are evidence, including failures. Use the study scripts for builds. No CI run is required.
