# Enacting the reflection · sources and verification

[Proof and scope](README.md) · [Actuator group](Theorem.md) · [Reading copy](Enact.pdf) · [Previous proof ledger](../selection/Replay.md)

This continuation starts at `2bd8bfc1f09262c2d8e1c74b8cf5fb6bb34d0212` on the study branch based on `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`. The [December archive receipts](../history/README.md), [block ledger](../fork/sources.log), [verbatim passages](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md) and [midnight chain](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) ground the [geometry and return](../fork/README.md). Identification of the exact native T04 view and recovery of the original cited Return bytes remain open. This work uses the [reconstructed circuit](../fork/ReturnRead.obl) and makes new tests.

## Changes in the source evidence

[Starting heads](heads.txt) · [Recheck](rechecked.txt) · [Algorithm steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9253f88470f7ace843a2fb365b26ddf6df435c53/algorithm-20261223/ALGORITHM.md#L1224-L1266) · [Register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) · [Dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md)

The algorithm pin stayed fixed. [Local preparation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eac9eba801ae06af8773c1992c606f02be627a28/obl-20261223/checks/RecordTurn.lean#L82-L92) and the [initial weights](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/checks/OneWeight.lean#L193-L201) have identical file contents on the two respective walkthrough snapshots. See also the [list of supplied premises](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eac9eba801ae06af8773c1992c606f02be627a28/obl-20261223/DERIVATION.md#L892-L904).

The framework changed during the work. [Step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/CHAIN.md#L809-L820), [HowReadily](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/checks/HowReadily.lean) and [EqualOdds](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/checks/EqualOdds.lean#L87-L110) are source evidence. Their Lean 4.15 files are not imports in our Lean 4.36 replay. We grant the equal-chance conclusion on each presented set of ready comparisons. Whether chance acts, what is present at the first comparison, how that choice commits a history, and which completions remain available are separately stated. A menu change is a change of experimental input. No new action or probability command is added to the language.

## Mathematical Lean replay

[Script](replay.sh) · [File digests, flags and dependency reports](lean.log)

Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Two runs in fresh directories, 12 successful compilations each. Both implicit options were off and warnings fatal. The 84 printed dependency reports include 29 for the imported [ReturnRead](../fork/ReturnRead.lean), [Regroup](../selection/Regroup.lean), [Match](../selection/Match.lean) and [Coincidence](../selection/Coincidence.lean). The eight new modules contribute 55. Every dependency list is a subset of `propext`, `Classical.choice` and `Quot.sound`. The proof modules contain no placeholders, new axioms or `native_decide`.

| Module | Scope of kernel checks |
|---|---|
| [Service](Service.lean) | Local binary reply, normalized upper bound and equality `unique` for arbitrary nonempty fibres, penalty for failed names, exact packet chart |
| [Criterion](Criterion.lean) | `link` identifies the optimal guarantee with the signed coincidence equation for positive normalized masses, correct forced means, balanced varying fibres of common mass and an arbitrary map within each fibre |
| [Ready](Ready.lean) | Two square tests at rational depth, `excludes` under the signed capacity bounds and chart, `upper` for real service rates, `all_panels` and `certified` by kernel evaluation of the five bounded multiplicities including the empty tuple. The exclusion and rate statements require positive active count |
| [PrivateTurn](PrivateTurn.lean) | Induction for all silent words, common private support, pairing and parity, effective edits and the private bypass |
| [Catalyst](Catalyst.lean) | Factorization of ordered transformations through a crossing, restoration at the last slot, phase shift under the specified charge projection and the three-cycle counting obstruction for permutations of a finite product |
| [Reciprocity](Reciprocity.lean) | Alternating sum and area on two simultaneous variations, target slope identity, conditional rate table and consequence of equal forward and inverse rates |
| [Snapshots](Snapshots.lean) | Relative transformation from the conserved product and two evaluations under the three indicated positive pairings |
| [SelectorBound](SelectorBound.lean) | Axis splitting, cost lower bound for an affine output layer with arbitrary nonlinear columns, cube identities on the commutative quotient |

The interpretation of available choices, probability calculations, lifts from charge to the packet, sign privacy implications, two-query lower bound and [general presentation, padding and actuator order](Theorem.md) use written proofs. The finite computations connect native columns to integer counts. The minimum of four preliminary choices uses exact enumeration with a constructive upper witness. There is no claim of a Lean formalization of that search or a physical apparatus implementing the full private group.

## Native certificates and negative controls

[Generator](words.py) · [Native driver](native.py) · [Native results](native.log) · [Independent evaluator](independent.log)

* [Bypass](Bypass.obl) uses [the private star](bypass.py). Case zero is inert. The eight live cases run over the two public edit bits and the private bit. Cases 1 and 5 disagree on the private probe after agreeing publicly. `compile` gives five future classes, nine with the private probe and three retaining only activity and parity.
* [Dispatch](Dispatch.obl) orders the four bits of match, current answer, moved answer and requested answer lexicographically. One means negative for an answer. Joint `force` classes are numbered by first appearance. Removing pivotality gives the collision 9 and 11. Removing disagreement gives 8 and 9. The controller only needs disagreement at a match. Its success is checked against membership in the two replies.
* [Passage](Passage.obl) uses target colours 1 then 2, each with phase 0, 1, 2. Every selected braid is executed. Inverse crossings, implemented as fifth powers, bring the other two slots to the first position for reading. Both answers occur under each selector value. The failures have witnesses 0 and 3, 0 and 5, 2 and 4.
* [Incidence](Incidence.obl) uses [the generator](incidence.py) on all 36 sorted counters and 26 distinct hit profiles in first appearance order. The packets are indexed separately. Each actual comparison row is checked. `perp` holds for distinct profiles. The register parity failures have twins 0 and 23, 0 and 5. Both parities together derive the early bit.
* There are 13, 10, 12 and 6 judgments. All 41 passed as stated. Each isolated reversal exited 2 with exactly the selected failure. The independent evaluator checked 41 with zero skips and three derived formulas. The [archived native build](../native/README.md#reproducing-the-checks) has the documented core stand-in. Unmodified `certify` exits 2 on the missing `StandardComplexity` import. Each emitted certificate checked after removing only that unused import from a temporary copy. Digests of both versions appear in the log. This workaround is separate from the mathematical Lean replay.

## Checks on the actual packet

[Packet](packet.py) and [output](packet.log) rerun the [incidence and sign calculation](../intrinsic/packet/check.py) and check native Dispatch and Passage. The loops check all 2,097,152 same-name ordered active pairs for both edit choices, including 1,048,576 opposite pairs for double probing. They check 12,288 selected trajectories and shortest paths, all nine response ranks and binary resource limits.

[Menus](panels.py) and [output](panels.log) read the native incidence result, restore the 310 indexed packet identities and recover compatible histories for each first hit. The grouping proof checks each possible hit against all histories and counts all 68,719,476,735 nonempty subsets by their multiplicities. A second shell calculation uses exact depth intervals. A separate rational denominator scan runs through 961. The service construction and four-slot construction verify each actual history mass. The negative control keeps the early fraction fixed while changing the common split.

[Group check](group_check.py) and [output](group_check.log) close actual transformation groups for all opposite-bank permutations through dimension two. Of the 576 in dimension two, eight have order 24 and 568 have order 96. The affine and paired families are checked by rank through dimension nine.

## Reproduction

Use this directory and the absolute paths from [the existing build notes](../native/README.md#reproducing-the-checks). Fetch the indicated algorithm commit for the second evaluator. The logged runs used Python 3.12.14. The evaluator binary digest can vary by build. All proof and test outputs were compared across runs.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
python3 -I words.py
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I packet.py "$WORKDIR/verified" | diff -u packet.log -
python3 -I panels.py "$WORKDIR/verified" | diff -u panels.log -
python3 -I group_check.py | diff -u group_check.log -
tool=$(mktemp)
git show 9253f88470f7ace843a2fb365b26ddf6df435c53:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -B render.py
~~~

[Rendering](render.py) uses the study builder with Pandoc, XeLaTeX, TikZ, pdfpages, Liberation fonts and DejaVu Sans Mono. The 40-page report includes the private transformation proof, seven diagrams and the earlier four atlas plates. The study-only ZIP requires the source repository for archive dependencies and the separate tools for rebuilding.
