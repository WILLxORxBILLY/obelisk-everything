# Reproduce the two panels

Open [Fock.html](Fock.html) offline. The 3D histories correspond to the first primary target. Use Replay to advance through acquisition, cutoff and announcement. The selectors change the displayed reader and coordinates. Drag to rotate, use + or − to zoom. Select Same mean on tomography and switch from F₁ to F₂. The last table covers the separate validation run. The [report](REPORT.md) distinguishes measured results, proof and the assumptions.

In the archive, use the directory discover/incremental/synthesis/final-read/learn/unseen/fock. Work in a fresh extraction for any command that writes outputs. Native binary and Lean cache dependencies are external. The original and subsequent panels are in the main directory and validation/ respectively. Do not reuse the original directories for a new seed.

## Check without access to a live source

Use Python 3.9 or newer and NumPy. Verify the original manifest before regenerating anything. The archive includes the relevant earlier frozen inputs for these checks.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 crosscheck.py
python3 fverify.py
python3 identifiability.py
python3 decompose.py
for dir in . validation
do
 (cd "$dir" && python3 finalcheck.py && python3 analysis.py && python3 audit.py)
done
python3 witness.py
python3 makeview.py
```

- [Cross-panel checks](crosscheck.py) confirm the frozen codes, training exclusions, strict lexicographic minima and allowed axioms. [Exact scores](fverify.py) reconstruct full power sums and directly enumerate symmetric coordinates for one group of every observed size at every order. [Ranks](identifiability.py) compare graph elimination with integer row reduction.
- [Audit](audit.py) checks the event order, receipts, hashes, fresh draws regenerated from each seed, packet multisets in their public contexts and every first-draw posterior optimum. The [full checker](fullcheck.cpp) regroups by actual count and scores every policy on every history and draw using the common planning solver. The auditor independently uses integer arrays for the first target. [Primary log](audit.log) · [All primary draws](full.log) · [Validation log](validation/audit.log) · [All validation draws](validation/full.log)
- [Witness search](witness.py) computes the exact best shared policy and each separate optimum for the displayed pairs. [Browser checks](test.cjs) use the local Playwright Core installation and Chrome. Update the module path if running on a different machine. Tests exercise both datasets, each geometry, mask replies, the two histories, the moment identity, phase switches and viewport widths. [Test log](test.log)

## Replay the compiled decoder and evaluators

The measured environment used Apple M4, macOS 26.7.2, Apple Clang 21, Swift 6.3.3, Python 3.9.6 and the shared Lean 4.36.0 cache. The C++ programs measure process CPU via CLOCK_PROCESS_CPUTIME_ID. They assume the macOS byte unit for ru_maxrss. Use the following commands from a disposable extraction to rescore the original packets. Keep the saved timing CSV files intact to rebuild the measured tables.

```sh
set -eu
for dir in . validation
do
 (
  cd "$dir"
  for name in decode hindsight fullcheck
  do
   clang++ -std=c++17 -O3 "$name.cpp" -o "$name"
  done
  for s in networks counts
  do
   for packet in "$s"-*.packet
   do
    stem=${packet%.packet}
    ./decode "$s" "${stem#*-}" emit
   done
   ./hindsight "$s"
   ./fullcheck "$s"
  done
  python3 finalcheck.py
 )
done
```

## Lean and native receipts

[Probe.lean](Probe.lean) imports Obelisk. [gate.sh](gate.sh) specifies the shared cache, a single job, and warnings as errors. No Lake build is required. [Quadratic.lean](Quadratic.lean) proves the supplementary collision. The scripts below assume the host checkout paths in the scripts. Run only in a copy. For the native portion the read-only Obelisk engine must have SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. The Swift nonentry sources are included with [checksums](sources.sha). The engine launcher itself is external.

```sh
set -eu
bash gate.sh counts-fock3 counts-fock2 counts-fock1 networks-fock3 networks-fock2 networks-fock1
bash quadratic.sh
(cd validation && bash gate.sh counts-fockT counts-fock2 networks-fockT networks-fock2)
python3 replay.py
```

The [preflight](preflight.log) includes previous rejection tests and [pinned fixture replays](fixtures.log). The original host paths and earlier studies are needed to rerun historical searches and preflight. The v6 and v7 checkouts stayed read-only. Proof generation, setup helpers and older fixtures document the original study, and are unnecessary for the offline checks.

## Fresh acquisition

Use a new study directory and copy only the source code, public inputs, code tables, prior training files and exclusion lists. Exclude all previously used targets if pursuing another unseen run. [build.sh](build.sh) copies the read-only Swift sources into a local library. Use pin.py, choose.sh, gate-time.py, certify.py, bench.py choose, cutoff.py and decode.sh in that order. The original shell invocations saved gate-time.py output to gate-time.json and certify.py output to certify.log. Finish with hindsight and fullcheck on both datasets. The [second run script](validation.sh) creates a new validation directory only when absent. It derives the new bans from the primary experiment. The archived second panel already exists.

The cutoff refuses an existing seed or event log. Each new sender shuffles independently, so packet byte order varies. Replaying a saved seed regenerates labels. It cannot independently certify original wall-clock ordering. The coordinator retains no source handle after process exit.

## File conventions

- counts represents tomography and networks represents transducers. Each .source contains public nominal counts and legal masks. The first entry in each line of -ob.codes is a public encoder index. The following entries give unchanged then lexicographically ordered directed moves.
- The .route row has 16 mask indices with 255 for unused states. A .packet byte encodes code and ternary change. The .plans rows store context, symbol, three question indices and four predicted bytes. Question zero stops, positive indices follow the sorted question menu.
- The .frac rows hold numerator and denominator pairs. The .costs rows store degree, context, code, proposed mask and all order keys. The .allowed rows store the selected key and uniqueness flag. The validation tier first checks variance. Its second stage uses a high sentinel for ineligible masks and skips computing quadratic dispersion when only one is eligible.
- The .grid rows list first-draw oracle and mask losses by code. The .retro rows aggregate mask loss across the panel. The .bounds rows hold each draw's full-information, early adaptive and early common-mask costs. The .loss files store absolute loss. summary.json subtracts the full-information oracle.
