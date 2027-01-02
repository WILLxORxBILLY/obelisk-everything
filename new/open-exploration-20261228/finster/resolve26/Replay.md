# Replaying Reports 164–173

[Release](README.md) · [Driver](verify.sh) · [Transcript](verification.log) · [SHA-256 manifest](data.sha256) · [Parent procedure](../advance25/Replay.md) · [Commit and blob register](sources.tsv)

Use a writable extracted 26-Audit.zip or the matching repository checkout with the source dependencies of the parent. The smaller reports archive is an increment. The complete archive includes the native evaluator source, previous certificates, December 21 reproduction work and pinned peer files for the inherited comparison. The [source register](sources.tsv) records other fetched dependencies by commit, Git blob and repository path. They can be checked in a repository with the corresponding objects by comparing each blob with the result of git rev-parse on the commit and path. Peer branches are not build inputs for the new checks.

The reference stack uses Linux x86-64, Python 3.12 with assertions enabled, NumPy 2.3.5, SymPy 1.14, python-flint 0.9.0, Lean 4.36.0, matching Mathlib on LEAN_PATH, standard GNU tools and Rust/Cargo. Use the native evaluator described in [the historical build notes](../../REPLAY.md). The original unavailable v8 installation is not claimed to have been run. Dependency installation and building the interpreter are separate from certificate replay. From the full archive root use

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
o="$PWD/Claude-f25b2af8/finster-20261230"
cd finster/resolve26
sha256sum -c data.sha256
sh verify.sh > my-verification.log
cmp verification.log my-verification.log
~~~

For the inherited comparison and original controls too, use the following command with the [parent toolchain and hardware](../advance25/Replay.md), including AVX-512, working directed fenv, no fast math, GCC 14, OpenMP, zstandard and patch. The new increment has no AVX-512 requirement. The parent replay was also run separately and matched the retained parent transcript byte for byte. An aborted process on stderr during the parent's intentional corruption test is expected.

~~~sh
OMP_NUM_THREADS=4 sh verify.sh full "$o" > full-verification.log
cmp verification.log full-verification.log
~~~

## Evidence

| Reports | Checked by replay | Remaining written arguments |
|---|---|---|
| [164](charged/README.md) | Original 32 dictionary tokens and F18 controls, native production, 15 assertions individually reversed, finite bank orbit and rational velocity ranks | Polar geometry, all velocities, interpretation of supplies |
| [165](round/README.md) | Finite-field ranks, polynomial witnesses, exact counts and opposite responses | Regularity and dependence arguments, rate-distortion converse |
| [166](entropy/README.md) | Algebraic enclosures, face, maximum and support controls, Lean scalars | Global inequalities on the probability simplex |
| [167](rigid/README.md) | Two algebraic readers, ranks, endpoint signs and explicit iid rivals, Lean identities | Entire-support localization, coercivity, positive interval |
| [168](cross/README.md) | Moment polynomials, second reader, 1,001 plotting rows and Lean scalar estimates | Compact measures, trace-class compression and spectral cuts |
| [169](boost/README.md) | 32 slabs, independent integer meshes, Lean diagonal and moment identities | Arbitrary-law passage, geometric reduction |
| [170–171](rays/README.md) | Exact ledger generation and independent reconstruction, missing-cell rejection, principal minors, Lean controls | Hinge and character reduction, equality and measure transfer |
| [172](selector/README.md) | Capacity, modular and price checks, independent ordered-pair computation for lengths 15 through 18, Lean identities | Triangle estimate, mean-trace expansion and all lengths |
| [173](sharp/README.md) | Scalar Lean checks, rational pencils, conjugate and positive determinant tests, 900 signed Pauli pair relations | Full spectral, log integral and common-law arguments |

The proof is not a complete Lean formalization. All assertions in the native fixtures are finite judgments. They certify neither a measuring device nor execution in the outside world. No solver is invoked in replay. The optional discovery script for 170 can return numerical warnings. Only reduced rational matrices and accepted rectangles enter its proof.

## Atlas and custody

Open [Frontier.html](atlas/Frontier.html) locally without a server. The 12 panels use embedded data, including all 11 relation ledgers and the relative-error pencil. All 12 plates were inspected. The [render check](atlas/render.py) uses Playwright with system Chromium offline at desktop and narrow widths. It exercises rotation, resets, slider endpoints and each interaction relation. Pixel hashes are for the supplied images. To render on another platform use a disposable copy, since fonts or browser versions may change pixel hashes.

~~~sh
cd atlas
python3 -B build.py
python3 -B render.py
~~~

At the delivery commit [bundle.py](bundle.py) uses the previous archive of SHA-256 667e0c83c8ebab4066224767098984aa20fba13dd8549247f394674cb3f8d1e9. It checks every increment file against the Git objects and validates all ZIP members. Run from the release directory in a Git checkout with the two paths supplied.

~~~sh
python3 -B bundle.py /path/to/25-Audit.zip /path/to/26-Audit.zip
~~~

The small custody delta is an archive of this directory at the release commit. Its manifest omits only itself. The remote receipt and release-level checksums are kept outside the commit to avoid self-reference.
