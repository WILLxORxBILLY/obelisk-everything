# Replay Report 08

Start with [the report](REPORT-08.md). The [interactive gate explorer](visual/index.html) is one file and works offline. Changing an actor or ordinal runs the embedded Boolean gates locally. It does not call the historical interpreter. The full native replay below does.

## 1. Rebuild from a fresh extraction

Run `sha256sum -c SHA256SUMS` in the ZIP root. Use Lean 4.36.0, Rust/Cargo 1.90 with Clippy and rustfmt, and Python 3.12 with assertions enabled. The optional browser test uses Python Playwright and Chromium on PATH. All research sources, original evaluator source, dependency manifests and lockfiles are included. Toolchains, browser, compiled executables and third-party Cargo caches are external. With a populated cache set `CARGO_NET_OFFLINE=true` to run disconnected. No Git checkout is needed inside the archive.

From `new/blueprint-scan` run

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/original.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/original.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

This builds the historical evaluator in scratch, checks the original 77-program baseline, and builds a release evaluator with the same pinned sources. A previous scratch engine containing `w/fundamental/rust` may be reused by passing its parent replay directory to `--engine`. This study uses the unchanged interpreter's `run` and `dict` routes. It does not rely on historical Lean certificate generation or an adjusted import.

[verify.py](verify.py) runs formatting, strict Clippy, release tests, regeneration and byte comparisons of all four programs, strict Lean with axiom receipts, packed and expanded record checks, visual regeneration, optional Chromium interaction and the complete 60-invocation packed native replay. The native phase can take several minutes. Omit `--browser` to skip the browser only. For a shorter rebuild that does not launch the archived interpreter use

```sh
python3 -Bu verify.py --receipts-only --browser
```

This second mode consumes the recorded native results. It reruns the compiler and independent checks. It is explicitly labeled as a receipt check.

## 2. Run a pair directly

After the full rebuild in the same shell

```sh
lang="$d/engine/target/release/obelisk-lang"
"$lang" run native/Pop.obl > "$d/pop.json"
"$lang" run native/Push.obl > "$d/push.json"
python3 - "$d/pop.json" "$d/push.json" <<'PY'
import json,sys
for file in sys.argv[1:]:
    v=json.load(open(file))['payload']['result']['values']
    def read(k,n):
        return sum(v[k+str(b)][0]<<b for b in range(n))
    print(read('valid',1),read('outj',44),read('outshift',6),
          read('outactor',6) if 'outactor0' in v else 'push')
PY
```

The prebound pop prints `1 2019717503 58 63`. Its paired push prints `1 16862860541951 5 push`. This checks a fixture. The sequential replay instead takes each predecessor from the preceding operation. The generator creates the complete circuits **before** binding this one example. Body hashes in the receipts check that no wiring depends on the example.

## 3. Run the two processes and see the cut

```sh
mkdir "$d/test"
python3 -B native/transport.py "$lang" "$d/test" native push --packed > "$d/test/push.jsonl"
cat "$d/test/cut.json"
python3 -B native/transport.py "$lang" "$d/test" native pop --packed \
    < "$d/test/cut.json" > "$d/test/pop.jsonl"
python3 -B native/receipts.py native "$d/test" > "$d/test/live.json"
cmp evidence/live.json "$d/test/live.json"
cmp evidence/push.port "$d/test/pus.port"
cmp evidence/pop.port "$d/test/pop.port"
```

Omit `--packed` on both invocations to reproduce the expanded transport. Use a new scratch folder. The stored `.jsonl` files use the expanded binding order. JSON field order in packed input objects differs, so compare the structured records. Native source and output digests for the two transports must agree byte for byte. Each packed invocation runs Load, the requested operation and Store. The host serializes bits, transports output fields and directs the public schedule. It does no selection, rank or geometric calculation. The reverse process has no dependency on `stimuli.json`. It reads the final code array on stdin. [receipts.py](native/receipts.py) audits the completed sessions separately.

## 4. Wire contract

Fields are little-endian by numeric suffix. `row0` through `row41` form six consecutive equations. Within each group, six actor coefficients precede the right-side bit. `shift` has six bits, `j` has 44, `time` has four and is the deeper endpoint in 1–10 in both directions. Only Push has six `actor` pins. The zero and unit columns are public constants. Cases in the source are independent parallel trials.

For a successful core operation transport only `outrow`, `outshift` and `outj`. Pop additionally outputs `outactor`. On `valid0=0` ignore all data outputs. Store takes the equation and shift fields and emits `outkey`. Load takes only `key` and emits `outrow` and `outshift`. These two operations check shape. Occupancy at a duration and validity of the ordinal belong to the core operation.

The diagnostic pins `total` and `width` are deeper and shallower counts. `rank,m,l,d` describe the deeper local coordinates. `route0` through `route11` are in chronological decision order. For each decision `k` the 44 wires starting at `left[44*k]` give its zero-side count. None of these diagnostics enters the next operation. The [live data](evidence/live.json) includes both directions for each history. The [Lean proof guide](lean/README.md) specifies exactly which obligations are formalized.
