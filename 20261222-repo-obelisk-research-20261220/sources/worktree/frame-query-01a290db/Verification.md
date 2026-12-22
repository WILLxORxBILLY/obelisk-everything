# Language, checks and reproduction

[Derivation](Result.md) · [Interactive test](Explore.html) · [32 definitions, signatures, costs and Lean names](../reciprocity-01a290db/Dictionary.md) · [Installed dictionary receipt](audit/dict.json)

The local dictionary was matched byte for byte against the earlier study. The [D7 grammar](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md), [F12 formulation](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md), [F15 preservation](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md), [F16 force](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md), [F17 derivation](../../../ArkenOS/qntm-oblsk/obelisk/spec/F17/text.md), [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19 passage](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), [F21 future query](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22 operational state](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) supply the author-level distinctions. The executable implementation is [fundamental-9d56c052](../fundamental-9d56c052/README.md). It does not provide a generic permission or physical execution keyword.

## Role of all 32 words

|Dictionary words|Role and restriction|
|---|---|
|model, port, case|The scope, generators and finite configurations are declared in each model. A comparison profile is not automatically a port identifier.|
|line, witness, compose|The prior [ordered attachment test](../reciprocity-01a290db/obl/Lines.obl) distinguishes attachment, order and refusal. A typed crossing here acts on profiles, not on arbitrary lines.|
|bit, read, compare|The initial columns and comparisons. A fixed anchor is a supplied reading. Tables in the sweep are test inputs, not a claim that every menu is intrinsically generated.|
|other, change, branch|Boolean XOR and AND. Conditional branching folds into these two operations. [Cost](obl/Cost.obl) uses direct formulas.|
|turn, braid, produce|Turn and braid supply current comparison actions. The dissipative produce control has a different quotient, tested in the [previous model](../reciprocity-01a290db/obl/Substrate.obl). No dissipative operation is assumed admissible here.|
|word, enact|[Signed operator realization](../reciprocity-01a290db/obl/Signed.obl) can carry more information. No external central sign is included as an initial read.|
|covers, force, perp, derive|Factorization, fibre truth, hidden pairs and finite formation. A hidden pair here means a pair in the perpendicular of the complete available reading family. [Anchors](obl/Anchors.obl) and [Crossing](obl/Crossing.obl) test the claim with actual configurations.|
|compile, reuse, reversible|Formation of a stable quotient, forward sufficiency and two-sided preservation are different checks. Both adjacent crossings are total on the 18 configurations. [Live](obl/Live.obl) changes that formulation explicitly.|
|cancel, build, encode|The linear obstruction can use cancellation. The exact paid result here uses build and independent affine enumeration. Probe width and a sufficient encoded panel are separate measures. No width optimization is needed for the class lower bound.|
|switch, decide, perp_inf|[Uniform and switch controls](../reciprocity-01a290db/obl/Uniform.obl) concern other formulations. No Boolean satisfiability switch, Turing time or eventual paired-input blindness has been substituted for force on this finite domain.|
|prove, refute|The declared expected polarity of a judgment is verified by the evaluator. The Lean results below specify which statements received a kernel check.|

## Checks

* [Probe.lean](proof/Probe.lean) and [dependency log](proof/check.log) contain the general implication, its converse under the eligibility hypothesis, the bare-output obstruction, the sharp state count and the guarded witness bridge. There are 23 new theorems, checked with warnings as errors. No custom axioms, native decisions, proof placeholders or Lake builds.
* Six direct programs have 71 evaluator judgments. Sixty-four generated banks supply an additional 4,096 orientation judgments. The 4,096 rows are test cases, not independent general proofs. [Menu generator](sweep.py), [receipts](audit/banks.json), [enumeration](audit/sweep.log).
* The compiler initially exceeded Lean's default recursion depth for the larger quotient expressions. [recheck.sh](recheck.sh) retains those errors and checks the unchanged generated Lean files with [higher local resource limits](proof/extended.sh). [Crossing](proof/Crossing.check) and [Anchors](proof/Anchors.check) have direct rechecks. The successful JSON certificates and direct log counts appear in [the final audit](audit/final.log). Cost uses the evaluator and [independent affine enumeration](audit/cost.log). A generated proof about a supplied answer column is scoped to that column. [Independent prefix refinement](depth.py) checks the depth columns against the transformations.
* Twelve [native requests](native/) were run with expected-digest replay and independent local core_compile agreement on minimum and sufficiency. [Native log](audit/native.log), [104 force requests and responses](audit/force.jsonl), [case checks](verify.py). Earlier fixture replay logs in audit total 597, including eight from the preceding study.
* The [viewer test](audit/viewer.log) independently computes all menu class counts, frame symmetries and orientation recovery depths. The positions in the page and ordering of cases are for display and canonical witness selection. They are not a physical metric or clock.

Run `bash reproduce.sh` from this folder with the adjacent pinned inputs. Add `--lean` to recheck the five generated proof files and the handwritten theorems sequentially. The default validates the saved proof results and re-executes the finite studies. No frozen source was modified.
