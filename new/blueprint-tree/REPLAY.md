# Replay and wire contract

[Report](REPORT-10.md) · [Proofs](lean/README.md) · [Native commands](native) · [Rust source](src) · [Evidence](evidence)

## 1. Rebuild

Run `sha256sum -c SHA256SUMS` in the archive root. Work from `new/blueprint-tree` thereafter. Use Rust/Cargo 1.90 with Clippy and rustfmt, Lean 4.36.0, and Python 3.12 with assertions enabled. The browser check additionally uses Python Playwright and Chromium on PATH. All study sources, evaluator sources, pins, dependency manifests and lockfiles are included. Install toolchains and third-party dependencies separately. A populated Cargo cache permits `CARGO_NET_OFFLINE=true`.

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archived.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archived.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

The archive baseline runs 77 historical programs. A previously staged copy of the same pinned evaluator may be reused by supplying that scratch directory to `--engine`. The verifier builds a release evaluator, compares its dictionary with the frozen original and invokes `run`. The original compiler and prior studies are read-only. A deliberate profile-to-port type error must exit with status 2. All other checks must exit successfully. No historical certificate substitution is involved.

To skip launching the interpreter and verify the saved receipts, use

```sh
python3 -Bu verify.py --receipts-only --browser
```

Either mode runs strict Clippy, release tests, regeneration and byte comparisons of four circuits, the exact counting tables and bound program hashes, Lean proofs and an independent direct gate evaluation, a flipped-bit negative control and visual regeneration. Omit `--browser` to skip Chromium. [GateReplay.lean](GateReplay.lean) interprets only this emitter's straight-line gate grammar on exact integer bit planes. It is separate from the archived evaluator.

## 2. One join and split

The four prebound programs show the pointed actor 1 at start 2 and the left-associated triple. After the full build

```sh
lang="$d/engine/target/release/obelisk-lang"
"$lang" run native/Join.obl > "$d/j.json"
"$lang" run native/Split.obl > "$d/s.json"
python3 - "$d/j.json" "$d/s.json" <<'PY'
import sys,json
def read(path,k,n):
    v=json.load(open(path))['payload']['result']['values']
    assert v['valid0']==[1]
    return sum(v[k+str(i)][0]<<i for i in range(n))
print(read(sys.argv[1],'out',69))
print(read(sys.argv[2],'left',69),read(sys.argv[2],'right',69))
PY
```

This gives 288230376151711746 then 144115188075855874 and 72057594037927938. These prebound samples are standalone controls. The full replay wires each successful output to the next request. Any fixed literal header in the program is replaced before execution. All bound versions of a given operation have the same gate body.

## 3. Cold restoration with no fixture file

```sh
mkdir "$d/forward" "$d/cold"
python3 -B native/transport.py "$lang" native "$d/forward" forward > "$d/fwd.jsonl"
cp native/transport.py native/Join.obl native/Split.obl native/Open.obl "$d/cold"
cat "$d/forward/roots0.bin" "$d/forward/roots1.bin" |
  (cd "$d/cold" && python3 -B transport.py "$lang" . . cold) > "$d/back.jsonl"
cat "$d/fwd.jsonl" "$d/back.jsonl" | cmp - evidence/native.jsonl
cmp "$d/forward/roots0.bin" evidence/roots0.bin
cmp "$d/forward/roots1.bin" evidence/roots1.bin
```

Each batch contains exactly eight 69-bit little-endian packets, consecutive without byte padding. The public ordering is eight unpointed then eight pointed. Every mode pin is recorded. The caller supplies each actual leaf pair (start, actor) in pointed mode and the forward operand schedule. The forward harness holds any operands still required to build its forest. Only root packets cross to the reverse process. The reverse harness calls Split on every pending packet. A refusal ends that branch. All children are native outputs. Open and rejoin are audits. The harness can hold the current output frontier and audit records. This storage belongs to the caller, never to the inverse input. Python supplies no solution of hit equations, recovered witness, digit, shape, duration or cut.

## 4. Program interface

A public `mode0` of zero selects spelling mode and one selects pointed mode. Wire suffixes are little-endian. Constants `zero` and `unit` have fixed public values. Process `valid0` first. A refusal leaves every other data output unspecified.

| Program | Other inputs | Outputs on success |
|---|---|---|
| Load | `start` 6, `actor` 6 | `out` 69 |
| Join | `left` 69, `right` 69 | `out` 69 |
| Split | `code` 69 | `left` 69, `right` 69 |
| Open | `code` 69 | `start` 6, `end` 6, `length` 4, `word` 60 |

Tie `start` to zero in spelling mode. In pointed mode load an actual nonzero value. Load with actor zero requests the empty constructor. Split refuses empty and leaf values. Join refuses either empty, overflow, invalid codes, impossible spellings and actual boundary mismatches where required. Open returns ordered six-bit actors padded on the high side. Its first two fields are zero in spelling mode, since the computed seed is internal. A packet's bits 0–5 hold the seed, 6–55 the ten five-bit digits, and 56–68 the shape. Use exact integers when reading JSON. The HTML makes large values decimal strings before conversion to BigInt.

## 5. Verification scope

The [Rust tests](tests) independently check the record population, native gate outputs, the column and table bridge on the attained image, and the reversible turn schedule. The [small native controls](native/controls.py) check four-port loss, the explicit junction reading, the archived Origin column example, rank-four macros and the rejected type conversion. [Native logs](evidence/native.jsonl) retain all inputs, results and source, body and evaluator digests. Replaying the interpreter verifies those digests. The historical evaluator may keep additional inputs in its execution report. The inverse consumes none of those records.
