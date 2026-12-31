# Report 17 · Verification index

[Numbered proofs](REPORT.md) · [Study](../../README.md) · [Peer pins](pins.tsv) · [Source checks](source.log)

The [assignment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md) is **obl research**, identified by [NEXT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/NEXT.md) pointing to 76df8f5e. Pins include nine Claude branches. The source replay compares the original scripts' outputs byte for byte. The four-frame theorem, adaptive splitting, fixed-record reduction and routing results are new arguments in this study. No claim of literature priority. No foundation or interpreter changes.

| Component | Proof status and evidence |
|---|---|
| [Scalar acquisition](ACQUIRE.md) | [Implementation](acquire.py), [data](acquire.json), [run](acquire.log), [Lean scope](SPLIT.md). General cost and transcript induction are written. |
| [Fourth moments](FOUR.md) | [General Lean identity](Four.lean), [log](Four.log). Structural decomposition and compiler consequences are written. |
| [Complexity threshold](hard/README.md) | Gate and switch in Lean. Dilation and complexity proofs written. Exact CNF, basis and wire controls. |
| [Source and return](native/README.md) | [Proof](native/ROUTING.md), native programs, [Lean criterion](native/Route.lean), single-judgment reversals and independent bit arithmetic. No hardware attestation. |
| [Fresh rebuild](verify.py) | [Log](rebuild.log) counts dependency reports, with only standard Lean axioms or none. Joint import of all listed modules. |

## Replay

Use the [Report 15 environment](../lift/README.md) and [previous native instructions](../closure/aperture/README.md) with Python 3.12, Node, Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. M is the built mathlib checkout. REPO is a Git repository containing the peer commits (fetch their printed SHAs if absent). BIN is the pinned obelisk-lang, KERNEL the built original object directory. Include StandardReplay and its dependencies on LEAN_PATH. Work here with Bash.

~~~sh
set -eo pipefail
python3 -IB source.py "$REPO" | diff -u source.log -
python3 -IB verify.py "$M" | diff -u rebuild.log -
python3 -IB acquire.py | diff -u acquire.log -
(cd hard && python3 -IB switch.py | diff -u switch.log -)
(
 cd native
 python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -
 python3 -IB run.py "$BIN" | diff -u route.log -
 python3 -IB scalar.py "$BIN" | diff -u scalar.log -
)
~~~

Run without write flags for verification. Native model headers describe fixture internals. The policy interface is restricted separately and only the released bits feed the learner.

## Offline atlas

[Interactive receiver](atlas.html) · [Source template](template.html) · [Data](atlas.json) · [Render checks](render.log)

1. [All-hit challenge](figures/challenge.png)
2. [Custody counterexample](figures/custody.png)
3. [Public scalar split](figures/split.png)
4. [Acquisition bound](figures/cost.png)
5. [Certificate elimination](figures/eliminate.png)
6. [Fourth moment and incidence](figures/four.png)
7. [Literal SAT controls](figures/cnf.png)
8. [Stable defect and post-test forgery](figures/forgery.png)
9. [Sharp probability grid](figures/audit.png)
10. [Good-pair count](figures/collision.png)
11. [Positive overcomplete bank](figures/excess.png)
12. [Receiver ledger](figures/receiver.png)
13. [Width and cut panel](figures/fold.png)

[FOUR §F4](FOUR.md#f4-discovering-a-family-from-a-fixed-panel) explains the [compiler](compiler.py) and [controls](compiler.json). Run the following here. The renderer uses Python Playwright and /usr/bin/chromium. Exact PNG comparisons use the recorded Chromium build and system fonts. On another installation regenerate into a disposable copy using the render script's --write option and compare visually.

~~~sh
python3 -IB compiler.py | diff -u compiler.log -
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
~~~

## Sharp audit

[Theorem 5](SHARP.md) · [Lean](Audit.lean) · [Dependencies](Audit.log) · [Probability grids](gap.json) · [Native census and positive fixture](tester/README.md)

Use the pinned peer 1cb81ff834e0b0a920099875ace8c8b3dc48a367 for the added source replay. The main joint import includes Audit. The following checks also compare the original native export and all nine one-judgment reversals.

~~~sh
python3 -IB gap.py | diff -u gap.log -
(
 cd tester
 python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -
 python3 -IB audit.py "$BIN" | diff -u audit.log -
)
~~~

## Exact receiver and complete replay

[Theorem 6](STRUCTURE.md) · [Lean](Width.lean) · [Dependency log](Width.log) · [Wiring checker](wiring.py) · [Receiver](receiver.py) · [Fold tests](receiver.log) · [Native driver](install.py) · [Receipts](install.json)

Width proves the binary channel bound by a two-bit encoding. The recursive recognition, extension-field masks and asymptotic analysis are written proofs. The greedy local search is constructive, with a high polynomial exponent. The finite runs exercise coordinate, tiling and folded implementations and independent projection controls. They do not benchmark the asymptotic crossover. The native emitter exercises finite powers of the existing dictionary.

For a single command set **absolute** paths and export REPO, M, BIN and KERNEL as above. See [original dictionary modules and executable hash](../../native/README.md) and [unedited certificate support](../../standard/README.md#unedited-native-certificates). The full replay needs scripts in the surrounding study, so preserve the folder structure.

~~~sh
bash replay.sh
~~~

[Replay script](replay.sh) compares every new verification log, including the additional commands below.

~~~sh
python3 -IB receiver.py | diff -u receiver.log -
python3 -IB install.py "$BIN" | diff -u install.log -
~~~
