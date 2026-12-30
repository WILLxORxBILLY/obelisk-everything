# 07 · Seed replacement

**[Numbered report](REPORT.md) · [Six-view atlas](atlas.html) · [Source data](atlas.json)**

[1. Exact start cost](BUDGET.md) · [2. Sharp path threshold](HOPS.md) · [3. Full syntax](SYNTAX.md) · [4. Replacement criterion](SLICE.md) · [5. Encoded controls](CHECKS.md) · [Native controls](native/README.md) · [Report 06](../glue/REPORT.md)

This study begins at `b92c5b029b0a14471d9732aa56aa42fe86aa6864`. All additional conditions are hypotheses of specific theorems. The original promise authorizes arbitrary replacement. No physical process, preferred observation or transition rule is assumed.

| Checked module | Scope | Log |
|---|---|---|
| [Pack.lean](Pack.lean) | Character sum bound and leaf exponents, given the stated cancellation and dimension hypotheses | [6](Pack.log) |
| [Slice.lean](Slice.lean) | Bias transfer to intersections, hitting, verified scan on a legal subset | [6](Slice.log) |
| [Hop.lean](Hop.lean) | Margin cost, alignment, path invariance and union bound | [7](Hop.log) |
| [Move.lean](native/Move.lean) | Odd-parity immobility and two-flip routing for arbitrary lengths | [10](native/Move.lean.log) |
| [Replace.obl](native/Replace.obl) | Two disclosed sources, 34 Force, 10 coverage and 16 build judgments with individual reversal controls | [Native log](native/verify.log) |

From this directory with Lean 4.36.0 and Python 3.12, run

```sh
set -eo pipefail
python3 -IB verify.py | diff -u rebuild.log -
python3 -IB syntax.py | diff -u syntax.log -
```

[Driver](verify.py) · [Isolated rebuild](rebuild.log) · [Five serialized variants](syntax.py) · [Syntax log](syntax.log). Both exit zero. No added axioms, placeholders or native proof shortcuts. The checks allow only standard Lean dependencies or none. The [separate Obelisk replay](native/README.md#4-reproduction) needs the pinned external CLI, Lean dictionary and replacement for its missing unused import. Both the isolated certificate and the unedited export were checked. The circuit decompositions, asymptotic counts, geometric and complexity arguments are written proofs unless specifically listed above.

[Explicit transformations](CHECKS.md) · [Replacement condition and dual obstruction](SLICE.md)

For the finite data, use g++ with C++17, Python 3.12.14 and a writable temporary directory.

```sh
set -eo pipefail
out=$(mktemp -d)
g++ -O3 -std=c++17 -Wall -Wextra -Werror walsh.cpp -o "$out/walsh"
"$out/walsh" | diff -u walsh.log -
python3 -IB examples.py --numbers | diff -u examples.log -
```

The output multiset in the general hitting theorem is specified mathematically. It is not enumerated by this replay. The polynomial-size generator follows Viola's published theorem. The replay checks the finite primal and dual certificates independently using signed integer sums.

## Atlas replay

[Start cost](figures/cost.png) · [Proposal and failure tests](figures/proposal.png) · [Winner paths](figures/paths.png) · [Uniform scales](figures/scale.png) · [Address cost](figures/syntax.png) · [Native experiment](figures/native.png)

The [standalone HTML](atlas.html) embeds [the JSON](atlas.json). Its [template](template.html), [data driver](examples.py) and [Playwright tests](render.py) reproduce the six plates. With Playwright 1.62.0, Chromium 156.0.8078.79 at `/usr/bin/chromium` and Liberation fonts, run from this folder

```sh
set -eo pipefail
python3 -IB examples.py | diff -u examples.log -
python3 -IB render.py | diff -u render.log -
```

The default modes verify bytes. Pass `--write` to the corresponding driver to regenerate files. The browser checks include 377 rendered states, actual interactions, and viewport widths down to 320 pixels. Exact pixels depend on the recorded rendering environment. The logarithmic axes use the displayed bit counts. The raw lengths for the largest symbolic points are stored as decimal strings. No network is needed to explore the file.
