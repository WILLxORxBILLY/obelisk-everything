# Lean replay

Used Lean and Mathlib v4.36.0 (Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842). Set LEAN_PATH to the absolute path list from `lake env printenv LEAN_PATH` in that Mathlib checkout. From this directory run `sh replay.sh /absolute/path/to/finster-20261230`. See [the log](replay.log).

Seven [archived](https://github.com/WILLxORxBILLY/obelisk-everything/tree/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230) files compiled unmodified, including both from eleven and the spectral reductions of nine. Three historical files did not compile as supplied on this toolchain. [The compatibility edits](port.sh) are applied only to temporary copies. In Derived the inner product takes the scalar field explicitly. Forced needs two local definitions unfolded and a tactic that allows field simplification to close a goal. FreeRadius needs the same tactic change, two renamed or retyped lemmas and explicit finite cases for one Gaussian-integer identity. These edits preserve the claims. There are no proof placeholders in the replayed versions. Printed axiom lists concern the declarations the authors requested. They do not formalize the connection to the cell checkers.

New Lean work is listed in the [audit](../README.md).

The older files mark v4.15.0 as their toolchain. I also tried the historical Mathlib cache under Lean 4.15.0. The original host returned HTTP 403 and the current mirror did not supply those requested artifacts. The three ports above are verified on 4.36.0 only.
