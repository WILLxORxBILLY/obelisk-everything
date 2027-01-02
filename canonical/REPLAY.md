# Reproduce the integration

Use Git 2.56.1, Python 3.12 (standard library), Rust/Cargo 1.88.0 with the archived Cargo.lock, Lean 4.36.0 and 4.15.0, and Node 24.22.3. Rustup and elan are optional toolchain managers. Keep the full commit graph. Sparse checkout avoids downloading multi-gigabyte archives merely to run the compiler.

```sh
git clone --filter=blob:none --sparse https://github.com/WILLxORxBILLY/obelisk-everything.git
cd obelisk-everything
git switch main
git sparse-checkout set canonical provenance \
  20261222-repo-obelisk-obl-foundations/fundamental-9d56c052 \
  20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core \
  20261222-repo-obelisk-v6/core/Obelisk \
  20261222-repo-obelisk-v6/core/ObeliskV6/Forms
git rev-parse HEAD
sh provenance/git-identity-preflight.sh configure
rustup toolchain install 1.88.0 --profile minimal
export RUSTUP_TOOLCHAIN=1.88.0
python3 -I canonical/tools/replay.py
B="$(git rev-parse --absolute-git-dir)/obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
"$B" dict
"$B" check canonical/fixture/closure.obl
"$B" run canonical/fixture/closure.obl
```

[The Rust code](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) evaluates covers at 2071, force at 2140, derive at 2309, compile at 2393 and reuse at 2465. The stand-in implements Space (including the binary basis and pairing) and receipt wrapping, so these tests do not establish original v8 equivalence. No Python evaluator supplies the native verdict. The test driver independently checks the four-state quotient after native execution.

The dictionary order is `model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute`. See [the dictionary](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) for domains and costs. The earlier recursive surface, Fundamental, the refusal-aware fork and the five JSON engines have distinct contracts. Source parsing, formula synthesis, continuation compilation and circuit emission are separate operations.

## Longer checks

```sh
python3 -I canonical/tools/replay.py --concordance
python3 -I canonical/tools/recovered.py
python3 -I canonical/tools/phase.py
python3 -I canonical/tools/center.py
elan toolchain install leanprover/lean4:v4.36.0
elan toolchain install leanprover/lean4:v4.15.0
ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0 python3 -I canonical/tools/lean.py
ELAN_TOOLCHAIN=leanprover/lean4:v4.15.0 python3 -I canonical/tools/lean.py chain
python3 -B canonical/tools/check.py
git fsck --connectivity-only --no-dangling
```

Use the exact Lean binary on PATH when working without elan. The chain takes several minutes. View [the diagram](ATLAS.md) in GitHub Markdown or any Mermaid-enabled Markdown viewer. The [earlier visual atlas](https://github.com/WILLxORxBILLY/obelisk-everything/tree/211fd31ef3c88f340b6bf17109c31e2c51b58968/deep-pass-20261222/visual-atlas) is a separate historical visualization.

## Evidence ledger

| Scope | Integration run and limitation |
|---|---|
| finite-rust | Locked build, dictionary bijection and static-invariant tests passed. Five example results matched archived payloads after excluding the Lean field. Nine fixture verdicts ran and nine individual reversals were rejected for verdict mismatch. |
| finite-recovered | Nine extracted snippets gave 33 accepted judgments and 33 rejected inversions. Programs 1, 5, 6 and 8 needed model headers. The extractor itself completed definitions in 5 and 6. Separately, 58 numbered programs at bc00ef2a gave 3,758 accepted and 3,758 rejected reversals. |
| Concordance | Eight of 17 whole files passed. MovingAtlas contributed 960, PortConcordance 2,404 and the six XX, XXIII and XXV files 372. All 372 individual reversals failed. Ten isolated model blocks contributed 314 more judgments. Blocks are checked separately, without claiming cross-block execution. |
| Known incompatibilities | Concordance, ConeCorrespondence, MatchingContinuum, PhaseControl and SimultaneousControl contain multiple models. Six isolated blocks still fail due to scalar versus case-vector typing, four-argument enact or a 70-case mask. SplitBridge also uses four arguments. StaticCharged, StaticEntire and StaticSingular require 120, 256 and 136 cases against a 64-case truth mask. Original sources are preserved unchanged. |
| finite-signed | Independent Python replay of XXV checked E and U, 65,536 reports each, deletion controls and signed paths. The 203-pulse result concerns this supplied compilation. |
| finite-phase | Node replay matched XXVI fixture fields and counts, XXVII computed fields, XXVIII GL and triangle/center fields, and XXIX matrices, spans, norms and coinvariants. Expanded sign lists are not stored in the XXVI receipt. Cyclic checks include deterministic samples. Finite verification does not kernel-check the general categorical proofs. |
| lean-dictionary | Lean 4.36.0 built the 20-module ForceDictionary closure with v7 first, v6 fallback. 53 printed axiom reports. The token uniqueness theorem uses no axioms. The reported formula and covers proofs use propext and Quot.sound. |
| lean-chain | The independent Chain.lean passed Lean 4.15.0 with warnings as errors. All 465 printed axiom reports matched the pinned log. Across both builds the printed dependencies were limited to propext, Classical.choice and Quot.sound, with no sorryAx. A 4.36 warning-strict trial rejects the old Chain syntax including deprecated if_true. Keep the pins separate. |
| Other statuses | Primitive and definition identify admitted semantics. Conditional means a written consequence under stated hypotheses. Reported, external-comparison and separate-model entries retain source status. Corrected or retired-rule preserves the former reading. Open entries and open equivalences are unresolved. Physical-model entries require the declared apparatus and are not hardware demonstrations. |

The five full Rust conformance tests that invoke generated Lean certificates were not certified here. That path additionally imports StandardComplexity, PanelCost and Mathlib. The two Lean checks above concern the stated declarations, not a proof that the Rust binary implements them. No CI or device run was used.

The XXIX bridge added 24 native judgments with 24 individual inversions and 238 binary basis deletion controls. Its supplied matrices come from the archived signed compiler. The .obl fragments verify observability and reconstruction under explicitly supplied read tables. The original grade logic does not automatically provide a phase read.
