# Reproduce the live repair trial

Open Repair.html directly in a browser. Use Replay repair to step through the new coordinates. The witness selector shows the pair requiring each additional row. All 777 contexts are included and no network connection is required.

The ZIP contains the frozen previous study and the new incremental subfolder. In nist-recovery/alpha/costs/joint/discover/incremental run these standard-library checks with Python 3.9 or later in a fresh extracted copy.

```sh
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 -B integrity.py
(cd .. && shasum -a 256 -c manifest.sha && python3 -B audit.py)
mkdir local-proof
python3 -B verify.py local-proof
cmp counts-proof.json local-proof/counts-proof.json
cmp networks-proof.json local-proof/networks-proof.json
```

The parent audit reads all histogram and CSV files directly. The incremental verifier uses the audited parent hidden and certificate files. It performs exact rank checks, recovers every leaf and compares every selected policy. The earlier target schedules and prior optimality check are included for verification only.

## Native replay

Use the existing Apple silicon environment with obelisk-local and obelisk-core at the same level as nist-recovery. The read-only Lean cache is at the path in check.sh. Commands regenerate local evidence and overwrite generated study files, so use a fresh study copy. The simulation never requires a Lake build. The pinned executable and read-only libraries are external. See the environment log, kernel stack report, schemas and earlier source hashes. A native replay uses Python 3.12, NumPy and Apple clang. The browser test also requires Playwright Core under nist-recovery/testing/node_modules and installed Chrome. Timing samples will vary between machines and launches.

```sh
export PYTHONDONTWRITEBYTECODE=1
suite=../../../../../../obelisk-local
runtime="$suite/.runtime/bin/python"
"$suite/obelisk" list
"$suite/obelisk" schema core_krylov
shasum -a 256 -c protocol.sha
python3 -B pins.py
python3 -B prepare.py
bash build.sh
"$runtime" -B live.py
python3 -B verify.py
"$runtime" -B replay.py
"$runtime" -B bench.py
"$runtime" -B rss.py
python3 -B integrity.py
clang++ -std=c++17 -O2 -Wno-unqualified-std-cast-call -fsanitize=undefined -fsanitize-trap=all -dynamiclib kernel.cpp -o trap.dylib
DRIVER=./trap.dylib "$runtime" -B sanitize.py
bash check.sh
"$runtime" -B scene.py
node ui.cjs
```

For a new bounded Mathbox recheck with the preinstalled skill, run bash evidence.sh audit02. The output directory must be fresh. audit01 is the captured execution. The study tree has no Git revision, so its manifest reports the commit unavailable. The input and output file hashes identify the trial. The read-only v7 revision appears in environment.log.

## Files

- counts.json and networks.json are environments containing observations, legal cuts, weights, current-target oracles and only the A seed indices. The driver receives one schedule at a time. The C++ oracle computes scalar loss by bit differences. The selection callbacks only see the rectangular residuals.
- The two live JSON files contain checkpoints with r, old, calls, cal, p, cols and dual. A column stores the acquisition stage, shuffled row ID, original sensor values in shuffled order and aggregate values in mask order. Each dual list starts with a denominator, followed by signed entries. The first r vectors form a right inverse. The rest span the kernel. The p list stores loss, first question, two conditional questions, and four prediction bytes.
- The proof JSON files contain hash pairs and nonnegative collision blocks. The order list maps a shuffled position to the original zero-based index. The UI uses one-based network column names. At each positive transition the append field gives a shuffled candidate and a multiplicity. The two post-append losses differ.
- receipts/index.json links each batch to dataset, target index and context index. Each compressed item contains the request with expected digest, answer and checked repeat. adder.bin is the 512-byte truth table returned by the native apply operation, not an executable.
- The compiled shared libraries and external dependencies are excluded. CPU samples, RSS measurements, raw replay artifacts, code, exact inputs and the standalone interactive model are included.
