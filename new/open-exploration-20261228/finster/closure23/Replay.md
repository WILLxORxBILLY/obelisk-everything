# Reproduce Reports 142–148

[Proof ledger](README.md) · [Numerical data hashes](data.sha256) · [Reader output](verification.log) · [Adversarial checks](adversary.log) · [Desktop and narrow layouts](atlas/render.log) · [Image hashes](atlas/images.sha256)

Use a writable directory on Linux x86-64, Python 3.12.14, NumPy 2.3.5, SymPy 1.14, python-flint 0.9.0, zstandard, GCC and G++ 14.2, Lean 4.36 and its matching built Mathlib with absolute paths on LEAN_PATH. For native replay set B to the absolute path of the Obelisk binary as in [the original recipe](../../REPLAY.md). The complete archive retains the documented v8 stand-in and the Rust source. These native comparisons use supplied readings and test every judgment in both directions.

From the complete release archive run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
old="$PWD/Claude-b0e26f1e/finster-20261230"
cd finster/closure23
sh verify.sh "$old" > my-verification.log
cmp verification.log my-verification.log
sh adversary.sh > my-adversary.log
cmp adversary.log my-adversary.log
~~~

In a checkout one may run the same two scripts here with B set. Omitting the optional old-source argument skips only the regeneration of the earlier [Report 120](../closure20/extend/README.md) tree refinement. The regenerated refinement was matched to its archived log this round. The full prior replay is described in [22](../contact22/Replay.md). Report 142 invokes the earlier contact, exterior, rigidity and isolation theorems. The scripts test the earlier isolation controls and directed refinement as well as the new dependencies. This release preserves the earlier proof trees and does not claim a fresh rebuild of every historical ledger.

The verification compares all new numerical logs and hashes. It checks every final Bernstein coefficient with exact integer rounding and separately reconstructs the full partition. The failure controls exercise truncation, trailing bytes, invalid tags, invalid weights, an incorrect global leaf and a negative seed. Exact calculations also reconstruct the characteristic polynomials of two eleven-site populations. The Lean scripts prove the listed scalar steps. Matrix spectral pairing, optimization over measures, and entropy arguments are written proofs. No Lean formalization of the entire theorem is claimed.

The [interactive file](atlas/Transition.html) runs locally without external resources. It embeds the proof tree and control points. The atlas script requires Playwright and system Chromium. To regenerate plates in this directory use

~~~sh
(cd atlas && python3 -B render.py > my-render.log && cmp render.log my-render.log)
~~~

Browser and font differences can affect raster hashes. The distributed PNGs and dashboard were inspected at the default settings. Rendering uses floating point solely to draw the equations and exact data. To reconstruct the complete archive from this release commit in Git, use [bundle.py](bundle.py) with the previous full archive and a new output path.
