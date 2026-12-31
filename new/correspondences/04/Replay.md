# Portable replay

Extract the archive and enter Obelisk-04. The default run is offline and uses the Python 3.10+ standard library.

```sh
python3 -I replay.py
```

This verifies SHA256SUMS, native source regeneration, archived Lean and CPU receipt structure, XML plates and a fresh exact census. The latter regenerates the adaptive tree, replays all 520 candidate and error cases and checks the trained weight certificates. The outer archive hash is supplied in the release directory.

## Full verification

Set any subset of the variables below to absolute paths and repeat the same command. Omitted dependencies skip only the corresponding external runs. The release verification used all five. No account, private checkout or external binary is needed for the default census.

| Variable | Input | Additional work |
|---|---|---|
| REPO | Obelisk Git clone with the objects in inputs.tsv | Commit, blob and SHA-256 for every listed file |
| PAPERDIR | Directory with the four files ID.pdf and ID.src for both **versioned** IDs in papers.tsv | Hash complete artifacts and both original TeX members. Unversioned filenames are also accepted when hashes match |
| LEAN | Lean 4.24.0 executable | Recheck Fidelity.lean using Std, trust zero and warnings fatal, verify kernel.txt |
| OBELISK | obelisk-lang executable | Execute Recover.obl, compare native.txt, reverse one demand and require rejection |
| CAN | Clean ParaMind2025/CAN Git checkout | Verify HEAD and all 12 files, run experiment.py with CPU PyTorch, compare cpu.txt |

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

Keep clifford_thrust uninstalled so CAN uses the unedited reference class. The core check uses isolated mode. The CPU subprocess uses the interpreter's active packages. The release used single-thread float64. The optional CPU run trains both encoders on generated inputs. No CIFAR or remote model download is required. The experiment hashes the checkout before import. The reconstruction of the second paper is in experiment.py. The rational guard is in guard.py.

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

For native execution, native-build.sh is the reviewed script inherited from 02 and upstream 1de3bbdb. Use Rust and Cargo 1.90.0, access to locked crates or a cache, and a clone containing d92abba4. Run `bash native-build.sh /absolute/new/build/directory /absolute/obelisk/clone`. Set OBELISK to the printed B path. It verifies the pinned language and **stand-in core** trees in isolation. No foundational files are changed. The native fixture checks Boolean determination of reuse and message bits, not real neural arithmetic.

With Playwright for Python and Chromium on PATH run `python3 -B browser_test.py` in a disposable isolated environment. It loads inline content only and compares all three default SVG exports byte for byte, switches controls and checks both 360 and 1080 pixel widths. Wide plates scroll inside their frame on small screens. SVG serialization can vary across browser versions. The controls work by opening atlas.html directly.

## Evidence boundaries

The six declarations of Fidelity.lean cover the transcript sum-of-squares cap given the per-cell bound, its specialization at 20, correction of the systematic ten-bit panel for all six-bit inputs and single errors, transport with two declared left inverses, a hidden-pilot collision and the branch update. No sorry. The correction proof uses Lean 4.24.0 bv_decide and therefore Lean.ofReduceBool and Lean.trustCompiler in addition to the ordinary logical axioms recorded in kernel.txt. Trust level zero does not remove that dependency. The independent code distance census is standard-library Python. Lean does not verify the full tree, enumeration, neural arithmetic or service.

The nine native covers judgments include two expected refutations. The script checks 52 table candidates and 572 transmissions of the fixed ten-bit code, then reverses one demand and requires failure. Recover.obl uses the archived formula interpreter and stand-in core. The three-turn echo simulation is separate in cubic.py.

To reproduce the peer receipt comparison from an Obelisk clone with Node installed, run the following after reviewing the pinned files.

```sh
j=729095596ed18bb4ae225567925f6ae917db65e1:new/joint-acquisition-frontier
d=$(mktemp -d)
for f in verify.mjs reuse-check.mjs checks.json reuse-checks.json
do git -C "$REPO" show "$j/$f" > "$d/$f" || exit 1
done
node "$d/verify.mjs" | cmp - "$d/checks.json"
node "$d/reuse-check.mjs" | cmp - "$d/reuse-checks.json"
```

The offline replay needs none of these dependencies. It checks both final certificates using the exact rationals represented by the archived binary64 weights. Full CPU replay is intentionally strict about exact transcripts and parameters. Floating libraries on another machine may round differently. Use the stated versions and platform for byte comparison.
