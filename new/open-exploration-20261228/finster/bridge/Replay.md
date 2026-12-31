# Replaying Bundle 11

[Results](README.md) · [Control driver](verify.sh) · [Environment and results](verification.log) · [Upper ledger](endpoint/ledger/summary.csv.zst) · [Atlas checks](atlas/render.log) · [Files and hashes](atlas/images.sha256)

Use Python 3.12, SymPy, NumPy, python-flint, zstandard, g++ 14 on x86-64 with AVX2, Lean 4.36.0 and the matching Mathlib path on LEAN_PATH. Assertions must be enabled. Follow the [prior replay notes](../closure/Replay.md) and [native recipe](../../REPLAY.md). Set B to the absolute native evaluator path and export it. The evaluator used the documented stand-in for the unavailable v8 dependency. It was used for sign and counting controls only. For images install Python Playwright and Chromium on PATH.

## Inputs

From the repository root obtain an unmodified copy of the pinned source. This reads a commit object without switching branches.

~~~sh
set -eu
p=$(mktemp -d)
git archive b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00 finster-20261230 | tar -xf - -C "$p"
src="$p/finster-20261230"
cd new/open-exploration-20261228/finster/bridge
~~~

In the distribution zip the same source is under Claude-b0e26f1e/finster-20261230. Set src to that absolute directory and work from finster/bridge. The original top-level finster-20261230 inputs for earlier bundles are separate. [Manifest](endpoint/source.sha256) checks all 134 source files against the pinned copy.

## Run the tests

~~~sh
sh verify.sh "$src" >/tmp/finster11.log
cmp verification.log /tmp/finster11.log
(cd atlas && python3 -B build.py && python3 -B render.py && sha256sum -c images.sha256)
~~~

The driver reruns the symbolic checks and independent readers, the [corrected harmonic certificate](../support/triples/README.md), 34 local Lean controls, selected upstream source Lean and native files, both independent Gram and contact audits, the strict-build root test, diagonal debits and the all-radius upper comparison. It checks logs byte for byte. Timing, version strings, platform arithmetic and font rasterization can affect reproducibility across machines. The analytic dependencies of 63 are the earlier three-survivor bounds in [45](../cross/split/README.md) and [57](../closure/support/README.md). The conditional comparison uses [41](../triple/rooted/README.md). Their original proofs and replay scripts are retained.

## Directed bulk verification, separate long jobs

~~~sh
export OMP_NUM_THREADS=2
(cd endpoint && sh coverage.sh "$src" lower)
(cd endpoint && sh coverage.sh "$src" upper)
~~~

The first must exit zero and print [lower.log](endpoint/lower.log) after the pin line. The second **must currently exit 1** after the certified and open counts and the [upper.log](endpoint/upper.log) margin comparison, including the explicit partial-match message on stderr. An error or another count is not a successful partial verification. [Original checker documentation](../residual/Replay.md) gives the tree encoding, rounding assumptions and soundness argument. The two checks were run independently of the short driver. Discovery and replay have different slab counts since discovery includes rejected parents.

To reconstruct the upper discovery ledger in an empty directory (optional), from finster/bridge/endpoint use the following. The caps stop a search and never turn an unproved box into an accepted box.

~~~sh
work=$(mktemp -d)
out=$(mktemp -d)
python3 -B adapt.py "$src" "$work"
(
  cd "$work"
  python3 -B generate.py "$src/thirteen/kernel_7_50.json" >coeff
  sh build test
  ./test coeff 0 1 230 first.bin >first.log || test "$?" = 1
  awk '$4==0 {print $1}' first.log >failed
  ./test coeff 0 0 1400 second.bin <failed >second.log || test "$?" = 1
)
python3 -B ledger.py assemble "$work" "$out" || test "$?" = 1
for f in ledger/*; do cmp "$f" "$out/$(basename "$f")"; done
~~~

The prices, degree thresholds, spectral restriction and failure statements are mathematical claims in the numbered reports. The static and dynamic charts are rounded views of the supplied exact expressions and certificate ledgers. No browser output decides an inequality.
