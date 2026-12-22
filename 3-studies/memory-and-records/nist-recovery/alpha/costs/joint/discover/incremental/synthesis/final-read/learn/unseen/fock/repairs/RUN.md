# Inspect and reproduce the sealed experiment

Open [Repairs.html](Repairs.html) offline. Pick a context or an example, then use Replay, select a repair step, or drag the 3D view. The score tables include both complete datasets. The interactive witness menu contains every tomography class needing a repair and every nonsingleton transducer class. [Report](REPORT.md)

Use a disposable archive extraction for reruns. The working directory is discover/incremental/synthesis/final-read/learn/unseen/fock/repairs. The archive includes the earlier support and mask files required by audit.py, evaluate.py and witness.py. No network or live source is needed to check the recorded results.

## Verify the evidence

Use Python 3.9 or later with NumPy for the primary independent deployment audit. Check hashes before regenerating files.

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 finalcheck.py
python3 verify.py
python3 leftinverse.py
python3 compose.py
python3 audit.py
python3 analysis.py
python3 frontier.py
python3 evaluate.py
python3 witness.py
python3 makeview.py
```

The verifier checks every logged polynomial against its mixture collision and checks that each selected set closes the exact rank deficit. The inverse script emits an integer numerator rule and a nonzero denominator for every recovered history. The composition test uses deterministic nonuniform integer masses. The audit regenerates the revealed targets, validates the event order and recomputes the first draw's posterior minima and deployed predictions independently. The original fullcheck.cpp output covers every target.

## Recompute all predictions from sealed packets

```sh
set -eu
for name in decode hindsight fullcheck
do
 clang++ -std=c++17 -O3 "$name.cpp" -o "$name"
done
for s in networks counts
do
 for f in "$s"-*.packet
 do
  stem=${f%.packet}
  ./decode "$s" "${stem#*-}" emit
 done
 ./hindsight "$s"
 ./fullcheck "$s"
done
python3 finalcheck.py
```

The measurement environment was Apple M4 with macOS, Apple Clang, Swift and Lean 4.36.0. RSS is in macOS bytes. CPU uses CLOCK_PROCESS_CPUTIME_ID. bench.py choose and bench.py decode overwrite measurement CSVs and should run only in a scratch copy. The corresponding executables must be built first. cold/profile.py uses a separately compiled cold/choose.cpp with route memoization disabled. The decoder benchmark includes the first target only. The seven-round median follows one warm-up with shuffled order.

## Recheck Lean and native execution

The following commands require the host's existing read-only shared Lean cache and pinned Obelisk engine. Run one Lean process at a time. No Lake build is needed.

```sh
bash gate.sh networks-fockD networks-fockG counts-fockD counts-fockG
python3 negative.py
python3 receipt_check.py
```

The gate first checks rank.txt, then the supplied cost streams, then writes the allowed commands. The engine must have 549,248 bytes and SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. The native receipt check reissues every saved request including its expected digest. The original [preflight](preflight.log) and [earlier fixture replays](fixtures.log) use previous studies and the separate historical baseline. Those external studies are unnecessary for this archive's offline verification. The read-only v6 and v7 checkouts were not built or modified.

To reconstruct routing in a scratch copy, build the isolated extension with build.sh, compile choose.cpp and invoke ./choose DATASET MODE emit for the eleven modes in bench.py. The parent comparisons in choose.sh need the full earlier workspace. Native code uses the frozen decision sources in src plus Native.swift. The scalar comparison program is less.json. For the original workflow, verify.py and the Lean gate feed certify.py before cutoff.py. A new acquisition needs an entirely fresh directory without a previous seed or event log and a refreshed exclusion set. Drawing another seed does not reproduce the recorded experiment.

## File conventions

- counts denotes tomography and networks denotes transducers. The .public files give dimension, menu size, nominal weights, sorted masks, encoder index and four-bit codes. Histories start with unchanged and continue with directed moves in lexicographic order.
- Each .route row is indexed by the code. Entry 255 means a code never occurs. Each .packet stores one byte per shuffled trial, with three times the code plus one plus the count change. Each .plans row gives the context, symbol, three question indices and four prediction bytes. Question zero stops.
- Each .repairs row begins with context and code, then a repair count. For each selected polynomial its ID and a signed witness of full group length follow. When the initial count is nonzero, each mask has three analogous branch sections in count-change order. Quadratic ID 32i+j means −δᵢδⱼ. The .recipes.json files give readable examples for the two selected policies. rank.txt lists unique nonempty subproblems as size, directed history IDs and required quadratic IDs.
- Each .deficit row gives context, code, initial deficit and total remaining deficit for each legal mask. The .frac files encode numerator-denominator pairs. Primary score is 128 times deficit plus variance. Variance is bounded by 76. The alternative uses 2²⁸ times variance plus deficit. Each exact denominator is at most 2,028, so a nonzero variance gap is at least 1/2028². The .costs order keys take the floor after multiplying by 2²², which preserves distinct scores. A tied score selects the first legal mask. verify.py independently compares the actual ordered pairs.
- Each .loss contains absolute loss across all contexts per draw. summary.json subtracts the full-information oracle. The .grid and .retro files contain first-draw and full-panel mask costs for the hindsight comparisons. test.cjs needs local Chrome and Playwright Core. Its module path is specific to this workspace.
