# Protocol: WOS-5736 Quantum Ontology Benchmark (`lab/wos_quantum_ontology`)

## 1. Corpus & Split

- **Corpus:** Web of Science `WOS-5736` (Kowsari et al., *HDLTex* 2017 & *Text Classification Survey* 2019, DOI `10.17632/9rw3vkcfy4.6`, archive `sha256: b787d484bff88b0dcdb3fa291d06ec9d2f025dc2a67ce1045d0c688cd96ccf8a`).
- **Ontology:** `3` parent domains (`ECE`, `Psychology`, `Biochemistry`) and `11` child subfields (`Electricity`, `Digital_control`, `Operational_amplifier`, `Social_cognition`, `Child_abuse`, `Depression`, `Attention`, `Molecular_biology`, `Immunology`, `PCR`, `Northern_blotting`) across `5,736` published abstracts.
- **Deterministic stratified split (`SEED = 20261123`):** `3,441` train (60%), `1,147` val (20%), `1,148` held-out test (20%). All feature extractors, cone placements, ridge encoders, prototype amplitudes, homodyne port menus, and corpus byte-span indices are fitted strictly on `train`; hyperparameters (`amp_scale`, `zeta`, and the fixed baseline schedule) are selected on `val`; `test` is scored once after sealing.

## 2. Obelisk Construction & Invariants

- **Apex reference (`[R-038]`):** `ObeliskSystem(AXIOM, cells, placement_source="learned", roughness_scale="none", reference=ApexReference(apex_alpha=-2.0, resolution=(3, 6), cutoff=(0.45, 0.9), window=40))`.
- **Learned placement (`[R-027]`):** `3` parent cells + `11` wide-span parent-to-child relation cells (`SmoothCell`). Leaf azimuths are L-BFGS-fit on the `train` TF-IDF cosine matrix. Height edges are fixed formulas of training centroid norms (`a ≈ 0.88 − 0.08·norm`, `b = a − 0.23`, child `b ≈ 0.34 − 0.12·spec`), not an optimizer. A prose correction after the scored run: the earlier protocol text (`fbaf7fe72ba028afb963a5c551efa7f5a116ac78432e9e516d4ebc19bdc788fd`) called the specificity depths L-BFGS-optimized. The scored `run.py` (`3868fa5fd5c0de612064f9874bfdecf3da8508a0ac72f111ff1e0c79c544837a`, before the matching docstring correction) already used the formulas.
- **State preparation & physical measurement:** Each unseen abstract is mapped via `train`-fitted TF-IDF + 112-D SVD + Ridge into a fixed-energy coherent displacement (`‖m_0‖ = amp_scale`, zero label access) and evolved under `e^{-γτ} e^{-iτ H_A}` (`τ = 0.12`, `γ = 0.15`). Every homodyne round applies output vacuum shot noise `σ² = 1/2` and beam-splitter tap depletion `T_b = I + (√ζ − 1)|b⟩⟨b|`, tracked in the exact `r = 11` moving frame `Q' = orth(T_b Q)`.

## 3. Pre-Registered Hypotheses & Comparisons

1. **Three-round ontological inquiry on held-out abstracts (`M = 3` homodyne reads):**
   Compare `adaptive_quantum` against `fixed_schedule` (best fixed 3-port sequence selected on `val`), `hard_tree_hdltex` (irreversible Round-1 parent commitment), and `gaussianized_moment` (single-Gaussian moment collapse) on 11-way leaf accuracy, leaf NLL, and cross-domain seam accuracy.
2. **Matched-extraction two-round test:**
   Evaluate whether the compiled 11-leaf branching ontology resolves a strictly positive expected leaf-entropy improvement at the fixed winner's exact expected extracted signal energy (`capped_benefit_resolved == True`).
3. **Precision byte-span retrieval (`menu` / `route` / `order`):**
   Compare `quantum_ontology_order` (`OntologyIndices` active-token slice + byte-offset headline spans) against `hard_tree_routed_order` (at matched token budget) and `grep_top_3_whole_abstract` (term-overlap ranking serving top-3 full abstracts), reporting both `leaf_hit@3` and tokens served per query honestly.
4. **Unseen-distinction refinement (`10 -> 11` leaves):**
   Verify `OntologyDictionary` rejects undeclared writes (`KeyError`), `observable_leakage` detects the held-out `PCR vs Northern_blotting` port outside the 10-leaf frame, and `insert_ontology_distinction` (`ObeliskSystem.refine_cells`) conserves total trace `retained + lost == eta_before`.
