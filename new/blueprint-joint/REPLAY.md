# Replaying Blueprint 09

[Report](REPORT-09.md) · [Contract and proof](PROOF.md) · [Program](native/Joint.obl) · [Source checker](GateReplay.lean)

## 1. Full build

In the standalone archive, run `sha256sum -c SHA256SUMS` at the extracted root. Then work in `new/blueprint-joint`. The recorded run used Lean 4.36.0, Rust/Cargo 1.90 with Clippy and rustfmt, and Python 3.12. The optional browser check uses Python Playwright and Chromium. Use an existing Cargo package cache for offline compilation. Compiler sources, archived inputs, lockfiles and replay scripts are included. External toolchains, third-party caches, binaries and Chromium are excluded.

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/original.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/original.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

This stages the historical evaluator and its 77-program baseline in scratch. If the same engine was already staged, pass that directory directly to `--engine`. The verifier builds the release binary, compares its dictionary with the frozen original, runs the prebound case and replays every push and pop. It compares the actual pin values, body hash, bound source hash, evaluator receipt hash, binary cut and decimal transcription with the recorded files. An error terminates the replay. The previous logs are retained.

For a rebuild that skips launching the historical evaluator, run

```sh
python3 -Bu verify.py --receipts-only --browser
```

Both modes run the Rust tests and Clippy, regenerate the program and counts, check Lean proofs and axioms, execute the Lean gate reader, reject a deliberately mutated receipt and rebuild the offline atlas. Omit `--browser` to skip Chromium. The Lean proof guide is in [lean](lean/README.md). Output timings and scratch paths in the logs depend on the host. Neither mode edits any original compiler.

## 2. One call and its inverse

After the build, try the highest occupied code in the installed program.

```sh
lang="$d/engine/target/release/obelisk-lang"
"$lang" run native/Joint.obl > "$d/result.json"
python3 - "$d/result.json" <<'PY'
import json,sys
v=json.load(open(sys.argv[1]))['payload']['result']['values']
def get(name,n):
    return sum(v[name+str(b)][0]<<b for b in range(n))
print(get('valid',1),get('outcode',56),get('outactor',6))
PY
```

Expected output is `1 70964974101017776 32`. The generator binds this example only after it has constructed the entire circuit. Rebind the literal inputs to replay the inverse, or replace the request below with your own.

```sh
PYTHONPATH=native python3 -B - "$lang" "$d" <<'PY'
from pathlib import Path
from transport import invoke
import sys
program=Path("native/Joint.obl").read_bytes()
def operation(z,a,u):
    request=dict(code=z, actor=a, undo=u)
    return invoke(sys.argv[1],Path(sys.argv[2])/'one.obl',program,[request])['outputs'][0]
p=operation(70964974101017776,32,0)
print(p['code'])
q=operation(p['code'],0,1)
print(q['code'],q['actor'])
assert (p['code'],q['code'],q['actor'])==(70964974101017808,70964974101017776,32)
assert operation(p['code'],32,0) is None
PY
```

## 3. Cold seven-byte handoff

```sh
mkdir "$d/forward" "$d/reverse"
python3 -B native/transport.py "$lang" "$d/forward" native push > "$d/forward/log"
cmp "$d/forward/cut.bin" evidence/cut.bin
cmp "$d/forward/log" evidence/push.jsonl
cp native/Joint.obl native/transport.py "$d/reverse"
(cd "$d/reverse" && python3 -B transport.py "$lang" . . pop < "$d/forward/cut.bin" > log)
cmp "$d/reverse/log" evidence/pop.jsonl
```

The script binds one literal column per input bit across independent trials, invokes `obelisk-lang run` and reads the output columns. It holds the new code only. The cold process starts from nine consecutive seven-byte little-endian numbers on stdin. It has no stimulus file. The schedule of ten commands drives the experiment. The log label `t` never becomes an input. Four additional control lanes per invocation are independent of the successful lanes. The [decimal cut](evidence/cut.json) is for inspection only. When reading those numbers in JavaScript use exact integers, since several values exceed safe binary64 precision.

## 4. Pin map

All fields have little-endian bit suffixes. The literal `zero` and `unit` wires are constants.

| Input | Width | Meaning |
|---|---:|---|
| `code` | 56 | Root at zero, valid through 70964974101017808 |
| `actor` | 6 | Proposed nonzero actor on push, tied low on pop |
| `undo` | 1 | Zero for push, one for pop |

Read `valid0` first. On refusal ignore the other outputs. On success retain only `outcode` (56). `outactor` (6) echoes a successful input or returns the removed actor. All remaining taps describe the **incoming** record. `depth` (4), `rank` (3), `shift` (6), `mu` (6) and `basis` (six 6-bit columns) give the length and current chart. For slots 0 through 9, `side` (one bit), `digit` and `letter` (six each) and `rest` (56) give the outside flag, local index, actor and incoming residual. Unused slots read zero. None of these taps crosses the cut.

## 5. Independent checks

```sh
cargo fmt --check
cargo clippy --locked --no-deps --all-targets -- -D warnings
cargo test --locked --release -- --nocapture --test-threads=1
(cd lean && lean -DwarningAsError=true Joint.lean) > "$d/axioms"
diff -u lean/Joint.axioms.txt "$d/axioms"
python3 -B -c "from verify import *; lean_run(Path('$d'))"
```

The last command serializes every declared input and output from the native receipts into a temporary decimal matrix. Lean reads the actual gate expressions, enforces acyclic dependencies and evaluates the 260 cases in parallel. Its bitwise lane lemma is formally proved. The executable check compares the defined output bits against the matrix, then must detect the one-bit negative control. No native result is generated by this checker or by the browser.
