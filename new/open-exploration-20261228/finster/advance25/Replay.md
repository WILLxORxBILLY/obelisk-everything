# Replaying Reports 155–163

[Overview](README.md) · [Runner](verify.sh) · [Output](verification.log) · [Manifest](data.sha256) · [Pinned parent procedure](../frontier24/Replay.md)

Use the full 25-Audit.zip or a corresponding writable checkout. The archive includes the 24 release, earlier proof directories, native evaluator source and the peer files at [f25b2af8](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230). Use x86-64 Linux with AVX-512, GCC/G++ 14.2 and OpenMP, gradual underflow, working fenv and assertions. The inherited build forbids fast math and implicit FMA contraction. Python 3.12.14 with python-flint 0.9.0, zstandard, NumPy 2.3.5, SymPy 1.14, Lean 4.36.0 with matching Mathlib on LEAN_PATH, Rust/Cargo 1.90, standard GNU tools and patch are used. The network-independent certificate readers do not run a numerical optimizer. Install toolchains and dependencies separately. The [native build notes](../../REPLAY.md) state the scope of this evaluator including the substitute for unavailable v8.

From the extracted archive root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
o="$PWD/Claude-f25b2af8/finster-20261230"
cd finster/advance25
export OMP_NUM_THREADS=4
sha256sum -c data.sha256
sh verify.sh "$o" > my-verification.log
cmp verification.log my-verification.log
~~~

The default also replays 24 and compares [its output](../frontier24/verification.log), including the original Beal positive-mixture, stability, prime and native checks. It uses earlier analytic theorems as cited, with independent replay scripts in their directories. If that parent replay is already done, append the argument increment to verify.sh. The release transcript joins the separately executed new components in runner order. Intentional negative tests may issue abort diagnostics on stderr. They must fail for the expected reason. Only stdout goes into the transcript.

## Certificate layers

* [155](global/README.md) joins exactly the missing parent roots to the two new partitions. Both readers recompute interval predicates, ignoring discovery heuristics. They share the scalar bound library with discovery. This is a directed computer-assisted proof with written analytic dependencies. To regenerate the search passes as well, run the optional command below. Discovery includes two deliberately incomplete passes. Proof replay rejects any missing terminal data.
* [156](slope/README.md) gives the exact rational and independent Pauli readers. [157](harmonic/README.md) and [158](selector/README.md) supply their own finite and analytic scopes. [159](birth/README.md) includes an integer positive-part proof with separate generator and verifier. [160](birth/Support.md) is a written variational argument. The full proofs are not machine formalizations. Lean checks the scalar statements listed in each source and the logs identify their dependencies.
* [161](quantized/README.md) and [162](Reuse.md) provide explicit product probabilities, a second ordered-pair reader, exact frame derivatives, native profile construction and negative controls. The matrix data in [fixtures.json](birth/fixtures.json) give vectors in units of $\sqrt2$ and physical traces, so $x=t(I+\sqrt2\Gamma(v))/4$. The [decoder](quantized/decoder.json) groups records in descending order of how many of the h symbols are among the two common ones. In each group assign consecutive lexicographic runs of the given lengths to the 26 ordered labels. All probabilities, traces and checked actions are exact rationals.
* [163](symmetry/README.md) includes a direct enumeration of the 1,920 symmetries and exact checks of the two price polynomials. The proof of an interval uses compactness and has no effective width.
* The [atlas](atlas/Selection.html) is self-contained. Plotting coordinates are rounded. The eleven panels were checked on desktop and narrow layouts, including both rotation controls, slider endpoints and 101 heatmap selections. [Render log](atlas/render.log). To regenerate static plates, add Python Playwright and system Chromium. The separate seed illustration uses Matplotlib 3.10.8. Browser versions and fonts may change pixels. All plates were visually inspected.

~~~sh
sh global/verify.sh "$o" search
(cd atlas && python3 -B build.py && python3 -B render.py > my-render.log && cmp render.log my-render.log)
(cd selector && python3 -B plate.py)
~~~

To reproduce the combined ZIP from a Git checkout of this release use [bundle.py](bundle.py) with 24-Audit.zip and a fresh destination file as the two arguments. It pins the parent SHA-256 and reads every addition from the checked-out Git commit. The archive index gives the exact source revision.
