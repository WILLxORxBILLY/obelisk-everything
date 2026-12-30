# 05 · Exclusion and guarded syntax

**[Numbered report](REPORT.md) · [Offline explorer](atlas.html) · [Exact data](atlas.json) · [Figures](figures)**

[1. Adaptive reductions](ROUNDS.md) · [Native controls](native/README.md) · [Previous report](../sensitivity/REPORT.md)

New work from `35dd66849f303464364d5025ab595e9f7a8d2b83`. The [actual CNF promise](../PROMISE.md) and [shared-product operations](../../ALGORITHM.md) are unchanged. The oracle lower bounds refer to a restricted access model.

| Module | Lean statements | Dependency reports |
|---|---|---|
| [Conflict](Conflict.lean) | Residual width descent, opposite trace replies and spare colour | [3](Conflict.log) |
| [Reserve](Reserve.lean) | Transversal alternative, simultaneous disjoint choices, batch recurrence | [3](Reserve.log) |

Use Lean 4.36.0, built Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the prior [dependency order](../sensitivity/verify.py). With `SignCost` on `LEAN_PATH` run `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` in table order with `OUT` on that path. Exit zero. The [native replay](native/verify.log) also passed 49 judgments and 49 isolated reversals on the guarded index control with two Lean checks. Its [import limitation](native/README.md#4-reproduction) is unchanged. The complexity arguments are written proofs.

[2. Global length bounds](LENGTHS.md) · [3. Uniform list characterization and sources](PROMISES.md) · [4. Blueprint comparison](PACKED.md)

| Module | Lean statements | Reports |
|---|---|---|
| [Slots](Slots.lean) | Signed slot satisfiability, negative invisibility, exact padding | [5](Slots.log) |
| [Headroom](Headroom.lean) | Rounded loss, strict slack and distinct valid prefix reductions | [4](Headroom.log) |
| [Stages](Stages.lean) | Charging different batches to the same world and budgeting all hits | [2](Stages.log) |

[Fresh log](rebuild.log) · [Driver](verify.py). Run `set -eo pipefail` then `python3 -IB verify.py "$MATHLIB" | diff -u rebuild.log -`. The pinned compiler built 50 modules in a temporary path with no prior study objects, matched the individual logs, checked the dependency reports and imported all 50 together. The five new modules have 17 reports. The CNF family and complexity class arguments, adversary and complete network lifting are written proofs.

## Reproduction of controls and figures

The [builder](build.py) uses integer arithmetic and imports the [previous gamma serializer](../witness/scale/scale.py). The [template](template.html) has no network dependencies and reuses display styles from report 04. Open the assembled [HTML](atlas.html) locally. The JSON is embedded byte for byte except for the trailing newline. Use Python 3.12.14, Playwright 1.62.0 for Python and `/usr/bin/chromium` in the recorded environment with Liberation fonts. Pixel agreement depends on the renderer. From this directory run

```sh
set -eo pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB decode.py | diff -u decode.log -
python3 -IB render.py | diff -u render.log -
```

Passing `--write` to the two scripts in order regenerates the data, HTML and PNGs. The [data log](build.log) and [render log](render.log) record the checked counts. They cover six desktop views, 687 interactively recomputed states, physical select and button operations at 375 CSS pixels, expanded encodings and byte comparison of the full-page PNGs.

| View | Source data in `atlas.json` and scope |
|---|---|
| [Exclusion](figures/rounds.png) | `budget` rows are J, s, b, n, r, single-colour test, arbitrary test as decimal, two proof flags and minimum forced count of batches with new conflicts. Four direct reads, T = br. Zero for the last value means the third bound gives no positive count. These are sufficient obstructions, with no matching upper bounds asserted. |
| [Trace test](figures/trace.png) | `trace` lists the four traces (output then demands with null for unused), all membership patterns, drops and triple checks. `hits` has six local addresses and ordered collision pairs, with residual footprints after forced blanks. These tiny controls do not need to satisfy the global density premise. |
| [Guard cube](figures/guards.png) | `native` is the four-bit [evidence](native/fixtures.json). `signed` varies six bits and pins only the zero index. The two full assignment sets, actual clauses and bit strings are recorded before and after the fix. For A use the same source slice as in the native data. |
| [Cost and length](figures/cost.png) | `lengths` uses the unit contradiction with one occurrence of each additional variable. Each segment entry is slot count, framed length, free bits, number of smaller and larger tautologies enlarged. Four sampled runs begin at slot counts $n^2,n^2+1,2n^2,n^3-1$. The table checks every gap in these runs. For up to four source variables the first padded list is serialized and decoded in full. The general interval proof is in [section 2](LENGTHS.md). |
| [Packed bits](figures/packed.png) | `packed` contains transitions, slacks at both radices, the seven clauses and source bits, the integer parameter computation and both chains of rounded terms. Sizes refer to the explicit representation in [section 4](PACKED.md). The giant graph is represented by counts only. |
| [Hierarchy](figures/profile.png) | `recodes` contains one fully serialized modulo map per arity 1–4, the gate and CNF sizes, encoded formula and all enabled satisfying assignments. The [independent reader](decode.py) parses both serializations, exhausts seeds and prefixes and rejects each isolated non-seed flip ([log](decode.log)). The wire type bit is 0 for NOT and 1 for AND. Seeds precede constant 0, constant 1 and then the gate wires. Tied prefix variables precede these in the CNF. The profile selector is hypothetical. |

These examples have no claimed exceptional negative source, learned panel or deterministic isolation procedure. No numerical example supplies an asymptotic premise.
