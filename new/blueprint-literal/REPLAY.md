# Report 11 · Replay and interfaces

[Results](REPORT-11.md) · [Physical costs](ACCESS.md) · [Atlas](visual/index.html) · [Lean guide](lean/README.md)

## 1. Rebuild

Use the standalone ZIP or an equivalent checkout with access to historical objects. Run `sha256sum -c SHA256SUMS` from the extracted bundle root, then work inside `new/blueprint-literal`. Commands use Bash, Python 3.12 with assertions on, Lean 4.36.0 and Rust/Cargo 1.90 including rustfmt and Clippy. Browser checks use Playwright and Chromium. Toolchains, browser and Cargo caches are external. No new evaluator primitives, edited historical sources, substitute proofs or patched certificates are required.

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

The first replay stages the pinned compiler and checks 77 earlier native programs. The verifier builds its release binary and checks the dictionary. Add `--chunks` to execute all 201 additional chunk fixtures too. To avoid rebuilding the historical evaluator use `python3 -Bu verify.py --receipts-only --browser`. This regenerates and compares the twelve complete physical programs, performs the Rust and Lean tests, rebuilds the cost and cut tables and independently replays the streamed receipts. It does not run the historical evaluator. `--fast` skips the expensive cost-table regeneration and optimum search. Omit `--browser` for a byte-level atlas rebuild without the interaction check.

## 2. Actual native input

The four Dense files are [Load](native/Load.obl), [Join](native/Join.obl), [Split](native/Split.obl) and [Open](native/Open.obl). Prefix the names with Stride or Wide for the other builds. The first group of `read` lines is the pin binding. All data fields are unsigned and least-significant bit first. `zero` and `unit` are constants. [transport.py](native/transport.py) replaces only the input prefix and can put multiple independent lanes in a case. Products and XORs use the original `change` and `other`. None of the program bodies contains a fixture table.

| Command | Input | Output after valid bit |
|---|---|---|
| Load | start 6, actor 6 | out k |
| Open | code k | start 6, end 6, length 4, actor 6 |
| Join | left k, right k | out k |
| Split | code k | left k, right k |

These are response circuits. A rejected response has zero payload. The physical circuit additionally holds refused inputs, clears accepted operands on Join or Split and keeps the inputs of Load and Open. The last input position is never a free cut, duration or mode. On the unprefixed sources the prebound case loads 10 by 1, joins 356 with 390, or reads 11089. The exact geometry controls are [here](evidence/triangles.json). [Named reproduction](evidence/named-replay.json) includes source, body and evaluator hashes, all ordered input and output rows, and the cold-start blob. Its two length-ten balanced examples are different from the left folds of the physical runs.

## 3. Single-file turn execution

The twelve [compressed sources](native/turns) are complete ordinary text .obl programs, individually executable after decompression. They have a rank-four port matrix, one setup expression, actual nested `turn` expressions and final basis probes. They do not require any continuation host.

```sh
B="$d/engine/target/release/obelisk-lang"
xz -dc native/turns/StrideSplit.obl.xz > "$d/Split.obl"
"$B" run "$d/Split.obl" > "$d/Split.json"
python3 -B whole.py "$B"
```

[whole.py](whole.py) checks all slots in all twelve, including restoration of every blank. The prebound parent for Stride Split is 43214622107023557347. Its two child responses are 42847749422081150148 and 47825976242860982272. The parent becomes blank. To issue another input under the same static schedule run, for example,

```sh
python3 -B live.py - - Dense,emit,Join,356,390 > "$d/Join.obl"
"$B" run "$d/Join.obl" > "$d/Join.json"
python3 -B live.py "$B" "$d/new.json" Dense,Join,356,390 Dense,Split,11089
```

The last form uses measured chunks. A complete file's `r1` projection directly reads the bit at each slot. The required `r3` projection is all one, `r5` equals `r1` and `r8` is all zero. Join and Split use consecutive A, B, P fields, then status, then work. Load and Open use inputs, response, status, work. Whole-file runs use no external probes between input and final projection. Individual chunks identify their changed physical indices by the static commands. [audit.py](audit.py) reconstructs each raw source and checks a literal turn simulation against its saved full-state digest. The Rust tests independently parse packed instructions, check actual rank-four updates and undo the complete program. Neither the Rust test nor Python arithmetic supplies a returned value to a running one-piece native source.

## 4. Scope of evidence

* [Peer pin manifest](peers/manifest.tsv) records the original Observer and Origin paths, commits and file digests. Local peer extracts are source references. Their relative links may require the original repository at that commit.
* [Exact tests](evidence/rust.log) and [scalar audit](evidence/audit.log) exclude nondeterministic build timing. [GateReplay.lean](GateReplay.lean) parses and evaluates the twelve emitted read circuits on all recorded lanes. Its negative trial flips an expected bit. The independent kernel proofs establish specific mathematical implications and word identities. No formal verification of the entire host, compiler or historical parser is claimed.
* [ports.py](ports.py) verifies [Jack](native/Jack.obl), [PlugLoad](native/PlugLoad.obl), [Strobe](native/Strobe.obl), the original comparison matrix, contact and bypass controls and a required type rejection. [Plug.lean](Plug.lean) checks all five-turn extractions and the receiver peak.
* [Resource certificates](evidence/optimal.csv) include cut positions, prefix failures, turn counts and schedule digests. `python3 -B space.py "$d"` reruns the optimization. `python3 -B service.py "$d"` prices all four entries using the saved joint optima. `python3 -B visual/check.py --browser --snapshots "$d/images"` exercises the controls and exports six views.
* The full archive is a snapshot of the reported source commit. The later delivery commit adds its checksum, archive checker and verification receipt. Neither artifact changes the dictionary.

