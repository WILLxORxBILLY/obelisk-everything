# 04 · What syntax must reveal

**[Numbered proof report](REPORT.md) · [Interactive atlas](atlas.html) · [Exact source data](atlas.json) · [Static figures](figures)**

[1. Forced certificate sensitivity](FIBRE.md) · [Native controls](native/README.md) · [Previous bridge](../bridge/REPORT.md)

New work from `f039bab6e988deca2261244b54f286bced01cd8a`. See the [promise](../PROMISE.md), [Obelisk cost semantics](../../ALGORITHM.md) and [provenance](../../PROVENANCE.md). No change to archived declarations.

| Lean module | Formal result | Reports |
|---|---|---|
| [Masked](Masked.lean) | Raw assignment equivalence, guard survival and infeasibility | [6](Masked.log) |
| [Fibre](Fibre.lean) | Missed ranks, fixed certificate and unanimity | [5](Fibre.log) |
| [SignCost](SignCost.lean) | Identity translation and free-decoder bound | [3](SignCost.log) |

Lean 4.36.0 with the previous pinned Mathlib. Each command `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` exited zero, in table order with `Guard` and `Bound` available, and `OUT` on `LEAN_PATH`. [Native replay](native/verify.log) reproduced 44 judgments, their individual reversals and the two certificate checks. The [documented replacement import](native/README.md) remains necessary for the raw export. Complexity claims and the instantiation of the finite lemmas are written proofs.

[2. Diagonal and disjoint pairs](TAGS.md) · [3. Blueprint thresholds](CAPACITY.md) · [4. Conditional converse](COLOURS.md) · [5. Swap-invariant families](SWAPS.md) · [Primary references](SOURCES.md)

| Additional module | Formal result | Reports |
|---|---|---|
| [Tags4](Tags4.lean) | Negative flag, coNP pair logic, diagonal and separation | [4](Tags4.log) |
| [Palette](Palette.lean) | Finite recoding proof and half-support query bound | [4](Palette.log) |
| [Arms](Arms.lean) | Exact threshold multiplicity and least vector in the control | [5](Arms.log) |
| [Orbit](Orbit.lean) | CNF model indexing, transitivity and the sharp family lower bound | [8](Orbit.log) |

[Fresh rebuild](rebuild.log) · [Driver](verify.py). In this directory run `set -eo pipefail` then `python3 -IB verify.py "$MATHLIB" | diff -u rebuild.log -` with Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) on PATH and a built Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. All 45 modules compiled without a study object cache and imported together. The seven new modules have 35 dependency reports. Exit zero. The logical proofs, the written complexity arguments and the concrete native replay have distinct scopes.

## Replaying the figures

Open `atlas.html` in a local browser with JavaScript enabled. The [template](template.html) reuses typography and navigation from [report 03](../bridge/template.html). All seven views embed the [exact JSON](atlas.json). No server or network is necessary.

| View | Control | Static capture |
|---|---|---|
| [Equal models](atlas.html#models) | 16 native pairs before and after the fix | [Models](figures/models.png) |
| [Product cost](atlas.html#cost) | Exact translation matrix and 12 two-formula layouts | [Cost](figures/cost.png) |
| [Diagonal tags](atlas.html#tags) | Four tags and 81 possible tables | [Tags](figures/tags.png) |
| [Seed access](atlas.html#colours) | 93 explicit colour CNFs and 1,488 assignments | [Colours](figures/colours.png) |
| [Capacity](atlas.html#capacity) | Eight systems and 510 accepted vectors | [Arms](figures/capacity.png) |
| [Cap profile](atlas.html#profile) | Hypothetical endpoint and 30 fixed-density cases | [Profile](figures/profile.png) |
| [Swaps](atlas.html#swaps) | 510 model indices and 44 sharp orbit bounds | [Swaps](figures/swaps.png) |

From here run the following in Python 3.12.

```sh
set -eo pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

The [data builder](build.py) uses the standard library and the [prior encoder](../witness/scale/scale.py). It checks each small projected colour assignment against the exact clauses, with all gate values uniquely specified by equivalences, and additionally exhausts full assignments through 12 variables. It tests all probe subsets through eight seeds. The arms check enumerates positive arm values through 3, covering every possible accepted value and one excess value by the second inequality. The larger layouts are size controls. [Arithmetic log](build.log).

[Browser verification](render.py) uses Playwright and `/usr/bin/chromium`. It checks 919 view states, narrow-screen layout, navigation, interaction and PNG bytes. Exact pixel identity depends on [the recorded Chromium version](render.log) and Liberation fonts. Append `--write` to each command without the diff to regenerate the files. Both checks exited zero.
