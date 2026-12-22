# Four formalizations in Lean 4.36.0

Each directory is a complete Lake project. The [Apache 2.0 licence](LICENSE)
covers the repository. Mathlib is the sole direct dependency, pinned to
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The projects share no local
dependencies, generated objects or build configuration.

| Statement | Solution | Comparator path |
| --- | --- | --- |
| [Common information for noisy parity](parity-wyner/Challenge.lean) | [7 theorems](parity-wyner/Solution.lean) | `parity-wyner/comparator.json` |
| [Directed four-vertex Hamiltonian cycles](hc4-nine/Challenge.lean) | [4 theorems](hc4-nine/Solution.lean) | `hc4-nine/comparator.json` |
| [Rectangular Clifford transition bounds](rectangular-harper/Challenge.lean) | [4 theorems](rectangular-harper/Solution.lean) | `rectangular-harper/comparator.json` |
| [Two-port visibility on a six-cycle](two-port-visibility/Challenge.lean) | [4 theorems](two-port-visibility/Solution.lean) | `two-port-visibility/comparator.json` |

## What the bounds say

* **Parity.** The shared variable ranges over finite sets. For any admissible
  bias the formalization constructs a mixture of product laws. For two or
  more signs it attains the minimum. For three or more signs the positive
  tangency root is unique. The two formulas agree at the join. Entropy is
  in nats. The slope per sign tends to log 2.
* **Circuits.** Over the binary field an AND is a product and affine operations
  are free. The directed cycle polynomial has scalar cost between 9 and 15.
  The two-output version with an arbitrary decoder needs at least 8 products.
  Both exclusions quantify directly over `s ≤ 8` and `s ≤ 7`. The
  [nine-product circuit](hc4-nine/Circuits.lean) computes the displayed
  auxiliary polynomial `sample` and separates it from `hc4`. The separate fifteen-product circuit
  computes the target on all inputs. Attainability at nine remains open.
* **Clifford generators.** The transition estimate applies to arbitrary
  frame sizes. The entropic rank bound holds for total rank `r + s ≤ 8`, and
  the projection energy theorem assumes `0 < r + s ≤ 8` with orthogonal quiet
  frames. Two Pauli matrices attain equality at
  rank two.
* **Visibility.** The hypothesis excludes a nonzero invariant subspace on
  a single edge. The cutoff 2d + 1 holds at all positive site dimensions
  and at every subsequent time. The shift on six complex coordinates gives
  an example for d = 1. Optimality for general d is outside the claim.

## Local verification

Run `ruby scripts/check.rb` at the repository root. Then choose a package.
On a fresh machine, use the pinned Mathlib binary cache before building.

```sh
cd parity-wyner
lake exe cache get       # omit when the Mathlib cache is already present
lake build
lake comparator
lake env leanchecker --fresh Solution
```

The default Comparator sandbox uses bubblewrap on Linux. On a trusted local
checkout without bubblewrap, the corresponding commands with elan are

```sh
~/.elan/bin/lake build
~/.elan/bin/lake comparator --inadvisably-no-sandbox
LEAN_PATH="$(~/.elan/bin/lake env printenv LEAN_PATH)" ~/.elan/bin/leanchecker --fresh
```

Each manifest names the package `Solution` so Lean 4.36 selects that module
for the last command. The working directories keep the four module sets separate.
Fresh replay checks the imported environment too and can take much longer than a
cached build.

## Statement and proof boundaries

`Challenge.lean` imports only Mathlib. Each deliberate statement placeholder is
a theorem in `comparator.json`. `Solution.lean` imports a separate proof tree.
Comparator checks the types, the definitions used by the statements and the
allowed axioms (`propext`, `Quot.sound`, `Classical.choice`). In particular the
parity challenge defines its slope via an infimum, and the solution proves its
agreement with the analytic construction at all indices from three onwards.

Each `formalization.yaml` maps its statements to the companion preprint, and
[DEPARTURES.md](DEPARTURES.md) records the exact scope boundary between each
`Challenge.lean` specification and the written manuscript.
All proofs needed for replay are included here. The workflow runs one job per
package. For [Palomar](https://submit.palomar-registry.org/), select a single
Comparator path from the table at a time. Local verification does not confer a
registry entry or independent editorial review.
