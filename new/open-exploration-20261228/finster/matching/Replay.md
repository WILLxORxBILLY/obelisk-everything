# Replay for Reports 101–106

[Main results](README.md) · [Driver](verify.sh) · [Version and test log](verification.log) · [Atlas test log](atlas/render.log) · [Snapshot digests](atlas/images.sha256) · [Reports 95–100](../assembly/Replay.md)

Use a writable extraction with the relative paths intact. The audit archive includes the research tree, Paper-10-a2818a1, Packet-7290955 and the native build inputs under Native. The checkout uses the [native build notes](../../REPLAY.md). The original v8 crate is unavailable. Both routes use the documented obelisk-core stand-in. These are language judgments on the pinned switch. They cannot attest physical execution, recipient or source identity.

Use Cargo and Rust 1.90.0, Python 3.12 with assertions enabled, SymPy 1.14, Lean 4.36 and matching Mathlib. Set LEAN_PATH to the absolute Mathlib and dependency build paths. One way is to run lake env printenv LEAN_PATH in the Mathlib checkout and make each relative component absolute there.

From the extracted audit root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
export PEER="$PWD/Paper-10-a2818a1"
cd finster/matching
sh verify.sh >/tmp/replay17.log
cmp verification.log /tmp/replay17.log
(cd atlas && sha256sum -c images.sha256)
~~~

In a research checkout use an absolute B from the native build notes and run the last three lines from finster/matching. PEER is optional and enables an additional comparison with the original file. The driver checks the switch digest in either case. It replays each second reader before its generator, compares their logs and checks 18 Lean dependency reports. Warnings, errors and admitted proofs fail the run. The Lean files check targeted identities and inequalities. The general proofs of separation, matching realization, common-law optimization and the harmonic bounds are written mathematics.

| Report | Independent controls |
|---|---|
| [101](bank/README.md) | Reconstruct switch tags, enumerate small assemblies and compare primal and dual prices at 488 budgets. Require acceptance of all 13 judgments in the peer's Switch.obl and rejection after reversing any one. |
| [102](probes/README.md) | Polynomial convolution versus interpolation, inverse versus cofactors, rational trace and inertia, 30 omissions with 870 retained ties. |
| [103](inverse/README.md) | Abstract Gram and inverse identities, sublist and matching controls. These matrices check the inequalities without claiming physical realizability. |
| [104](graph/README.md) | Both contact descriptions, subset thresholds, graph budget and a realizing 22-edge forest. |
| [105](cone/README.md) | Full matrix cost and centered decomposition, inertia, 129 sector slices and 8,385 interpolation controls. |
| [106](harmonic/README.md) | Recurrence and independent rational integration through degree 256, including signs, multiplicities and partial sums. |

For the offline atlas install Python Playwright and Chromium on PATH. Retain the previous HTML in the archive and run from finster/matching

~~~sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -Bu render.py
~~~

The driver exercises 105 views including the three archived pages, 102 mobile layouts, new sliders and prior controls. It rewrites plates 112–117. Browser and font versions can change regenerated PNG bytes. All proof calculations use the linked mathematical arguments and exact sources. Numerical labels in the atlas are rounded for display.
