# Four-case audit · companion to Report 21

[Input, proofs and data](four/README.md) · [606 settings](four/sweep.csv) · [Display source](force-four.inc) · [Interaction check](check.py)

The six records have distinct access prices. The matrix asks whether each of the three false inputs can still be told apart from 11. The total weight is 200 assigned credits. The Force test retains all four inputs even when a credit is zero. The positive-weight test removes those zero-credit cases. These are exact enumerated scenarios, without a measured distribution. Conditional bit values use base-two logarithms. The bars start at zero and end at the one-bit scale limit.

Run with Lean 4.36.0 on PATH, the Report 21 native binary in BIN, Python 3, Playwright and /usr/bin/chromium.

```bash
set -eo pipefail
(cd four && python3 -IB verify.py "$BIN" | diff -u verify.log -)
python3 -IB check.py force-four.inc | diff -u check.log -
```

The fragment is displayed in its conversation host. The replay uses basic layout defaults. Optional second and third arguments are a local stylesheet and a screenshot path. The numerical test reads all marks and raw cases, independent of the host theme.
