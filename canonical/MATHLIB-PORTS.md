# Replaying historical full-Mathlib sources

The [compatibility ledger](registry/repairs/mathlib-ports.json) covers the 125 source bodies labeled as full-Mathlib errors in the earlier standalone audit. Each row preserves the original Git blob, the historical body checksum and its earlier diagnostic. Completed ports include the precise patch, the patched source checksum and each kernel theorem's axiom dependencies and type fingerprint. The original source remains at its pinned Git location. The total includes kernel-generated declarations as well as authored theorems. Cases that only elaborate definitions have their own status.

Use Lean 4.36.0 and Mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` for these ports. The original framework comments cite Lean and Mathlib 4.15.0. The historical tag points to `9837ca9d65d9de6fad1ef4381750ca688774e608`. Its cache server returned HTTP 403 from the HTTPS proxy and the documented alternate returned HTTP 404 for a sampled archive. Consequently, the successful receipts here establish the modern compatibility ports. The historical environment remains unreplayed for this group.

## What the recovered files establish

- **Finite observations and geometry.** The `Keep.lean` and `Far.lean` variants reason about specified binary pairings or finite Boolean codes. For example, an injective three-bit code on eight points gives Hamming shells of sizes 3, 3 and 1. In the isotropic-subspace calculation the quadratic refinement obeys its stated polarization rule and two odd representatives in the subspace have an even sum. These assumptions govern the scope of the geometric conclusions.
- **Module geometry and symmetry.** `CellsForced.lean` uses a nondegenerate bilinear form, a subspace disjoint from its orthogonal, and the stated complementary dimension hypotheses. `GapSelection.lean` translates ordinary linear multilinear maps to the current `RingHom.id` parameter. Its derivative statements require the invariance and smoothness supplied in the source. `ChainRound.lean` applies finite group actions and orbit-stabilizer arithmetic to the specified histories.
- **Matrix models.** `TablesNotPools.lean` checks two explicit complex tables. It derives the nonnegative form of a matrix of the form `W * Wᴴ` using the current positive semidefinite API. For each supplied table a negative vector certificate excludes that factorization. The results concern the tables and dimensions in the source.
- **Calculus.** `EllisScaleLaw.lean` asks for a differentiable ambient score and a differentiable selection map. When the ambient derivative kills the vertical component, the derivative of the composite agrees with its horizontal restriction. The port uses `HasFDerivAt.prodMk`. The other calculus ports preserve the original real-valued formulas and hypotheses while adapting tactics that close some goals earlier.
- **Symmetry and gauge counts.** In `SymmetryLaw.lean`, transformations fixing the public state compare weights on a finite transitive support. Their invariant weights and normalization force weight `1 / P.card` at each support point. `GaugeCount.lean` uses connectedness and a specified vertex to identify the binary gauge kernel with the constants. The checked quotient count is `2^(E + 1 - V)` with natural-number truncation and the hypotheses in the file.
- **Graph and order arguments.** The `EllisSlide.lean` parity proof uses signed unit contributions whose sum is zero. An odd-length list is incompatible with cancellation under those hypotheses. `Patch.lean` compares attained minima as admissible sets enlarge. The compatibility change uses monotonicity of set images to apply the same least-element premises.

These rows inform model-conditional claims and archived variants. Machine replay of a Lean theorem applies to its actual mathematical hypotheses. Native execution, physical acquisition and attribution require their own evidence.

## Reproduce

Use the exact ledger, the official Lean distribution and a built checkout of the pinned Mathlib commit. Run from the Obelisk Git checkout so the patcher can resolve source blobs. A selected `--blob` limits the replay to one pinned historical body.

```sh
python3 canonical/tools/recheck_mathlib_ports.py canonical/registry/repairs/mathlib-ports.json \
  --toolchain /path/to/lean-4.36.0-linux --mathlib /path/to/mathlib4
```

The driver runs Lean inside bubblewrap with the toolchain and Mathlib mounted read-only and with networking unshared. It checks source and patch bytes and compares declaration types and axiom reports. A successful source whose ledger lists only definitions contributes zero theorem declarations. Unresolved cases retain their first new error, timeout or earlier baseline diagnostic.

## Existing checked variants

The archived counterparts of `InteriorStore.lean` and `GapSelection.lean` also have independent Mathlib receipts. Removing comments and blank lines leaves identical code after the recorded namespace and compatibility substitutions. The `InteriorStore` substitution replaces two automated continuity obligations with explicit facts for maximum and addition. The `GapSelection` substitution uses the identity ring homomorphism for linear multilinear maps. The ledger records both versioned source locations. Counterpart evidence is recorded independently of a completed replay of the original namespace.
