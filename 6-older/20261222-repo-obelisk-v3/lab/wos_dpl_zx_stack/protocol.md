# Protocol: WOS-5736 Full Quantum Semantic Stack (`lab/wos_dpl_zx_stack`)

## Scope & Pre-Registered Comparison

Tests the three structural upgrades built onto `quantum_ontology.py` on the identical `WOS-5736` stratified split (`SEED = 20261123`, `3,441` train / `1,147` val / `1,148` held-out test, archive `sha256: b787d484bff88b0dcdb3fa291d06ec9d2f025dc2a67ce1045d0c688cd96ccf8a`), keeping the learned 14-cell `ObeliskSystem(reference=ApexReference(apex_alpha=-2.0))`, preparation norm `‖m_0‖ = 2.4`, 3-homodyne budget (`ζ = 0.55`, vacuum floor `1/2`), and `~84`-token `ByteSpanCorpusIndex` budget identical:

1. **Projective Dictionary Pair `(D_k, P_k)` (`engine/learned_map/dpl_encoder.py`) vs Plain `Ridge`:**
   Compare 3-read adaptive leaf accuracy, cross-domain seam accuracy, leaf NLL, and `routed_order` leaf hit@3 when replacing plain Ridge feature-to-cell projection with jointly learned synthesis/analysis dictionary pairs `(D_k, P_k)` regularized for out-of-class nulling (`λ > 0`). Hyperparameters (`dpl_atoms`, `dpl_lam`) are selected strictly on `val` before sealing.
2. **Gaussian ZX Diagram Compiler (`engine/coherent_bridge/gaussian_zx.py`):**
   Compile composite document write + evolution + tap + homodyne string diagrams (`DisCoPy` `>>` + `PyZX` rewrite loop + `O_A` observable-subspace dead-write pruning), measuring box reduction, `evolve` call reduction, preparation energy saved by stripping `O_A^⊥` dead components, and maximum homodyne discrepancy against unreduced `ObeliskSystem` execution (`< 10^{-10}` required).
3. **Immutable Copy-on-Write Routing (`engine/coherent_bridge/value_semantics.py`):**
   Execute all document inquiries through `coerce_field`, `TokenBitset`, `OntologySnapshot`, `step_snapshot`, and `OntologyAtom`, verifying structural buffer sharing of unchanged vacuum covariances across all steps.
