# Portable replay

Extract the archive and enter Obelisk-05. The default run is offline and uses the Python 3.10+ standard library.

```sh
python3 -I replay.py
```

This verifies SHA256SUMS, native source regeneration, archived Lean and CPU receipt structure, XML plates and a fresh exact census. The latter runs the component codes, selector decoder, simulated wiring controls, fixed-table test, exact parameter guard and rational recurrence. The outer archive hash is supplied in the release directory.

## Full verification

Set any subset of the variables below to absolute paths and repeat the same command. Omitted dependencies skip only the corresponding external runs. The release verification used all six. No account, private checkout or external binary is needed for the default census.

| Variable | Input | Additional work |
|---|---|---|
| REPO | Obelisk Git clone with the objects in inputs.tsv | Commit, blob and SHA-256 for every listed file |
| PAPERDIR | Directory with the four files ID.pdf and ID.src for both **versioned** IDs in papers.tsv | Hash complete artifacts and both original TeX members. Unversioned filenames are also accepted when hashes match |
| LEAN | Lean 4.24.0 executable | Recheck Transport.lean using Std, trust zero and warnings fatal, verify kernel.txt |
| OBELISK | obelisk-lang executable | Run the adaptive native program generator and interpreter and check the wrong-route rejection |
| CAN | Clean ParaMind2025/CAN Git checkout | Verify HEAD and all 12 files, run train.py with CPU PyTorch, compare cpu.txt |
| NODE | Node 24.22.3 executable | Run the pinned quadratic-check.mjs and compare the complete output |

For the upstream run use a Python environment with NumPy 2.3.5 and PyTorch 2.8.0+cpu. These commands set up a fresh environment on Linux x86-64 with Python 3.12. Run them from the extraction directory, using fresh destinations.

```sh
python3.12 -m venv env
. env/bin/activate
python -m pip install numpy==2.3.5
python -m pip install torch==2.8.0+cpu --index-url https://download.pytorch.org/whl/cpu
git clone https://github.com/ParaMind2025/CAN.git upstream
git -C upstream checkout --detach 47bda79f15f93918c8c78da85c84345e72107560
export CAN="$PWD/upstream"
python -I replay.py
```

Keep clifford_thrust uninstalled so CAN uses the unedited reference class. The core check uses isolated mode. The CPU subprocess uses the interpreter's active packages. The release used single-thread float64. The optional CPU run trains the shared interaction on generated inputs. No CIFAR or remote model download is required. The experiment hashes the checkout before import. The rational guard is in guard.py.

For the paper hashes, retrieve the versioned artifacts from arXiv. The second paper was originally retrieved at its unversioned address and the PDF identifies v1. For example in a new directory:

```sh
mkdir paper-input
for id in 2601.06793v2 2610.37226v1; do
  curl -fL "https://arxiv.org/pdf/$id" -o "paper-input/$id.pdf"
  curl -fL "https://arxiv.org/src/$id" -o "paper-input/$id.src"
done
export PAPERDIR="$PWD/paper-input"
python3 -I replay.py
```

For native execution, native-build.sh is the reviewed script inherited from 02 and upstream 1de3bbdb. Use Rust and Cargo 1.90.0, access to locked crates or a cache, and a clone containing d92abba4. Run `bash native-build.sh /absolute/new/build/directory /absolute/obelisk/clone`. Set OBELISK to the printed B path. It verifies the pinned language and **stand-in core** trees in isolation. No foundational files are changed. The native fixture executes turn circuits. The host supplies coding and separate real arithmetic.

With Playwright for Python and Chromium on PATH run `python3 -B browser_test.py` in a disposable isolated environment. It loads inline content only and compares all three default SVG exports byte for byte, switches controls and checks both 360 and 1080 pixel widths. Wide plates scroll inside their frame on small screens. SVG serialization can vary across browser versions. The controls work by opening atlas.html directly.

## Direct checks

These commands run from the extracted Obelisk-05 directory. Set the executable and checkout paths described above. The top-level replay calls each enabled check automatically.

```sh
node quadratic-check.mjs | cmp - quadratic-checks.json
python3 -IB checks.py
"$LEAN" --trust=0 -DwarningAsError=true Transport.lean
python3 -IB native.py "$OBELISK"
python3 -B train.py "$CAN"
python3 -B browser_test.py
```

The offline run verifies stored artifacts and executes the Python tests. It does not silently install or invoke missing dependencies. The full external replay uses all six inputs. The original Node source, proof and expected JSON are included unchanged. Native runs use temporary generated programs with identical public requests within each deterministic replay. The script hashes the exact source and returned bit lists of every chunk and verifies the interpreter's own source digest. The archived native frame is consumed by the CAN test. The CPU comparison requires matching numeric libraries and can be sensitive to rounding on other platforms.

Transport.lean covers trilinear binary expansion, the failed-line count, product decoding threshold step, separated four-level letters at integer scale and local reversible return. It has no sorry or native decision shortcut. The finite-field, probability, binding and chart theorems have written proofs, without a claim of full Lean formalization.

The experimental settings in checks.py use seeded 1% flips after the paired or cubic scalar correction and no stochastic majority amplification. The burst control injects the maximum count certified by the integer bound in each batch at a seeded contiguous location. Repeating fresh calls, global padding and the large restriction decoder are theorem constructions. The complete large-constant stochastic schedule was not benchmarked. The test code applies faults after native scalar capture. No noise model authenticates an interpreter or attests a physical connection.

The rank-80 stress run uses a fast algebraic one-bit source and a separate zero-selector negative control. It exercises two simultaneous selectors in one coded batch. No native timing is attributed to that run. For the global bound pass codes.global_floor(T) as minimum to wiring and recover. For the stochastic construction wrap a fresh raw endpoint callable with codes.Amplify before combining paired bits. This helper uses the Hoeffding count. Its floating computation of the repetition count is intended for ordinary fixed probabilities away from one half.
