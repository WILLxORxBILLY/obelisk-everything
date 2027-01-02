# Replaying the 27 increment

[Proof index](README.md) · [Transcript](verification.log) · [Exact entry points](verify.sh) · [Git objects](sources.tsv) · [Parent verification](../resolve26/Replay.md)

The 27 audit archive is standalone for the new proofs and tests given the tools below. It includes the native Rust source, historical reading dependencies, previous mathematical reports for navigation, and the new plates and data. It does not duplicate the previous 26 archive's large inherited numerical certificates. Full parent replay is described in release 26. No parent proof files are altered.

## Procedure

Use a writable extracted directory on Linux, Python 3.12 with assertions enabled, NumPy 2.3.5, python-flint 0.9.0, SymPy 1.14, GNU tools, Rust with Cargo, Lean 4.36.0 and a matching Mathlib on LEAN_PATH. Use the bundled compatible evaluator described in [the historical notes](../../REPLAY.md). No unavailable private v8 interpreter is assumed. Dependency installation and compiler builds are separate costs. From the extracted root run

~~~sh
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/coherence27
sh verify.sh >my-replay.log
cmp verification.log my-replay.log
sha256sum --quiet -c data.sha256
~~~

In a repository checkout set B to the corresponding built evaluator and start from the report directory. No solver is required. The driver runs all five Lean files under Mathlib, verifies native semantics including **86 individually reversed judgments**, compares generated ledgers, recomputes the independent algebraic checks, builds the self-contained HTML, and checks the supplied static image hashes. An absent rectangle and a shortened coefficient ledger must both be rejected. All tests stop on unexpected errors. Run with Python optimization off. Run sequentially in any one directory as a few generators replace their CSVs and the HTML before byte comparison.

## Scope and discovery cost

* [174](fisher/) checks the dual scalar inequalities, an admissible strict witness, all 32 sign responses and 101 parity mixtures using 1,024 ordered terms each. Global matrix arguments are written. The numerical illustration table is not an input to the proof.
* [175](balanced/) contains the discovery script for the cone program and the rational matrices actually tested. The initial trial and solver warnings are recorded in its §5. The delivered certificate uses integer subdivision, independent rational interpolation, a local remainder estimate, 3,704 exact leaves and all 465 transported Walsh rows for six centers. Optional rediscovery needs CVXPY and Clarabel. An exploratory solver result has no proof status.
* [176](redraw/) regenerates both CSVs, performs exact ranks and 348 nonzero modular minors plus a separate differential check and the 320-bit lower trajectory. The tail estimates and the linear-information lower bound are written arguments.
* [177 and 178](sectors/) check the four-root scalar comparison, direct block products, incidence matrix and all 34 coefficients with a second interpolation reader. [179 to 181](ports/) check sharp scalar losses, the integer tangent determinant, 40 direct matrix products, Clebsch partitions, all 360,360 placements, the exact decision tree, and native force and coverage controls.
* [182](lifts/) replays all 131,072 sections across both parities. Each nonsaturating section is closed directly. For each saturating section the finite verifier finds the first product and its return to a different copy, then applies the separately checked common saturation rule. It checks all 1,024 syndrome representatives and all 64 successful cases, and reconstructs each displayed production with native profile coordinates.
* The theorem files [Threshold](fisher/Threshold.lean), [Lift](balanced/Lift.lean), [Price](sectors/Price.lean), [Scalar](ports/Scalar.lean) and [Difference](lifts/Difference.lean) cover specified core identities and inequalities. The full proofs about measures, differential equations, joint extensions and charged classification are not formalized end to end. Native evaluation checks a formal calculus, with no claim of physical enactment.

## Atlas and source integrity

Open [Frontier.html](atlas/Frontier.html) locally with no network. To render the plates again, use Python Playwright and Chromium on PATH, in a copy of the archive. The script exercises both wide and narrow viewports offline, slider endpoints, both draggable projections, every rectangle relation and the successful lift cases. Font and browser changes may change PNG encoding or layout. The committed pictures are included in the SHA-256 manifest.

~~~sh
cd atlas
python3 -B build.py
python3 -B render.py >my-render.log
cmp render.log my-render.log
~~~

The [source register](sources.tsv) is tab-separated with no header. Its columns are repository within WILLxORxBILLY, commit ID, Git blob ID and path. For each row in a checkout with that object use git rev-parse on the commit and path and compare the blob ID. Sources from other sessions are context for the proofs and do not need to be checked out to run the tests.

To regenerate the compressed archive from the release commit, from this report directory use the command below with the original 26 archive. The script checks the parent archive digest before extracting selected dependencies and requires all increment files to match their committed contents. The outer manifest covers every entry except itself.

~~~sh
python3 -B bundle.py /path/to/26-Audit.zip /path/to/27-Audit.zip
~~~
