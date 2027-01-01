# Historical Lean restoration

The source pin is [243185ca](https://github.com/WILLxORxBILLY/obelisk-everything/tree/243185caaf5a09a96cb0eba3c5782907bdcf5c40). [Manifest](manifest.json) gives each original path, byte count, SHA-256 and Git blob ID. These are exact archived bytes assembled across several source roots. Their coexistence in this snapshot does not establish which local checkout produced the historical logs.

- [Original machine, classes, bridges and parity proof](sources/StandardComplexity.lean) · [19 historical axiom reports](StandardComplexity.log)
- [Original 20-group catalog](Complexity.md) · [ForceDictionary](sources/ForceDictionary.lean) · [10 historical axiom reports](ForceDictionary.log) · [PanelCost](sources/ObeliskV6/Analysis/Record/PanelCost.lean)
- [New build receipt](replay.log) · [Adapted excerpt receipt](slice.log) · [Complexity restoration handoff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a7ff74d57add84850142bfd5aeb94fa0c2842527/new/joint-acquisition-frontier/STANDARD-COMPLEXITY-RESTORATION-20270101.md)

## Replay

Use Python 3 with assertions enabled and Lean 4.36.0 on PATH, or set LEAN to the absolute path of that executable. From this directory run

```sh
python3 -B replay.py --audit-only
python3 -B replay.py
python3 -B slice.py
python3 -B slice.py --stdout
```

Add `--git` to either replay.py command in a repository containing the pin for a second comparison of all 52 entries directly against Git. The default replay checks local file hashes without network access, traverses explicit source imports and builds into a fresh temporary directory with an isolated LEAN_PATH. No .olean files are distributed. The two deliberately blocked import probes are expected failures.

## What is restored

Of 46 original Lean files in the reachable import graph, 29 build under the isolated toolchain. This includes the complete 20-file non-toolchain dependency closure rooted at ForceDictionary, with all ten printed axiom reports compared to the old log after whitespace normalization. OneOther was recovered from the original-complexity replay and placed at its module path. The catalog’s original relative link is historical. Use the source link above.

```text
StandardComplexity
├── ForceDictionary → UnifiedDots, Fundamental and dependencies
├── Mathlib (four direct leaf imports)
└── ObeliskV6.Analysis.Record.PanelCost
    ├── Obelisk.Readings.OneOther
    ├── ObeliskV6.Analysis.Information.SignCircuitCut → … → Mathlib
    └── ObeliskV6.Analysis.Record.PanelEntropy   [missing]
```

PanelEntropy is absent as a loose Lean source or compiled module in the pinned tree examined. Additional dependencies behind that missing file are unknown. Mathlib is absent from the isolated replay. The historical [v6 package reference](env/lake-manifest.json) names mathlib4 fc4f59e577feb1a4956671bc04ac18aaaf8cd842, but installing that alone would still leave PanelEntropy unresolved. No stub is supplied. The 19 names in StandardComplexity.log are checked against source directives in order. **No fresh full StandardComplexity build is claimed.**

## Separate adapted check

[slice.py](slice.py) concatenates verbatim StandardComplexity lines 46–49, 52–77, 82–88, 93–520, 1536–1669, 1671–1675 and 1687–1689. This retains the DTM transition and space proofs, the class definitions including SharpP with every witness length from zero through its bound, five class inclusions, and the uniform parity machine and eventual-blindness proofs. The two Fintype instances, composition, countability, panel results and other unselected sections are outside this check.

The local prelude uses Std, the exact [Perp.Question](prerequisite/Perp.lean) line 8, predicate-set notation, a proved list replication lemma and the two-line eventual agreement predicate with Nat written out. The latter expands lines 18–19 of the older minimum-recovery/asymptotic/Asymptotic.lean in 20261222-drive-obelisk/obelisk-v6-wt at the same pin, blob 5e4877b512e22ddc27a8ee24e99e0430a680cebc. It does not establish the provenance of the missing panel module.

Eight adapted axiom reports were checked. Five match the old lists. The adapted P inclusions into P/poly, NP and coNP additionally report Quot.sound. Neither replay certifies a new reduction or counting algorithm as a formal DTM implementation.
