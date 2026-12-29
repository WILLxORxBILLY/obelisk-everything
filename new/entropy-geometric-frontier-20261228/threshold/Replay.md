# What was checked and how to reproduce it

[Thirty-nine page proof](Threshold.pdf) · [Mathematical argument](README.md) · [Source heads](heads.txt) · [Recovery ledger](../history/README.md) · [Earlier verification](../Verification.md)

This continues [the first sparse support theorem](https://github.com/WILLxORxBILLY/obelisk-everything/tree/cbce6682f353c35f15c9afe24038955b79ccb4f5/new/entropy-geometric-frontier-20261228/flexibility) on the study branch based at 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The source snapshot records the branch heads checked for this increment. The original reconstruction and its limits on native-view identity, archived bytes and historical proof claims remain in force.

## Semantics

The work order is [steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c2fb94a870434a130a2f95db99660206fea2a0cd/algorithm-20261223/ALGORITHM.md#L1215-L1262) and [row 67](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c2fb94a870434a130a2f95db99660206fea2a0cd/algorithm-20261223/ALGORITHM.md#L885). [The preceding ledger](../flexibility/Replay.md#obelisk-formulation) links the exact F8, F12, F15–F18 and F21–F22 source files. [The construction review](../reduction/Sources.md) states the extension hypothesis. [The mathematical reading](../Geometry.md) fixes the coordinate conventions.

Each response is one word on the old star. Probe counts in the snapshot results count independent direction choices, with the before and after evaluations needed to recover that row. Reading both directions offline permits the evaluator to check the counterfactual claims. The separate proof shows which answer can be acquired from a single branch. Passive and adaptive observations do not evolve a population. The closed bank program separately tests state changes.

## Formal status

Three new files compile with warnings fatal, automatic implicit declarations disabled, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. [Replay](replay.sh) and [log](lean.log) give the commands, digests and 30 dependency reports. They list only subsets of propext, Classical.choice and Quot.sound.

* [Components](Components.lean) treats signed parity transport in arbitrary binary pairings with finite reply space. It proves the shift and within-row equations, the deterministic tests, propagation along paths, twisted-loop vanishing and inversion under the stated conditions. A fitting reference graph is an input.
* [Counts](Counts.lean) proves the exact arithmetic criterion for four strictly positive gaps with the required parities and squared norm. It covers descent, the odd-prime construction, scaling and both directions. The step from the low observations to the parity congruence and its lift to populations has a written proof.
* [Repair](Repair.lean) proves the general controller cover criterion, two-choice sufficiency, the difference test for an observation missing one difference and the full-memory implication for a support realizing every difference in an abelian group.

The full classification is a written proof with exact finite subcalculations. The 38 lists, real-profile classification, support-dependent comparison and application to the six-bit responses are not end-to-end Lean theorems.

## Finite subcalculations

All finite decisions use integers or rational numbers. Decimal logarithms format exact count products. No floating-point test selects a minimum.

| Computation | Evidence | Scope |
|---|---|---|
| [Incidence](sparse.py) and [extension](extend.py) | [Short](sparse.log), [extended](extend.log) | Spreads, lifts, incidence ranks, a 26-column independent witness |
| [Row orbits](shapes.py) and [cone cuts](high.py) | [Under 24](shapes.log), [through 27](high.log) | Independent classification, 1792 additional vertices, compatible pairs |
| [Support unions](unions.py) | [All through 23](unions.log) | Both traversal orders, vertex profiles on every sparse face |
| [Generic lower and upper bounds](generic.py) | [Counts](generic.log) | Both orders, two simplex witnesses and exact count lifts |
| [Minimum for a profile](profile.py) | [All 38 types](profile.log) | Rational membership, vertex masks, examples at half squared radius |
| [Closed formula](cut.py) | [Verification](cut.log) | Normalized profiles through 22 visits per row above the cut and explicit integer graph or flat coefficients |
| [48-visit join](census.py) | [Census](census.log) | Every labelled law of the fixed profile, both orders and 35 tests per output |
| [First and second pivots](audit.py) | [Audit](audit.log) | All 46,080 minimal support and pivot combinations, feedback over the census |
| [Feedback choices](policy.py) | [Menu log](policy.log) | All independent lists through 27 from small vertices and all compatible large pairs, the two universal 28-point constructions |
| [Same weights](split.py) | [Counts and incidence](split.log) | All 320 sparsest laws at the fixed 80-visit profile, exact ordering and equality of weight multisets |

The support mask uses bit $8R+T$. Graph masks have unit row masses, flat masks half units. For an exceptional mask the one singleton row supplies its unit atom and every other occupied entry has one third. Divide by eight for global weights. The calculator accepts rational arguments and allows arbitrary positive weights in the optimization. The proof covers arbitrary real biases. The input count total is a separate constraint, handled by (2) and by the closed formula in the specified cut.

## Native programs and independent replay

| File | Judgments | Test |
|---|---:|---|
| [Threshold](Threshold.obl) | 24 | Single turn failures, switch, joint fibre statuses, three-label repair |
| [Visits](Visits.obl) | 15 | Minimum support at 48 visits |
| [Economy](Economy.obl) | 15 | Minimum population entropy at 48 visits |
| [Reused](Reused.obl) | 7 | Successor collision and 8 versus 16 classes |
| [Adaptive](Adaptive.obl) | 13 | A nonlinear bit suffices |
| [Blocked](Blocked.obl) | 20 | Failed switch, all seven fixed quotient failures, both new readings succeed |
| [Fixed](Fixed.obl) | 13 | Either fixed probe works at the same profile |
| [Generic](Generic.obl) | 13 | Sharp 28-response example |

[Generators](words.py) · [Initial audit](words.log) · [Bank and minimum](after.py) · [Equal weights](twins.py) · [Exact counts and safe moves](twins.log) · [Native evaluator driver](native.py) · [First run group](native.log) · [Second group](after.log) · [Third group](twinnative.log) · [Independent evaluator](independent.log)

The pinned evaluator accepted all 120 judgments and rejected each isolated reversal at the intended index. It uses the [archive's stand-in](../native/README.md#reproducing-the-checks) for the missing v8 crate. Unmodified `certify` exited 2 on every file at the unavailable `StandardComplexity` import. For each emitted Lean certificate, a temporary copy omitting just that unused import passed. The driver checks source identities, digests, absence of placeholders and dependency reports. The independent algorithm evaluator checked all 120 statements without skips and verified 21 positive derivations. These checks establish finite judgments. Population probabilities are checked separately.

## Replay

Prepare the evaluator and Mathlib using [the original instructions](../Verification.md#reproduce), including `python3 -I native/replay.py "$WORKDIR/verified"` in the parent directory. Use absolute paths, Python 3.12.14 and Bash. With the algorithm commit available in the source repository, run here. The Rust binary digest can depend on the build. The PDF uses Pandoc, XeLaTeX, TikZ, Liberation fonts and DejaVu Sans Mono.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
for n in sparse extend shapes high unions generic profile cut census audit policy words twins split; do
    python3 -I "$n.py" | diff -u "$n.log" -
done
python3 -I after.py
bash replay.sh | diff -u lean.log -
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I native.py "$WORKDIR/verified" --after | diff -u after.log -
python3 -I native.py "$WORKDIR/verified" --twins | diff -u twinnative.log -
tool=$(mktemp)
git show c2fb94a870434a130a2f95db99660206fea2a0cd:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -I profile.py 4/5 4/5 3/5 3/5
python3 -B render.py
~~~

The branch files include the new sources and reports. The study-only archive omits the base archive, Mathlib and the external algorithm checkout. A full replay requires those pinned dependencies.
