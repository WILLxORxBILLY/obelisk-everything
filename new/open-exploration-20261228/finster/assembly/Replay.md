# Replay for Reports 95–100

[Main results](README.md) · [Driver](verify.sh) · [Version and test log](verification.log) · [Atlas test log](atlas/render.log) · [Snapshot digests](atlas/images.sha256) · [Previous replay](../population/Replay.md)

Use a writable extraction preserving the relative paths. The audit zip contains the source packet at Packet-7290955, the native build inputs under Native, and the research tree. The checkout instead uses the [native build notes](../../REPLAY.md). The original v8 crate is unavailable. Both routes use the documented obelisk-core stand-in for the native language evaluator. Only finite comparison judgments rely on it. No physical receipt is tested.

Use Rust and Cargo 1.90.0, Python 3.12 with assertions enabled, SymPy 1.14, Node 24 and Lean 4.36 with matching Mathlib. Set LEAN_PATH to the absolute Mathlib and dependency build paths, for example by running lake env printenv LEAN_PATH from the matching Mathlib checkout and making relative components absolute there. Exact version output is recorded in the log.

From the extracted audit root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/assembly
sh verify.sh >/tmp/replay16.log
cmp verification.log /tmp/replay16.log
(cd atlas && sha256sum -c images.sha256)
~~~

In a research checkout, use an absolute B from the native build notes and run the final three lines from finster/assembly. The driver hashes the [archived sources](audit/sources.sha256), replays both JavaScript logs and checks the readers against the committed logs. It runs the second readers before the generators, and checks 21 targeted Lean dependency reports, rejecting warnings, errors and admitted proofs. The formal checks cover scalar identities and implications. The full real and finite arguments use the proofs and code below.

| Report | Independent checks |
|---|---|
| [95](audit/README.md) | Orthogonal cliques and involutions, unit-preserving tetrahedral defects, reuse panels, scalar masks, six-frame events and physical fixture arithmetic. |
| [96](bridge/README.md) | Independent lift recovery, all ordered costs on W and D, positive turn closure and corrected echo. Both native files are accepted. Each of 28 judgments is reversed alone and rejection required. |
| [97](dual/README.md) | Exact prices, matching identities, cube vertices, rational planar distances and every conditional pair construction. |
| [98](six/README.md) | [Sparse reader](six/Reader.md) uses binary weight enumeration, 3,779 orbits and bounded minors. [Gram certificate](six/Gram.md) tests all 528 symmetric dimensions. |
| [99](global/README.md) | Independent fraction arithmetic on all fifteen pivots. The tiny perturbation is kept exact. |
| [100](panel/README.md) | Sixty-one scale budgets, determinant ratios versus direct weighted orthogonalization, and a singular-panel projection check. |

For the atlas install Python Playwright with Chromium on PATH and retain the bundled previous HTML. From finster/assembly run

~~~sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -Bu render.py
~~~

This builds a single offline file. The browser driver checks 99 views, including three archived pages, 96 mobile layouts, all new slider values and inherited controls. It writes plates 105–111. Browser and font versions can affect regenerated PNG bytes. The logs of price quantities in 111 use separate logarithms of exact numerators and denominators to avoid floating-point underflow. All displayed approximations are for visualization.
