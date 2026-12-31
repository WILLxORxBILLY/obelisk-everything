# 13 · Witness issuance and uniformity

[Numbered report](REPORT.md) · [Study](../../README.md) · [Starting pins](pins.tsv) · [Original source ledger](../../PROVENANCE.md)

* [Capacity walk](WALK.md) · [Execution](capacity.py) · [Nodes and CNFs](capacity.json) · [Results](capacity.log)
* [Sharp prices](BARRIERS.md) · [Matcher audit](align.py) · [Gates](align.json) · [Results](align.log) · [Executable issuer](compare.py) · [Receipts](compare.json) · [Run](compare.log)
* [Information and policies](POLICY.md) · [Uniform comparison and capacity theorem](WINDOWS.md) · [Supporting Lean](Issue.lean) · [Log](Issue.log)
* [Observer and actual histories](OBSERVER.md) · [Independent calculation](observer.py) · [Exact data](observer.json) · [Output](observer.log)
* [Executable ports](PORTS.md) · [Inspection](ports.py) · [Cases](ports.json) · [Output](ports.log) · [Lean](Ports.lean) · [Log](Ports.log)
* [Native witness](native/Select.obl) · [Checks](native/verify.py) · [Results](native/verify.log) · [Models](native/fixtures.json) · [Unedited export](native/Select.raw.lean) · [Dependencies](native/Select.lean.log)
* [Joint Lean driver](verify.py) · [Rebuild](rebuild.log)

## Nine views

Open [the standalone HTML](atlas.html) locally. [Combined data](atlas.json) · [Template](template.html) · [Assembler](atlas.py) · [Build log](atlas.log) · [Headless replay](render.py) · [Render log](render.log)

| Static plate | Experiment |
|---|---|
| [01 · Issuer](figures/policy.png) | Inspect every paid measurement feeding the five-label projection. |
| [02 · Nine reads](figures/schedules.png) | Change the seven observed bits and discover which pair is skipped. |
| [03 · Witness](figures/witness.png) | Toggle each native input and inspect the resulting model. |
| [04 · Exclusion](figures/query.png) | Remove a blocking test. Compare the short question with the full controller. |
| [05 · Capacity](figures/capacity.png) | Check every sibling sum and the free path in four actual sources. |
| [06 · Matching](figures/alignment.png) | Compare the single-point threshold with the two-sample escape. |
| [07 · Turns](figures/turns.png) | Step through the actual gate words and compare all tapes with successes. |
| [08 · Cover](figures/cover.png) | Inspect the residual mass and the lower bound against exact compilation. |
| [09 · Scope](figures/scope.png) | Trace the assumptions used at each step. |

## Native scope

On the sixteen ordered truth tables a,b,c,d the two columns compare a with c and b with d. Pick the winning row at the first disagreement, breaking a complete tie toward the first row. For different row weights the larger must win. For equal positive weights either works. Issue column zero when its selected entry succeeds and column one otherwise. Read back that exact entry. The finite calculation needs all four disclosed readings and ten written change operations including checks. It gives one witness on each nonempty table, with no claim of efficient truth table expansion. The separate verifier creates actual AND/NOT streams, checks their CNFs and all 64 evaluations, including rejection of each flipped successful prefix.

## Reproduction

Run in this directory with Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Use the [pinned Obelisk CLI and isolated dictionary](../../native/README.md#reproduction-and-limits) with [StandardReplay](../../standard/README.md#unedited-native-certificates) on the outer Lean path.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in observer ports align compare capacity atlas render; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/kernel | diff -u verify.log -)
~~~

The pixel test uses Playwright 1.62.0 and /usr/bin/chromium 156.0.8078.79 with matching system fonts and platform. To regenerate plates elsewhere run python3 -IB render.py --write. Default tests compare the staged artifacts. See each source note for the scope of the finite checks. The isolated kernel rejects an absent unused StandardComplexity import. The [isolated certificate](native/Select.cert.lean) omits only this import. The full replay checks the unedited export separately. The driver also reverses each judgment individually, requiring rejection at that exact index. The asymptotic and uniform reductions are mathematical proofs with supporting Lean lemmas. No rule or historical file changed. Seven of nine Claude tips advanced since Report 12. The research pins record the additional lanes checked at the start.
