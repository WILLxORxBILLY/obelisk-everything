# Replay and dependency guide

From the extracted ZIP root first run `sha256sum --check --quiet SHA256SUMS`. Enter `new/blueprint-aperture` in the bundle or repository. Use Bash, Python 3.12 with assertions, Rust and Cargo 1.90 with rustfmt, Lean 4.36.0 and available pinned Cargo dependencies. The optional browser pass uses Python Playwright and Chromium. The illustrated reading edition uses Pandoc. All new source programs are plain text.

## Full historical replay

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

The cold setup checks 77 archived programs and 289 judgments. The verifier builds the locked release interpreter, compares its dictionary, recompiles Rust and Lean, checks the audit, regenerates all emitted source bytes and receipts, executes the programs and flips every individual judgment. No new binaries are needed inside the repository. The result should match [the recorded output](evidence/replay.log) with host version information adjusted if needed. For single runs after building use

```sh
exe="$d/engine/target/release/obelisk-lang"
"$exe" run native/Tiny.obl
"$exe" run native/MinU12.obl > "$d/min.json"
"$exe" run native/WireU14.obl > "$d/lead.json"
"$exe" run native/Halt.obl > "$d/halt.json"
"$exe" run native/Go.obl > "$d/go.json"
```

A smaller check is `python3 -Bu verify.py --receipts-only`. It still runs the independent Rust, Lean, dictionary source and numerical checks. It omits historical interpreter execution and actual assertion flips. Add `--browser` for offline rendering and browser tests. To create print plates run `python3 -B visual/check.py --browser --snapshots "$d/visual"`. Open [the atlas](visual/index.html) as a local file. Browser interactions issue simulated steps. The browser also evaluates indexed native dataflow on 36 fixed source fixtures. See [visual checks](visual/README.md).

## What is verified

| Driver | Material | Runs |
|---|---|---:|
| [device](device.py) | 28 three-panel apertures plus both eight-arm races | 30 |
| [minimal](minimal.py) | Aggregate service optimum for both frames and every mask | 28 |
| [ordered](ordered.py) | Ordered lead and swapped test, plus four spare pair encodings | 24 |
| [feedback](feedback.py) | PairFold feedback, refusal, held and stopped programs | 8 |
| [controls](controls.py) | Full, Tiny, Halt and original peer Aggregate | 4 |
| [monitor](monitor.py) | Two seven-arm fixed receiver scans | 2 |
| [audit](audit/verify.py) | Common prefix, labels and eight four-way route instantiations | 10 |

The 95 new primary programs contain 98 judgments including four in Tiny. [Aggregate](peers/Aggregate.obl) adds 147. [The audit](audit/checks.log) adds 42. The complete run has 106 positive instances and 287 individual polarity inversions. Five additional expected checker and evaluation failures run separately. For each reversed judgment the verifier requires the exact failing index and exit status, with unchanged scored results. The primary harness checks 29,774 observed bits. A force assertion compares a constant zero input record at value zero against the difference from the expected record. Expected arrays are confined to the testing suffix. They do not supply commands. The peer file is replayed verbatim. None of these native assertions is presented as a generated kernel proof.

[interpreter.rs](interpreter.rs) independently replays the 95 new primary programs in the subset of operations used here. [service.rs](service.rs) checks geometry, the installed service, response policy counts, activation channels and reversal independently of the archived evaluator. [Lean guide](lean/README.md) lists the scope of the six modules. [The dependency printout](lean/axioms.txt) has 35 theorem lines. The Lean lemmas cover finite algebra, coverage, access and issuance implications. They do not verify the entire historical implementation or certify physical equipment.

The [dependency index](evidence/dependencies.tsv) gives local path, SHA-256, Git blob, source commit and original path. Peer excerpts are byte copies. Internal links in upstream texts refer to their original directory layouts. The pinned Review [site law](peers/Sites.md), [binding analysis](peers/Binding.md), [Ground overview](peers/README.md) and [Observer 37](peers/REPORT-37.md) and [38](peers/REPORT-38.md) remain separate from our results. Earlier imported code comprises [PairFold](../blueprint-pairfold/pair.py), [machine](../blueprint-sparse/machine.py) and [native replay](../blueprint-sparse/native.py). The ZIP includes their needed files and the engine inputs, without recursively bundling earlier deliveries.

Each JSON line in [native](evidence/native.jsonl), [minimum](evidence/minimal.jsonl), [ordered](evidence/ordered.jsonl), [feedback](evidence/feedback.jsonl), [controls](evidence/controls.jsonl) and [rack](evidence/rack.jsonl) identifies a program. For generated sources the source hash includes model and judgments, the body hash excludes the model and final observed vector and force check. Cut counts are cumulative statement counts. Operation maps at cuts describe only the preceding segment. The cut hash covers the body prefix joined by line feeds without a final line feed. Whole-body operation maps include post-delivery checks. [Ledger](ledger.py) recomputes costs and checks common bodies and inventory. The archive includes fixed sources, exact observations, logs and rendering inputs. Browser, toolchains and their caches are external.
