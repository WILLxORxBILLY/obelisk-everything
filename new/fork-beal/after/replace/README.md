# 07 · Seed replacement

[1. Exact start cost](BUDGET.md) · [2. Sharp path threshold](HOPS.md) · [3. Full syntax](SYNTAX.md) · [Native controls](native/README.md) · [Report 06](../glue/REPORT.md)

This study begins at `b92c5b029b0a14471d9732aa56aa42fe86aa6864`. All additional conditions are hypotheses of specific theorems. The original promise authorizes arbitrary replacement. No physical process, preferred observation or transition rule is assumed.

| Checked module | Scope | Log |
|---|---|---|
| [Pack.lean](Pack.lean) | Character sum bound and leaf exponents, given the stated cancellation and dimension hypotheses | [6](Pack.log) |
| [Slice.lean](Slice.lean) | Bias transfer to intersections, hitting, verified scan on a legal subset | [6](Slice.log) |
| [Move.lean](native/Move.lean) | Odd-parity immobility and two-flip routing for arbitrary lengths | [10](native/Move.lean.log) |
| [Replace.obl](native/Replace.obl) | Two disclosed sources, 34 Force, 10 coverage and 16 build judgments with individual reversal controls | [Native log](native/verify.log) |

From this directory with Lean 4.36.0 and Python 3.12, run

```sh
set -eo pipefail
python3 -IB verify.py | diff -u rebuild.log -
python3 -IB syntax.py | diff -u syntax.log -
```

[Driver](verify.py) · [Isolated rebuild](rebuild.log) · [Five serialized variants](syntax.py) · [Syntax log](syntax.log). Both exit zero. No added axioms, placeholders or native proof shortcuts. The checks allow only standard Lean dependencies or none. The [separate Obelisk replay](native/README.md#4-reproduction) needs the pinned external CLI, Lean dictionary and replacement for its missing unused import. Both the isolated certificate and the unedited export were checked. The circuit decompositions, asymptotic counts, geometric and complexity arguments are written proofs unless specifically listed above.
