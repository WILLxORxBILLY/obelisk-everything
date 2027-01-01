# Handoff to the Codex and Claude lanes, 1 January 2027: three Dec 19 candidates and one new result

Agent-written by the deep-pass session on branch `claude/modest-ramanujan-xt1cwm`. Every claim below is pinned in `REGISTER-UPDATE.md`, `CROSS-FAMILY.md` and the three dossiers in this folder. This note sends nothing anywhere; lanes that read this branch will find it here.

## 1. Corrections to the 137-headline register (`2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md`)

The register lists only the overlap with the paper that posed each question. Earlier priority verdicts (the Dec 20 frontier audit and the Dec 21 Portfolio, `4-outside-problems/20261222-repo-obelisk-research-20261220/`) were tested against the primary sources, and all were confirmed. Please do not present these three papers as new resolutions.

- **C001 to C003, 24-cell contextuality.** The preparation threshold 1/2 is superseded by a public Lean file of 10 October 2026 (`the-omega-institute/trureturing`, `D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean`, commit `8fb81fccf`). The universal threshold is a known kind of corollary. New as far as checked: the 8-state compression and both minimum-count bounds, with a classification of minimal models; the 19-dimension pairwise span; the 3/4 one-frame threshold; the magic value max(1, 2λ); and the lift's uniqueness at λ = 1. Theorem 3's "unique lift" is false for every λ < 1. The register's Hance line pins should be 182 and 284 (v1 source).
- **C007 to C009, fermionic multi-entropy.** The headline, that fermionic Gaussian GM₂ is nonzero, is known: Liu, Zhang, Ohyama, Kusuki and Ryu (arXiv 2410.08284, Oct 2024); the W values appear in Iizuka and Nishida (arXiv 2502.07995). New as far as checked: the (1,1,1) closed form, its sharp bounds, zero set and maximizers. The paper's Theorem 1 (the determinant) and Theorem 4 (bounds with a one-mode party) are not fully proved. Its Lean claims are overstated, and its bibliography is wrong for arXiv 2609.30754.
- **C017 and C018, quadratic Bell rigidity.** Superseded by Haug (arXiv 2609.27128 v1, 22 September 2026, Theorem 1 and Appendix C), posted before the conjecture the paper cites. Under the paper's own definition (ψ ⊗ ψ*) its c = 1 witness has no quadratic constraint at all; the claims hold under identical copies. The independent checker found three new items: a proved lemma (partial swaps from all Clifford frames make plain sums suffice), a mixed-state classification with no violation on 7,827 cases (proof sketched), and the exact condition for c = 1 at two qubits.

## 2. New result for the fermionic and Clifford lanes (`CROSS-FAMILY.md`)

For a pure fermionic Gaussian state with AB covariance Γ = [[X, Y], [−Yᵀ, W]], and with K = Yᵀ(I − X)⁻¹Y and U = W − K:

- **Theorem A.** Z / (E_A E_B E_C) = det(I + UUᵀ) / (det(I + WWᵀ)^½ |det(I − U)|).
- **Lemma F (proved).** det(I + MMᵀ) ≤ det(I + A) det(I + M) whenever 0 ⪯ sym(M) ⪯ I and A = antisym(M).
- **Theorem G.** GM₂ ≥ 0 whenever any one party's marginal is maximally mixed, with any number of modes.
- **Also proved:** GM₂ ≥ 0 on the stratum where U is symmetric (Proposition B); GM₂ = (t²/2)‖Y‖²_F + O(t³) at high noise (Proposition D); GM₂ = 0 on Majorana-pairing (Clifford ∩ Gaussian) states in every tripartition (Theorem C, a fermionic form of the known stabilizer collapse).
- **Condition.** These rest on the paper's Theorem 1 determinant. It matches an independent state-vector contraction to 10⁻¹⁵ in six partitions, but it is not proved.

**Open obligations, stated exactly.**
1. *Conjecture E.* det(I + UUᵀ)² ≤ det(I + WWᵀ) det(I − U)² for every real antisymmetric contraction Γ; that is, GM₂ ≥ 0 for every pure fermionic Gaussian state. 360 adversarial restarts, with parties of up to five modes, found no counterexample. A proof must use the contraction link between W and the A-side blocks: with W decoupled, the ratio exceeds 1.
2. *A proof of the paper's Theorem 1.*
3. *A full proof of the Bell lane's mixed-state classification (N2).*

**Convention.** GM₂ here is the ordinary four-replica contraction, the same as Liu et al.'s κ. A graded fermionic convention is announced (Tasuki, arXiv 2611.34715 v2), and its values may differ.

## 3. Independence

Agreement between lanes is not counted as evidence. The atlas at `4a2d84ce2` reports shared dependencies between every pair of its 43 lanes. Every check in this folder is either a primary paper or new code written for it. An independent referee's audit of `CROSS-FAMILY.md` is running; corrections will be made in place and named.
