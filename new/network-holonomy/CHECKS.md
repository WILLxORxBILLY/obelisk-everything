# Verification and replay

[Theorem](README.md) · [Source-by-source implications](Bridges.md) · [Run log](evidence/replay.txt) · [File inventory](SHA256SUMS)

Isolated continuation of [78cc9c69](https://github.com/WILLxORxBILLY/obelisk-everything/tree/78cc9c69eaba7d1d61f6d39f283bf2037586ce49/new/apex-intrinsic) under `new/network-holonomy` only. Written proofs give the general statements. The finite controls are independent checks at specified sizes. No priority, physical hardware or automatic firing claim.

## Replay

Use Bash in this directory on Linux. Use Lean 4.36.0 on PATH (Std only), Rust/Cargo 1.90.0 with access to locked crates, Python 3.12.14 and Node 24.22.3. For byte reproduction of the illustrated plates use the same Matplotlib 3.10.8 and fonts. Browser tests used Playwright 1.62.0 with system Chromium 156.0.8078.79. Override `CHROMIUM` for a different executable. The standalone HTML opens without a server or network.

**Downloaded replay bundle.** Extract it and enter `Obelisk-network`. The two native source trees and the commit ID are included. Third-party packages and toolchains are external.

```bash
set -e
sha256sum -c BUNDLE.sha256
sha256sum -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --locked)
export B="$PWD/compiler/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > /tmp/obelisk-network-run.txt
diff -u evidence/replay.txt /tmp/obelisk-network-run.txt
```

**Repository route.** The build script extracts the two exact pinned trees from the consolidated ancestor into a fresh directory. From this research directory run

```bash
set -e
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
bash native-build.sh "$tmp/build" "$(git rev-parse --show-toplevel)"
export B="$tmp/build/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > "$tmp/run.txt"
diff -u evidence/replay.txt "$tmp/run.txt"
python3 bundle.py "$tmp/replay.zip"
```

For a reduced check with no browser or rendering set `CHECK_UI=0 CHECK_PLATES=0` on the replay invocation and omit the output diff. The commands `python3 verify.py`, `lean Network.lean` and `node controls/verify.mjs` are independently usable. Inputs for [the native generator](native_gen.py) are explicit in the code. Its default mode compares bytes and `--write` regenerates Book, Subdivide and Dual only.

## Scope of checks

| Layer | Checked result, exit 0 unless specified |
|---|---|
| [Lean](Network.lean) | Lean 4.36.0, commit `611c117`. Arbitrary symmetric binary discrepancy relation, closed walks iff compatible flips, freedom on components, commuting squares, at most one exceptional page, decoder criterion, deterministic collision, autonomous splicing and erased-spine ambiguity. Nine `#print axioms` reports. Seven free of axioms, two use `propext`, `Classical.choice` and `Quot.sound` for representatives. No placeholders, custom axioms or Mathlib. The saturated classification, counting, real analysis and physical scope are written proofs. |
| [Enumeration](verify.py) | 760 discrepancy assignments across simple layouts through four vertices checked against direct enumeration of all potentials. For up to four questions, direct named trials on every contact subset versus independent slot unions, including split-host ranks. Saturated named trials through six questions (45,427 at six, with possible redundant presentations). Lookup by degree signature in this finite census of realizable connected layouts is a check of the four exceptional shapes, not the general proof. |
| Networks | All eight classes on subdivided $K_4$ from the actual .obl case columns. Independent integer trace products versus endpoint following. Books through eight pages, exhaustive fixed simple tests just below and at the bound with early exit on success, adaptive minimax, and 2,728 erasure partitions through five pages. |
| Measures | Exact rational radius thresholds 24 and 518. Rank and Walsh checks on 1,154 partitions of two through seven cells of origin. Direct 294-label crossing example. All 28 nondegenerate four-dimensional forms and all subsets of the four positive tests. Pinned Node verifier matches its ten rows through dimension 20. |
| [Interpreter](native_check.py) | Fresh `cargo build --locked`, `check` and `run` on seven local files (198 judgments) and six pinned Origin files (85 judgments). Source digest and proof/refutation outcomes checked. Independent determinant magnitudes for witness tests. Two intentional errors, exit 2 each, require exact cause for coincident ends and a partial transform passed to total compile. |
| [Browser](browser_check.py) | Offline headless page, all three panels at five widths and both themes. Books through seven, complement flips on 15 triangles, eight rail subsets and exact rational comparison on both sides of 22 thresholds. [Plates](plates.py) regenerate to matched PNG and SVG bytes in the verification environment. |

**Native qualification.** The collected [interpreter](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L656-L736) and [engine](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) are used with the archive's [stand-in for the unavailable original core](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/obl-20261223/obl/obelisk-core-stand-in/src/lib.rs). It supplies Space and receipt functions. The tree IDs are `fb4005dcd47245e9395014c049f1dfdba70d6698` and `d3fa6b7f50383c662c439463be8903eea9ac8aa5`. These trials execute real line permissions, witnesses, case tables and turns. Network assembly, port installation, path following, code minimization and the geometric cut are explicitly modelled outside the 32 words. In particular each Subdivide contact uses its own oriented preparation. None of this authenticates actual external encounters.

## Pinned sources and reused data

* `native/Bypass.obl`, `Projection.obl`, `Partial.obl.reject`, `Zero.obl.reject` and `native-build.sh` reproduce the parent controls or build recipe. [Parent source ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/78cc9c69eaba7d1d61f6d39f283bf2037586ce49/new/apex-intrinsic/CHECKS.md) pins the V6 cone, contraction, sealed apex, bridge and fixed menu definitions. No additional collapse operator is imported.
* `controls/*.obl` are byte copies from [Origin junction](https://github.com/WILLxORxBILLY/obelisk-everything/tree/61d4e68c4104893a2702fe5285cd47796649f0fc/new/relational-origin/junction) and [Corner](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d4e68c4104893a2702fe5285cd47796649f0fc/new/relational-origin/silence/Corner.obl). The pinned claims in [Bridges](Bridges.md) are from Reports 24–27. The Corner trial checks finite child arithmetic. Global non-certification comes from the quantified deletion proof.
* `controls/verify.mjs` and `counts.tsv` are byte copies of [the positive-certificate controls](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate). The outside reports from Observer at `bc16d7c3` and entropy at `05f968ac` are cited at point of use. Their entire execution suites were not rerun. The network reductions and explicit populations here can be checked independently.
