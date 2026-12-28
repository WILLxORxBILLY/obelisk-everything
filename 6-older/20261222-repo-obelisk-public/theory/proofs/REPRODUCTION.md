# Reproduce the Lean development

Original public instructions, CC BY 4.0. From the repository root, with `elan` installed and `lake` / `lean` on PATH:

```sh
sh theory/proofs/reproduce.sh
```

The toolchain pin is `theory/proofs/lean/lean-toolchain` (`leanprover/lean4:v4.34.0`). The pinned dependency graph is `lake-manifest.json`; Mathlib is revision `5ed2965256430c3649e86755f9576b54eca72435`.

The script reports the compiler, fetches missing pinned dependency sources as needed, runs `lake exe cache get`, builds the preserved library, explicitly builds all later modules, and executes every listed axiom report. The cache command reuses prebuilt Mathlib oleans. **It does not cold-compile Mathlib.** A fresh checkout may download substantial dependencies.

Normal Python and browser application use does not require Lean. A successful proof build verifies encoded implications, not empirical mappings, scientific adoption or the asymptotic hypothesis. Historical fixed-ray modules remain conditional on their historical domains; see [the domain guide](README.md).

Actual execution for this publication is recorded in [verification](../../docs/VERIFICATION.md), including dependency-cache reuse and any unfinished check. Historical private build receipts are not substituted for a fresh publication check.
