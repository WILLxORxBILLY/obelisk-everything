# Independent replay of the one-bit characterization

For a fixed language `b` satisfying the archive's `NPComplete b`, the following statements are equivalent.

* `ClassP ≠ ClassNP`.
* For every finite list of `ClassP` questions, two actual bit strings give identical answers to the entire list and opposite answers to `b`.

[AllPanels.lean](AllPanels.lean) proves this consequence directly. If a list admits no such pair, its answers determine `b`. The archived finite-support and closure theorems then put `b` in `ClassP`. Conversely, if `b` belongs to `ClassP`, the one-question list containing `b` rules out the pair. The first lemma works for arbitrary `b`, with `b ∉ ClassP` on the left.

This gives a **condition for separation**. It leaves existence of the pairs open. The input pair may depend on the whole list. The proof supplies no simultaneous cube for several hidden answers, infinite multiplicity on a fibre, or lower bound against all polynomial-time panels.

## Which source ran

[archive.log](archive.log) gives line-numbered source extracts and hashes at commit `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`. The [archived theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean#L1456-L1461) states that `ClassP = ClassNP` iff some panel in a specified exhausting schedule has score zero. It assumes `NPComplete L₀`. Exhaustion requires every fixed question to occur in every sufficiently late list. Lists need not be nested.

The original import chain failed. `StandardComplexity.lean` requires `PanelCost`, which imports `ObeliskV6.Analysis.Record.PanelEntropy`. Lean reported a missing object for that module. The pinned tree contains no tracked file named `PanelEntropy.lean`. The v7 `WALL.md` lines 131684–131726 preserve theorem statements and axiom reports. The original `StandardComplexity.log` lines 17–19 also report axioms. Both are historical evidence.

The generated `StandardReplay.lean` replaces only line 1 with `import PanelReplay`. The script checks the original SHA-256 and preserves every subsequent byte. It uses the pinned, independently archived `Asymptotic`, `Calculus`, `Perp`, `Cohen`, `Other` and foundation sources. [PanelReplay.lean](PanelReplay.lean) is new work.

* `E` is 1 exactly when two inputs in one attained record give opposite target answers. Otherwise it is 0. The decoder in `zero_iff` is defined on attained records alone.
* `unique_binary_score` proves uniqueness **given** a binary range and the decoder criterion. The surviving `PanelCost.minimum` uses the binary range on encoder panels. The replay uses the binary indicator on all panels. It does not recreate the unavailable posterior, conditional entropy or maximization proof.
* `finite_iff_zero` and `escapes_iff` recover the displayed equivalences using finite determination and exhaustion. The untouched theorem body then rewrites through `np_complete_in_P_iff_P_eq_NP` and `ClassP_eq_double_annihilator`.

The exact machine and reduction definitions matter. `ClassNP` requires polynomial verifier halting on witnesses satisfying the stated length bound. `NPComplete` means membership plus a reduction from every language in this `ClassNP`. The source's `InFP` requires polynomial output length and preservation of every `ClassP` language under pullback. It does not explicitly require a polynomial-time machine computing the map. This replay does not prove equivalence to that alternative definition or instantiate completeness.

## Reproduce

Use Python 3 and Git in this checkout with the pinned source objects available. Put Lean 4.36.0 commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH. Supply a built mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` including its Lake dependencies. From this directory run

```sh
python3 -B witnesses.py
env -u REPLAY_CACHE python3 replay.py /path/to/mathlib4
```

The default command requests a fresh build of project sources in a temporary directory. The uncached run was stopped before completion. [replay.log](replay.log) records the faster run with `REPLAY_CACHE` set to a colon-separated list of trusted Lean module roots. Each reused object requires an adjacent source file byte-identical to the pinned source. This checks source identity and trusts the cached objects. Lean freshly checked `PanelReplay`, `StandardReplay` and `AllPanels` with warnings treated as errors. Their axiom reports use only `propext`, `Classical.choice` and `Quot.sound`.

Lines 58–86 of the replay log match the entire archived `StandardComplexity.log` byte for byte, SHA-256 `800d7c190422a330efa19533ae045ce899fc7a8b9a0d9bbe1935c8360c0ab334`. Matching axiom reports leave the change of dependency in place.
The default command rebuilds project sources in a temporary directory. [replay.log](replay.log) records the clean run of all 38 modules without cached project dependencies. The check uses the prebuilt pinned mathlib. Lines 58–86 match the full archived `StandardComplexity.log` byte for byte. An optional `REPLAY_CACHE` path list allows reusing compiled dependencies with adjacent byte-matching sources. It always rebuilds the three final modules.

## Unedited native certificates

The [original interpreter](../native/README.md) emits `import StandardComplexity` even in programs that never use it. Without that dependency `certify` exits 2. The original finite replays isolated that diagnostic and checked the exports after removing the unused import.

[exports.py](exports.py) supplies the dependency by compiling a one-line module `StandardComplexity.lean` containing `import StandardReplay`. The latter is the independent reconstruction described above. With this build, **the unmodified CLI verified all seven unedited exports**, 111 judgments and 112 generated theorems. One Sharp judgment requests two outputs. [Receipts and SHA-256](exports.log). The script requires the full native payloads and dependency reports to match the earlier runs, and checks that removing the single import from each fresh export yields exactly the tracked file. The certificate hash is checked against the bytes written by the CLI.

```sh
python3 -B exports.py /path/to/mathlib4 /path/to/obelisk-lang
```

The recorded certificate pass reused the 35 byte-matched dependency objects via `REPLAY_CACHE` and recompiled the final three modules. The separate [38-module build](replay.log) used no cached project dependencies. These checks establish the result with the named replacement. The original missing source remains unrecovered.
