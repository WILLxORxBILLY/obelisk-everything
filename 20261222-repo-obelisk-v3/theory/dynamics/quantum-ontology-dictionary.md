---
title: Quantum Ontology Dictionary — Token-Indexed Distinctions, r-Mode Moving Frames, and Branching Matched-Extraction Gain
status: conditional-result
layer: dynamics
sources:
  - canon/rulings.jsonl#R-001
  - canon/rulings.jsonl#R-004
  - canon/rulings.jsonl#R-027
  - canon/rulings.jsonl#R-037
  - canon/rulings.jsonl#R-038
  - theory/dynamics/referential-continuation.md
  - engine/coherent_bridge/quantum_ontology.py
  - engine/coherent_bridge/test_quantum_ontology.py
  - lab/wos_quantum_ontology/README.md
breaks_ceilings: []
---

# Quantum Ontology Dictionary

[`referential-continuation.md`](referential-continuation.md) closed the 4-record zone-rule example with a sharp boundary: in a symmetric 2-mode square, adaptive two-read homodyne selection gained `0.001973` nats unconstrained and `0` nats when capped at the fixed winner's extracted signal energy. Turning that building block into a working ontology requires three distinct mechanisms, kept separate so none claims credit for another's work.

## 1. Separation of Ontological Places from Field Values (`OntologyIndices` and `OntologyDictionary`)

In canon (`[R-004]`), cells are fixed places and states are expressions over them. `OntologyIndices` formalizes the finite index set of declared distinctions `k_0, ..., k_{K-1}` under reference `A`, assigning each key an immutable integer slot token `t in {0, ..., K - 1}` with `indices.keys() is indices` and `indices[k] == k`.

`OntologyDictionary` stores amplitudes, posteriors, or document signatures over an `OntologyIndices` instance:

- **Mutation vs structural change:** `d[k] = v` mutates slot `t(k)` in place and raises `KeyError` on any undeclared key. It never creates, hashes, or rearranges ontology slots. Adding or removing a distinction requires explicit `insert` or `delete`, producing a new `OntologyIndices`.
- **Token co-iteration:** Whenever `d1.indices is d2.indices` (`O(1)` pointer check), inner products, Bayes reweighting, and active-slot slicing (`findall`) execute directly on contiguous `ndarray` buffers with zero hash lookups. This is classical data-structure engineering (following Andy Ferris's `Dictionaries.jl` token model), not a quantum speedup.

## 2. Exact `r`-Mode Moving-Frame Realization on `ObeliskSystem`

Let `{m_k}_{k=0}^{K-1}` be `K` propagated coherent prototype means in the `d`-dimensional apex-enabled field (`d = n_cells + n_interior`, `ObeliskSystem(reference=ApexReference(...))`), with zero initial within-component classical covariance. Thin SVD/QR of `[m_0, ..., m_{K-1}]` yields an orthonormal frame `Q in C^{d x r}` (`r <= K`) and `r`-mode component coordinates `mu_k in C^r`.

For any unit port `b in C^d` (inside or outside `span(Q)`), homodyne phase `phi`, and tap retention `zeta in [0, 1]`:

1. **Pre-tap coupling:** `c = Q^H b in C^r`, keeping its exact overlap norm `||c|| <= 1` without renormalization.
2. **Componentwise likelihood in `Q`:** `y | k ~ N(sqrt(2(1 - zeta)) Re(e^{-i phi} c^H mu_k), h^T P_{cl,k} h + 1/2)`, preserving the `1/2` vacuum floor.
3. **Conditioning and moving basis:** Kalman conditioning updates `(mu_k, P_{cl,k})` in `Q` and Bayes-updates the weights in place on `OntologyDictionary`. The full-field tap `T_b = I_d + (sqrt(zeta) - 1) b b^H` maps `Q` to `T_b Q in C^{d x r}`, so `rank(T_b Q) <= r`. Thin QR `T_b Q = Q' R_tap` updates `mu'_k = R_tap mu_{k,post}` and `P'_{cl,k} = real_rep(R_tap) P_{cl,k,post} real_rep(R_tap)^T`, and the next step couples via `Q'^H b_next`.

`test_r_mode_moving_frame_matches_full_field_across_three_rounds_and_off_span_ports` checks two priors across three passive rounds, including an off-span native port: predictive means, variances, and mixture weights agree to `< 10^{-8}`, and embedded retained means agree to `< 10^{-7}`. `r` is the count of retained bosonic oscillator modes, not a finite Hilbert-space dimension.

## 3. Observable-Family Leakage and Structural Insertion

Given a coarse folded frame `Q_fold in C^{d x r_0}` (`r_0 < r`) and a newly introduced question port `b_new`, the occupied-subspace leakage is

`l_occ(b_new | Q_fold, Q_ref) = || (Q_ref Q_ref^H - Q_fold Q_fold^H) b_new ||_2`.

When `l_occ > tol`, `refine_frame_for_port` adjoins the normalized residual of `b_new` inside `span(Q_ref)` (`r_0 -> r_0 + 1`). The residual is computed from `Q_fold`, `Q_ref`, and `b_new`. When a brand-new ontology node is added to the cone geometry itself, `insert_ontology_distinction` pairs `OntologyIndices.insert` with `ObeliskSystem.refine_cells` (`T = F_new^H diag(w_q) F_old`), accounting for retained and erased trace (`retained_trace + lost_trace = eta_before`).

## 4. Why Branching Ontologies Break the Matched-Extraction Tie

For any hierarchy `A -> parent -> leaf`, the posterior entropy splits by the chain rule:

`H(leaf | D) = H(parent | D) + H(leaf | parent, D)`.

In a multi-branch ontology (`P >= 3` parents with distinct internal child subspaces, `r > M`), a fixed two-read schedule `(b_1, b_2)` must apply `b_2` across all observations `y_1`, paying `b_2`'s tap extraction even when `y_1` already localized the state to a branch where a specialist port `b_{sub(p)}` resolves within-parent ambiguity at lower overlap energy.

On the sealed Web of Science `WOS-5736` ontology (`lab/wos_quantum_ontology/`, `3` parents -> `11` subfields, `d = 54`, `r = 11`):

- **Matched-extraction two-read result:** The best fixed schedule (`parent_ece_vs_bio -> parent_psych_vs_rest`) achieves `1.418298` nats while extracting `1.188624` signal energy. The adaptive policy steers Round 2 across `parent_psych_vs_rest` (`49.7%`), `sub_bio_78_vs_910` (`38.4%`), and `sub_ece_1_vs_02` (`11.9%`), achieving **`1.326626` nats (`+0.091672` nats gain, grid refinement `3.9 x 10^{-4}`)** while extracting **`1.101975` signal energy (`7.3%` less than the fixed winner)**.
- **Three-round held-out document routing (`n = 1,148` papers):** `adaptive_quantum` reaches `51.4%` 11-way leaf accuracy (`NLL 1.515`), beating `fixed_schedule` (`42.6%`, `NLL 1.564`), `hard_tree_hdltex` (`46.4%`, `NLL 4.933`), and `gaussianized_moment` (`37.5%`, `NLL 1.634`). On the cross-domain seam abstracts, adaptive leaf accuracy is `46.7%` and hard-tree leaf accuracy is `35.3%`.
- **Byte-span precision retrieval (`ByteSpanCorpusIndex`):** Indexing corpus documents once by `(doc_id, byte_offset, byte_length)` and serving headline spans, the adaptive posterior beats hard-tree routing at an equal `~84`-token budget with the same lexical scores (`64.3%` vs `51.3%` leaf hit@3; `64.7%` vs `39.3%` on the shared seam subset). That matched comparison between the two routed arms is the result. *(Corrected 2026-12-05.)* An earlier version of this bullet also said the route "skips `70.7%` of the corpus" and serves "`91.9%` fewer" tokens than `grep_top_3`, and attributed grep's higher recall (`87.3%`) to its inspecting all `8,000` terms "rather than routing through `3` noisy scalar homodyne reads". Both the comparison and the mechanism were wrong. The routed arms receive grep's own full-corpus term-overlap scores, which `routed_order` multiplies into its ranking (`lab/wos_quantum_ontology/run.py:654–685`), so the `70.7%` exclusion happens after full-corpus lexical scoring and the routed arm does not avoid that work. grep's `87.3%` hit@3 depends only on which three documents it ranks first; its `1,043.6` tokens/query come from charging their whole abstracts. Serving the headline spans of grep's same top three would keep `87.3%` at roughly the same `~84` tokens, which exceeds the routed arm's `64.3%`. That last statement is an inference from the ranking code, not a separate run.
