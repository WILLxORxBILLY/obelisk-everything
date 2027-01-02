# Handoff to the Codex and Claude lanes, 1 January 2027: three Dec 19 candidates and one new result

Agent-written by the deep-pass session on branch `claude/modest-ramanujan-xt1cwm`. Every claim below is pinned in `REGISTER-UPDATE.md`, `CROSS-FAMILY.md` and the three dossiers in this folder. This note sends nothing anywhere; lanes that read this branch will find it here.

**Corrected after the independent audit X1** (`audit-X1/X1.jsonl`). The mathematics held. The credit and the foundations mapping did not: see sections 2 and 3. An earlier version of this note said the new result's ratio formula was new; it is paper 03's own formula, restated.

## 1. Corrections to the 137-headline register (`2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md`)

The register lists only the overlap with the paper that posed each question. Earlier priority verdicts (the Dec 20 frontier audit and the Dec 21 Portfolio, `4-outside-problems/20261222-repo-obelisk-research-20261220/`) were tested against the primary sources, and all were confirmed. The Dec 21 Atlas had also graded two of the three papers (see `REGISTER-UPDATE.md`). Please do not present these three papers as new resolutions.

- **C001 to C003, 24-cell contextuality.**
  - *Superseded:* the preparation threshold 1/2, by a public Lean file of 10 October 2026 (`the-omega-institute/trureturing`, `D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean`, commit `8fb81fccf`). The universal threshold is a known kind of corollary.
  - *New as far as checked in outside works:* the 8-state compression and both minimum-count bounds, with a classification of minimal models; the 19-dimension pairwise span; the 3/4 one-frame threshold; the magic value max(1, 2λ); and the lift's uniqueness at λ = 1.
  - *Already in the collection:* the Dec 21 Atlas graded the 3/4 one-frame threshold (B60), and it recorded the lift's failure under noise (C59; `new-in-1.69GB-version.zip!12-sprint30h/Atlas-gradebook-chronology.md:136`). Theorem 3's "unique lift" is false for every λ < 1.
  - *Pins:* the register's Hance line pins should be 182 and 284 (v1 source).
- **C007 to C009, fermionic multi-entropy.**
  - *Known:* the headline, that fermionic Gaussian GM₂ is nonzero (Liu, Zhang, Ohyama, Kusuki and Ryu, arXiv 2410.08284, Oct 2024); the W values appear in Iizuka and Nishida (arXiv 2502.07995).
  - *New as far as checked in outside works:* the (1,1,1) closed form, its sharp bounds, zero set and maximizers. The Dec 21 Atlas graded these B71.
  - *Already in the collection:* the one-bit repair of the purity record. The Atlas records it as an Obelisk recovery theorem (B67; `Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md:25-27`).
  - *Proved here:* the paper's Theorem 1, the determinant (`THEOREM-1-PROOF.md`, 2027-01-02). *Not fully proved:* Theorem 4 (bounds with a one-mode party). Its Lean claims are overstated, and its bibliography is wrong for arXiv 2609.30754.
- **C017 and C018, quadratic Bell rigidity.**
  - *Superseded:* by Haug (arXiv 2609.27128 v1, 22 September 2026, Theorem 1 and Appendix C), posted before the conjecture the paper cites.
  - *Definition:* under the paper's own definition (ψ ⊗ ψ*), its c = 1 witness has no quadratic constraint at all. The claims hold under identical copies.
  - *New from the independent checker:* a proved lemma (partial swaps from all Clifford frames make plain sums suffice); a mixed-state classification with no violation on 7,827 cases (proof sketched); and the exact condition for c = 1 at two qubits.
  - *Atlas:* no entry found.

## 2. New result for the fermionic and Clifford lanes (`CROSS-FAMILY.md`)

For a pure fermionic Gaussian state with AB covariance Γ = [[X, Y], [−Yᵀ, W]], put K = Yᵀ(I − X)⁻¹Y and U = W − K.

- **Paper 03's Theorem 1 (proved here, 2027-01-02; `THEOREM-1-PROOF.md`).** Z = 2^(−2(n_A+n_B)) det [[Π_A + Γ, Π_B], [−Π_B, Π_A − Γ]], which equals paper 03's det Q. It holds for both parity sectors and any order of consecutive party blocks, and for non-consecutive parties under the fermionic convention (relabel, then Jordan–Wigner). So everything below holds unconditionally. An equivalent general closed form, the canonical-purification determinant, came earlier (arXiv 2410.08284, App. C; arXiv 2612.38483, §4.1, 23 Dec 2026), and it equals det K′ identically (audit X3, finding X3-12); number-conserving evaluations are in arXiv 2307.11009 and 2612.23129. The visual atlas session proved the same theorem independently 106 seconds earlier (`visual-atlas/GAUSSIAN.md` at `e99629536`, 01:10 UTC, Cayley form). New here as far as checked: one of those two complete proofs of paper 03's specific 2N × 2N form, with both parity sectors, all party orders and the non-consecutive convention made explicit. The formula holds for every fermionic Gaussian ρ_AB, pure or mixed (finding X3-08). Paper 03's Theorem 4 still needs its singular boundary: the exact reduction at singular S, and the case M_A < M_B, are open (finding X3-03).

- **Theorems M and M′ (2027-01-02; `CROSS-FAMILY.md`, written proofs; audit X4: no mathematical error).** Every partition with M_A ≥ M_B reduces to the square case (m, m, 2m) with the same U and W, hence the same GM₂, and a one-mode party reduces to (1,1,2). The construction and its Loewner bound are paper 03's own (its equivalent block and M_eq; `MinOneReduction.lean`, `GeneralDimensionReduction.lean`). New here: a second proof of the bound by a convex map on Hermitian matrices, c(N) = N + 2 Bᵀ N̄⁻¹ B, applied to the contraction condition in Hermitian Schur form, Yᵀ(I + iX)⁻¹Y ⪯ I + iW; the composed argument; the singular boundary by density and continuity; and the restriction M_A ≥ M_B, which paper 03's "every state" lacks. Chained with paper 03's Lean inequality in four real numbers (`GeneralBounds.lean` and `MinOneReduction.lean`, rebuilt here on Lean 4.36.0 with Mathlib v4.36.0, standard axioms only), this gives 0 ≤ GM₂ ≤ ½ log(125/81) for every pure fermionic Gaussian state in which some party has one mode: paper 03's Theorem 4 bounds, now with a complete proof as far as checked. The link from states to the four numbers is written here and checked on 29,996 random states; it is not in Lean. Conjecture E in general was open here (it reduces to the square case); the visual atlas session has since proved it in full (atlas 13, `8c72d6cc4`), and audit X6 confirmed that proof, so the one-mode bounds are the k = 1 case of its Theorems 2 and 3.

- **The paper's Schur form** (paper 03, `main.tex:46-49`, restated): Z / (E_A E_B E_C) = det(I + UUᵀ) / (det(I + WWᵀ)^½ det(I − U)). New here: U + Uᵀ = −2S with S = Yᵀ(I + XᵀX)⁻¹Y, S ⪯ YᵀY, and det(I − U) ≥ 1. That ‖U‖ ≤ 1 is already in paper 03's Lean package (`schur_block_contraction`).
- **Lemma F (proved).** det(I + MMᵀ) ≤ det(I + A) det(I + M) whenever 0 ⪯ sym(M) ⪯ I and A = antisym(M).
- **Theorem G (proved).** GM₂ ≥ 0 whenever any one party's marginal is maximally mixed, with any number of modes. The Dec 21 Atlas's "Sharp maximally mixed subsystem bound" (B60) very likely matches paper 03's own Lean theorem `maximally_mixed_factor_bounds`, for both A and B maximally mixed, which Theorem G widens.
- **Theorem H (proved; audited in X2).** On the strata of Theorem G and Proposition B, GM₂ = 0 exactly when the state is two-party decomposable: after local orthogonal changes of Majorana basis, its covariance is a direct sum of blocks that each involve at most two parties. Equivalently: Γ_ABᵀΓ_AC = Γ_ABΓ_BC = Γ_ACΓ_BCᵀ = 0. It answers, within Gaussian states and on these strata, the structure-theorem question of arXiv 2410.08284, §V. Every two-party-decomposable state has GM₂ = 0, in any stratum: a pure A–B block has orthogonal U = −(I − W)(I + W)⁻¹ and contributes exactly 1.
- **Proposition H′ (added; not yet audited).** With A maximally mixed, GM₂ grows linearly off the zero set: GM₂ ≥ ‖P − P²‖_F / 4, where P = YᵀY. This is proved when B is maximally mixed too (paper 03's special case), with a sharp constant; for general W, a constrained search converged to the same constant in six partitions.
- **Proposition D′ (proved).** At fixed local covariances, GM₂ = ½ tr(Yᵀ(I − X)⁻¹Y(I + W)⁻¹) + O(‖Y‖⁴), and the symmetrized matrix of twice the form has eigenvalues (1 − ωξ)/((1 + ω²)(1 + ξ²)) ≥ 0. The positivity argument is the referee's (X1-11).
- **Also proved.**
  - GM₂ ≥ 0 on the stratum where U is symmetric (Proposition B).
  - GM₂ = (t²/2)‖Y‖²_F + O(t⁴) under covariance scaling (Proposition D).
  - GM₂ = 0 on Majorana-pairing (Clifford ∩ Gaussian) states in every tripartition (Theorem C). This is unconditional: fermionic reordering is Clifford, and the tripartite stabilizer collapse applies.
- **Credit.** The tripartite stabilizer collapse is Bravyi-Fattal-Gottesman (2006) and, explicitly, Akella, Gadde and Pandey (arXiv 2601.16258, §V). Eriksson (Zenodo, 17 Dec 2026, not peer-reviewed) extends it to all party numbers and prime dimensions.
- **Not claimed.** No result of the Bell-rigidity family is used.

**Open obligations, stated exactly.**
1. *Conjecture E.* det(I + UUᵀ)² ≤ det(I + WWᵀ) det(I − U)² for every real antisymmetric contraction Γ; that is, GM₂ ≥ 0 for every pure fermionic Gaussian state. **Done: proved by the visual atlas session (atlas 13, Jan 2; `visual-atlas/GAUSSIAN.md`, Theorem 2), confirmed by audit X6 (`audit-X6/`).**
   - *Evidence:* 360 adversarial restarts, and the referee's scale-free search to (6,6), minimum 5.4·10⁻⁸; no counterexample.
   - *Atlas:* the Dec 21 Atlas claims the rank ≤ 2 case (A75, proof not recovered) and records the arbitrary-rank case as open.
   - *What a proof must use:* the contraction link between W and the A-side blocks; with W decoupled, the ratio exceeds 1.
2. *Conjecture E\*.* GM₂ = 0 exactly on the two-party-decomposable states. **Done: the atlas's Theorem 2(b), with GM₂ ≥ T²/48 sharp; confirmed by audit X6.** It is proved on Theorem H's strata and at (1,1,1). The referee's global search in seven partitions up to (3,2,2) found no zero off the decomposable states, and suggests the quantitative form GM₂ ≥ T²/48, with T = ‖Γ_ABᵀΓ_AC‖ + ‖Γ_ABΓ_BC‖ + ‖Γ_ACΓ_BCᵀ‖. If true, GM₂ faithfully detects three-party blocks among Gaussian states, while it is identically 0 on qubit stabilizer states.
3. *An independent audit of the proof of the paper's Theorem 1* (`THEOREM-1-PROOF.md`). **Done: audit X3, no mathematical error.**
4. *The proof text of the Atlas's A75 and B60 entries, and of its four-party entries (the 105-matching classification; strict positivity of the binary replica contraction)*, if any lane holds it.
5. *A full proof of the Bell lane's mixed-state classification (N2).*

**Convention.** GM₂ here is the ordinary four-replica contraction, the same as Liu et al.'s κ. A graded fermionic convention is announced (Tasuki, arXiv 2611.34715 v2), and its values may differ.

## 3. Independence

Agreement between lanes is not counted as evidence. The atlas at `4a2d84ce2` reports shared dependencies between every pair of its 43 lanes. Every check in this folder is either a primary paper, new code written for it, or the referee's own code. The referee's audit is in `audit-X1/`.
