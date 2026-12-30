# 17 · Scope and replay

[Report](README.md) · [PDF with both appendices](Report.pdf) · [Offline interactive atlas](atlas/Atlas.html) · [Static PDF](atlas/Plates.pdf)

This study continues `4196d5410fe2a08c924e58bcc371895f6eded6e2` on the same entropy branch. The [prior enact result](../enact/README.md), [private group proof](../enact/Theorem.md), [prior verification](../enact/Replay.md), [original recovery ledger](../history/README.md), [block receipts](../fork/sources.log), [verbatim passages](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md) and [midnight-to-morning chain](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) separate recovered material from new calculations. Exact identity of the native T04 view and exact original cited Return bytes remain unverified. We use the [reconstructed truth function](../fork/ReturnRead.lean). No historical executable run is asserted.

## 1. Source pins

[Initial heads](heads.txt) · [Recheck](rechecked.txt) · [Register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) · [Algorithm steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1d0cc87f79ae78a1c7ab60a92695bef7c55ef0e8/algorithm-20261223/ALGORITHM.md#L1225-L1267) · [Language derivation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/747614c01427a46099b7302934394ee47dcb4730/obl-20261223/DERIVATION.md#L894-L905)

[Step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/CHAIN.md#L809-L824) and [HowReadily](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/checks/HowReadily.lean#L136-L151) govern pair odds. The later [EveryRound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e360ec34212473a848da9a5ce19248a8e7a0676f/framework-20261223/checks/EveryRound.lean#L575-L605) result at `e360ec34` is used in section 4.2 with explicit checks of its hypotheses. No framework theorem is compiled into this study. The sequential asymptotic growth argument is granted as a conditional premise. The finite exclusions of uniform partitions are independent of why a uniform law might be expected.

[Hidden-return 01](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c74024b8a0eddb84790939ca2e4752069780094c/new/hidden-return/REPORT-01.md#L100-L112) and the [later stability question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75782c440fa0a946f8f545b700b55d2266d6fb7/new/hidden-return/02/STABILITY.md#L3-L16) concern information retained after a specified disclosure. Section 3.2 derives its table from actual dispatch variables. No example law from either study is used.

## 2. Kernel scope

[Script](replay.sh) · [Versions, SHA-256 and dependencies](lean.log). Lean 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Two complete runs in fresh directories have identical logs. Eleven modules per run with warnings fatal, auto-implicit and relaxed auto-implicit both off. The 84 axiom reports contain at most `propext`, `Classical.choice` and `Quot.sound`. No placeholders, new axioms or `native_decide` in the mathematical modules.

* The imported six modules [ReturnRead](../fork/ReturnRead.lean), [Regroup](../selection/Regroup.lean), [Match](../selection/Match.lean), [Coincidence](../selection/Coincidence.lean), [Service](../enact/Service.lean) and [Criterion](../enact/Criterion.lean) contribute 39 checks.
* [Feedback](Feedback.lean) contributes four. The split, zero criterion, wordwise guarantee and operator equivalence take the probability formulas as algebraic inputs. Normalize the strictly positive conditional weights for the probability interpretation. The signed equation also needs the common varying mass.
* [Drift](Drift.lean) contributes 21. These cover normalization, branch mixture, squared ratios, order, exact spread, sharp iteration, convergence and stationarity. The formal coordinate bound uses the spread itself. The additional factor $1/N$ in the report follows from the written range argument.
* [Probe](Probe.lean) contributes eight. It verifies the diagonal circuit and dispatch, nonlinear lower bound, finite uniqueness implication, determinant, contrast, explained variance identity, atom formula and one-kind divisibility by 49 exclusion.
* [Redraw](Redraw.lean) contributes five. It proves the positive decomposition for arbitrary receiver name masses, equality, conditional cycle factor and erasure equivalence when both margins are interior.
* [Wait](Wait.lean) contributes seven. Kernel checks cover the transition matrix symmetry and row sum, constant stationary row, duration sum, exact rate gap and its equality criterion, and a weighted quadratic expansion.

The stochastic interpretations, renewal and spectral arguments, duration clock uniqueness, primitive and admission audit, logical minimality, rank and closure proof, hidden-state run theorems and numbered report as a whole are written mathematics. The native finite computations and comparisons do not turn them into Lean theorems.

## 3. Native and independent checks

[Generator](words.py) · [Driver](native.py) · [Native log](native.log) · [Independent evaluator](independent.log)

* [Feedback.obl](Feedback.obl) orders the 32 Boolean inputs lexicographically as prior hit, next hit, current sign, moved sign, requested sign. The latter three describe the actual state at the second tick. The dispatch, December diagonal, overlap and disclosure are checked jointly. The three omissions in `covers` fail with the stated twins. The direct status-bit formula uses one `change`. The evaluator's other derivation with a different input basis and tree representation has cost four. A returned erased bit alone cannot recover reuse.
* [Witness.obl](Witness.obl) executes the six phase braids in target order 1, 2 and phase order 0, 1, 2, following [Passage](../enact/Passage.obl). Initial phase, final phase and schedule probes separately fail to recover the initial sign with twins $(0,3)$, $(0,5)$ and $(0,3)$. The pair of endpoints determines it. These support tests are distinct from the probability claim under uniform phases.
* The 14 and nine judgments all pass as stated. Each of 23 isolated reversals fails with exit 2 on precisely its own index. The independent checker evaluated all 23 with zero skips, checking three derived formulas. The archived evaluator uses the [documented core stand-in](../native/README.md#reproducing-the-checks). Unmodified `certify` emits both files but exits 2 because `StandardComplexity` is missing. For each, a scratch copy removing only that unused import passes Lean with the original proof bodies. Both digests are recorded. No archived dependency was changed.

## 4. Computations, data and figures

[Data builder](data.py) · [Data checks](data.log) · [Raw atlas inputs](atlas/source.json) · [All 2,058 name rows](atlas/records.csv) · [Exact gaps](atlas/gaps.json)

The data builder runs the [previous incidence and routing analysis](../enact/panels.py), [Dispatch](../enact/Dispatch.obl) and [Passage](../enact/Passage.obl) against the native binary. It checks all 930 indexed hits, all six actuator paths, the seven laws and the 64 report tables. The law columns in the atlas use $\rho=p$. On the two idle examples the first matched disagreement has no effect. Service through a hit and service through a reply are separate clocks.

[Runs and output](runs.py) · [Run log](runs.log) · [Kinds](kinds.py) · [Kind log](kinds.log) · [Renewal](occupation.py) · [Duration log](occupation.log). These use exact integer or rational checks for the finite claims, including propagation of every flag string through the tested lengths, actual sign banks, ranks, seed closure, denominator controls, exact grouped transition matrices and throughput differences. The full 48-dimensional closure is proved by induction. The trajectory samples in [conditional clocks](atlas/clocks.json) and [occupation](atlas/occupation.json) use floating point for plots.

[Plates](figures.py) · [Embedded site builder](site.py) · [HTML source](template.html) · [Browser test](browser.py) · [Results](browser.log) · [PDF renderer](render.py). The self-contained HTML embeds all eight SVGs and JSON. System Chromium blocks local file navigation in this workspace, so the test loads the document bytes with Playwright `set_content` in an offline context and asserts zero requests. Desktop and mobile runs check image loads, every law and menu, all counters, all actuator paths, six access settings and the two time controls. Static and interactive renders were visually inspected. Wide plates and long rational tables can be scrolled on narrow screens. The PDF uses the preceding Pandoc and XeLaTeX workflow, with appendix proofs and eight vector plates.

## 5. Reproduce

Run here. Use absolute `MATHLIB` and `WORKDIR` paths per the [native preparation](../native/README.md#reproducing-the-checks). Fetch the indicated algorithm commit for the second evaluator. Runs used Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Playwright and Chromium 156.0.8078.79. Browser and binary version lines or digests can vary by build. The standalone atlas requires no Python. The study ZIP includes the study source. Rebuilding against archival dependencies requires the pinned repository and toolchains.

~~~bash
set -eo pipefail
export WORKDIR MATHLIB
bash replay.sh | diff -u lean.log -
python3 -I words.py
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I data.py "$WORKDIR/verified" | diff -u data.log -
python3 -I runs.py | diff -u runs.log -
python3 -I kinds.py | diff -u kinds.log -
python3 -I occupation.py | diff -u occupation.log -
tool=$(mktemp)
git show 1d0cc87f79ae78a1c7ab60a92695bef7c55ef0e8:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -B figures.py
python3 -I site.py
python3 -I browser.py | diff -u browser.log -
python3 -B render.py
~~~
