# Portable replay

Extract the archive and enter Obelisk-03. The default run is offline and uses the Python 3.10+ standard library.

```sh
python3 -I replay.py
```

This verifies SHA256SUMS, native source regeneration, archived Lean and CPU receipt structure, XML plates and a fresh exact census. The latter re-solves the measurement menu, verifies the full [certificate](certificate.json) and its negative control and compares [tests.txt](tests.txt). The outer archive hash is supplied in the release directory.

## Full verification

Set any subset of the variables below to absolute paths and repeat the same command. Omitted dependencies skip only the corresponding external runs. The release verification used all five. No account, private checkout or external binary is needed for the default census.

| Variable | Input | Additional work |
|---|---|---|
| REPO | Obelisk Git clone with the objects in inputs.tsv | Commit, blob and SHA-256 for every listed file |
| PAPERDIR | Directory with the four files ID.pdf and ID.src for both **versioned** IDs in papers.tsv | Hash complete artifacts and both original TeX members. Unversioned filenames are also accepted when hashes match |
| LEAN | Lean 4.24.0 executable | Recheck Aperture.lean using Std, trust zero and warnings fatal, verify kernel.txt |
| OBELISK | obelisk-lang executable | Execute Signed.obl, compare native.txt, reverse one demand and require rejection |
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

Keep clifford_thrust uninstalled so CAN uses the unedited reference class. The core check uses isolated mode. The CPU subprocess uses the interpreter's active packages. The release used single-thread float64. No training, remote model or CIFAR download is required. The experiment hashes the checkout before import. The reconstruction of the second paper is in experiment.py. The adaptive module is in adaptive.py.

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

For native execution, native-build.sh is the reviewed script inherited from 02 and upstream 1de3bbdb. Use Rust and Cargo 1.90.0, access to locked crates or a cache, and a clone containing d92abba4. Run `bash native-build.sh /absolute/new/build/directory /absolute/obelisk/clone`. Set OBELISK to the printed B path. It verifies the pinned language and **stand-in core** trees in isolation. No foundational files are changed. The native fixture checks integer sign rails and Boolean determination, not real neural arithmetic.

With Playwright for Python and Chromium on PATH run `python3 -B browser_test.py` in a disposable isolated environment. It loads inline content only and compares all four default SVG exports byte for byte, switches controls and checks both 360 and 1080 pixel widths. Wide plates scroll inside their frame on small screens. SVG serialization can vary across browser versions. The controls work by opening atlas.html directly.

## Evidence boundaries

The eleven Lean results cover polynomial pivot, context, norm, exchange and quadratic identities, antisymmetry and bit rails, the no-decoder principle, inverse rotation, a delayed witness and trace separation. The general dimension, graph and smooth-rank proofs are in the research notes. No sorry or added axioms. The exact graph census compares all nonempty supports and coordinate masks in dimensions two through five. For the generic diagonal-root calculation it checks every connected graph through four vertices by exact prime-ratio propagation, two extra examples at five, and independently counts cycle classes through five. This is a control on the proofs. The CPU script additionally checks all gradients specified in Experiment.md.
