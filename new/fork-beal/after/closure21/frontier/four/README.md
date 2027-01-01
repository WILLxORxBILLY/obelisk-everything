# Four input cases · independent checks

[Four.lean](Four.lean) · [Four.obl](Four.obl) · [Native evidence](native.json) · [606 settings](sweep.csv) · [Verifier](verify.py) · [Receipt](verify.log)

The four cases follow [Static.obl](../../Static.obl) at [Report 21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/74b1107333e65a95f52d99135aa16cc265757f91/new/fork-beal/after/closure21/Static.obl). The weight rule and six record choices are those of the selected original `which-distinctions-survive.html`, SHA-256 `e1f77e78e3e88c39dce65aff2978d5d0d0e98d4c9ca318beb16ca61331131a2d`. The original interaction selected XOR and 49%. The verifier reconstructs the truth table from the two coordinates, independently of any displayed results.

## Scope of the judgment

Row indices 0–3 mean 00, 01, 10, 11. Only row 3 has AND equal to one. The following masks list every row that shares the name of 11 and has the opposite answer. A collision on any of these three possible pairs blocks exact recovery on all four cases.

| Record | Values in row order | Opposite inputs hidden with 11 |
|---|---|---|
| Constant | 0, 0, 0, 0 | 00, 01, 10 |
| p | 0, 0, 1, 1 | 10 |
| q | 0, 1, 0, 1 | 01 |
| XOR | 0, 1, 1, 0 | 00 |
| Pair | 00, 01, 10, 11 | None |
| AND | 0, 0, 0, 1 | None |

Native `force` checks the AND question for each attained name and one absent test name per record. For each of the three opposing inputs i, the indicator of i is free on the 11 fibre iff i belongs to it, since 11 itself makes that indicator false. This gives all 18 pair checks. The pair record uses the native list numbering in order of first appearance. Diagnostic flags `live0` and `live100` permit separate positive-support checks at the two endpoints. They never enter the full-domain coverage test. The only paid product forms the target AND. The checks include the two-bit zero-product and one-bit one-product encoders plus the failed one-bit zero-product budget. Reversing every judgment preserves the input columns and per-goal evidence while every verdict fails.

## Weight convention and precision

At integer setting u from 0 to 100, the four accounting weights in credits are (100−u, 50, 50, u), with total 200. They define a chosen distribution. No sampled population, standard error or confidence interval enters. At 49 the 11 row has 49/200 of the total and 49/100 of the equal-input mass. At either endpoint the full-domain XOR collision persists even though conditional entropy is zero. If only positive-weight rows count, at 0 every record suffices and at 100 XOR, pair and AND suffice. At every interior setting the support contains all four rows.

In the CSV each recovery column uses 1 for yes. The worst fair test gives equal mass to one colliding pair and hence one bit, or zero if every required pair separates. The conditional column instead sums the two-outcome contributions of every record cell. For counts a,b each contribution is

$$
\frac{(a+b)\ln(a+b)-a\ln a-b\ln b}{200\ln 2}
$$

with the term at zero taken as zero. The verifier uses 60 decimal digits internally, normalizes the exact all-pure and all-balanced endpoints, and exports nine decimal places for machine comparisons. The credits and collision results are integers. The logarithmic values are numerical evaluations. Lean proves the finite support, pair, weight, and single-bit affine claims. It does not verify real logarithms, the interpreter, or a source of physical observations.

## Replay

Use Lean 4.36.0 on PATH, Python 3.12 and the [pinned CLI](../../README.md) at the absolute path in BIN. Run from this folder.

```bash
set -o pipefail
python3 -IB verify.py "$BIN" | diff -u verify.log -
```

The default command checks the retained files and compiles the self-contained Lean source. The optional `--write` flag regenerates the native input, evidence and CSV in a disposable copy.
