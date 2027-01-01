# Cross-family result: the genuine Rényi-2 multi-entropy of fermionic Gaussian states, and its Clifford ∩ Gaussian zero set

Agent-written, 2027-01-01 (UTC), at Billy's request of the same day: "Then actually pursue ONE stronger cross-manuscript generalization or sharp converse whose proof uses material from at least two previously separate result families."

Pins use the form `commit:path:line`. `d92abba42` is the Codex base commit that holds the Dec 19 paper packages; the same files are in this branch under `4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/`.

## 1. The two families and the question

**Family 1, fermionic multi-entropy** (Dec 19 paper 03; register entries C007 to C009 at `2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md`). For a pure state on parties A, B, C, let Z be the four-replica contraction with g_A = (12)(34), g_B = (13)(24), g_C = e, and E_X = Tr ρ_X². Then GM₂ = −½ log(Z / (E_A E_B E_C)). The paper's Theorem 1 gives Z for any pure fermionic Gaussian state as one determinant (`d92abba42:.../paper-03-fermionic-multi-entropy/main.tex:40`). Its Theorem 4 proves 0 ≤ GM₂ ≤ ½ log(125/81) when one party has one mode (`main.tex:70-74`).

**Family 2, Bell and Clifford rigidity** (Dec 19 paper 07; register entries C017 and C018). Its pure-state classification is superseded by Haug, arXiv 2609.27128, Theorem 1 (the Dec 20 audit, `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Rigidity.md`). The part used here is the stabilizer side. For tripartite stabilizer states GM₂ = 0. This was conjectured by Akella, Iizuka and Miyata (arXiv 2607.06050) and proved by Eriksson (Zenodo, 17 December 2026, doi 10.5281/zenodo.25405040, for every prime dimension and every odd number of parties). It also follows at once from the tripartite stabilizer normal form (Bravyi, Fattal and Gottesman, 2006), as Czech, Feng, Harper, Ju and Zhao note (arXiv 2610.26814, §5.1).

**The question.** Is GM₂ ≥ 0 for every pure fermionic Gaussian state, in every tripartition, not only when one party has one mode? The Dec 20 frontier audit put it as the next test: "Test whether that value is an upper bound and whether nonnegativity survives." (`4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/M12.md:16`). Yang, Falstin and Dai (arXiv 2612.23129, 14 December 2026) compute the same invariant for free fermions (their h₂,₂ = 2 GM₂) and make no non-negativity claim for it. Only the von Neumann Markov gap is known to be non-negative in general.

## 2. What is proved here (written proofs, mine)

**Setting.** Write the Majorana covariance of the AB marginal as Γ = [[X, Y], [−Yᵀ, W]], with X = Γ_AA, Y = Γ_AB and W = Γ_BB. Every real antisymmetric Γ with ‖Γ‖ ≤ 1 is such a marginal, because it has a Gaussian purification on C. So "every pure Gaussian state of every tripartition" means "every antisymmetric contraction Γ".

**Theorem A (exact reduction).** Let K = Yᵀ(I − X)⁻¹Y and U = W − K. Then

  Z / (E_A E_B E_C) = det(I + UUᵀ) / ( det(I + WWᵀ)^½ · |det(I − U)| ),

so GM₂ = −½ log of the right side. Also U + Uᵀ = −2S with S = Yᵀ(I + XᵀX)⁻¹Y, and 0 ⪯ S ⪯ I.

*Proof.* Start from the paper's Theorem 1 determinant. Reorder the blocks as (A₁, A₂, B₁, B₂) and take the Schur complement over diag(I − X, I + X), which is invertible because X is real antisymmetric. Since (I + X)⁻¹ = ((I − X)⁻¹)ᵀ, the complement is [[I, −W − Kᵀ], [−W + K, I]], with determinant det(I − (W − K)(W + Kᵀ)). Since Wᵀ = −W, W + Kᵀ = −Uᵀ, so this equals det(I + UUᵀ). In the same way det(I − Γ²) = det(I − X²) det(I − U) det(I − Uᵀ). The purities of Gaussian states are E_X = 2^(−m_X) det(I − Γ_X²)^½. The factors det(I − X²) cancel. The symmetric part of (I − X)⁻¹ is (I − X²)⁻¹ = (I + XᵀX)⁻¹ ⪯ I, which gives U + Uᵀ = −2S. Finally S ⪯ YᵀY ⪯ I because ‖Y‖ ≤ ‖Γ‖ ≤ 1. ∎

*Status.* This is a written proof from the paper's Theorem 1. I did not prove Theorem 1 itself. I checked it against my own state-vector contraction, a different route that applies Gaussian unitaries as Givens rotations to Jordan-Wigner state vectors. On 150 random states in six partitions, including (2,2,2), (1,3,2) and (3,1,2), the largest difference in GM₂ is 2.7·10⁻¹⁵ (`checks/detform.log`). Theorem A against Theorem 1: 1,600 random contractions, largest difference 2.0·10⁻¹⁵ (`checks/ureduce.log`).

**Proposition B (a non-negative stratum of every size).** If the antisymmetric part of U is zero, then GM₂ ≥ 0. Equality holds exactly when W = 0 and S is an orthogonal projector.

*Proof.* If U is symmetric, then U = −S, and the ratio is det(I + S²) / (det(I + WWᵀ)^½ det(I + S)). Here det(I + WWᵀ) ≥ 1. Each eigenvalue s of S is in [0, 1], so 1 + s² ≤ 1 + s, with equality only at s = 0 or s = 1. ∎

The paper's special case Γ_AA = Γ_BB = 0 (`main.tex:114` onward) is the subcase X = 0, W = 0. At equality, W = 0 makes the B marginal maximally mixed, and S a projector makes each B direction either perfectly correlated with A or uncorrelated with A, hence paired with C. So B's Majorana operators pair up with A or with C. That is the Majorana-pairing structure of Theorem C, on B's side.

**Proposition D (positive at high noise).** For any Γ, GM₂ of the depolarized marginal tΓ is (t²/2)‖Y‖²_F + O(t³) as t → 0. So every Gaussian state whose A and B are correlated (Y ≠ 0) has GM₂ > 0 once enough noise is added.

*Proof.* In Theorem A with tΓ, U = tW − t²YᵀY + O(t³). Then log det(I + UUᵀ) = t²‖W‖²_F + O(t³), log det(I + t²WWᵀ)^½ = (t²/2)‖W‖²_F + O(t⁴), and log |det(I − U)| = −tr U − ½ tr U² + O(t³) = t²‖Y‖²_F + (t²/2)‖W‖²_F + O(t³), because tr W = 0 and −tr W² = ‖W‖²_F. So log R = −t²‖Y‖²_F + O(t³). ∎ Checked against Theorem A on 200 random contractions at t ≤ 0.01: largest relative error 1.8·10⁻⁴ (`checks/smallt.log`).

**Theorem C (the Clifford ∩ Gaussian zero set).** Every pure fermionic Gaussian state that is also a stabilizer state has GM₂ = 0 in every tripartition. These are the Majorana-pairing states: every covariance entry is 0 or ±1.

*Proof.* A Majorana-pairing state is fixed by a perfect matching of the Majorana operators. Each pair lies inside one party or joins two parties. Let n_AB, n_BC and n_CA count the pairs between parties. Each party has an even number of Majorana operators, so these three counts have the same parity. Local Gaussian unitaries may regroup a party's Majorana operators into modes in any way. If the counts are even, the pairs group into local modes and bipartite Bell pairs. If they are odd, one triangle (one AB, one BC and one CA pair, one mode per party) is left over. So the state is a tensor product of local pieces, bipartite pieces and triangles. GM₂ is additive under tensor products (the covariance is a direct sum of blocks, and the determinant of Theorem A factorizes over such blocks) and zero on local and bipartite pieces. On the triangle it is zero exactly: Z = 1/8 and every purity is 1/2 (`checks/exact_obstruction.log`, the even triangle equals local-Hadamard GHZ). ∎

*Status.* This is the fermionic form of a known result: the stabilizer collapse (Eriksson; the Bravyi-Fattal-Gottesman normal form). The regrouping argument is mine. It is needed only where a party's modes are not contiguous in a Jordan-Wigner order. For contiguous parties the qubit stabilizer result applies directly.

**A second proof of the qubit stabilizer collapse (known result, different method).** In Pauli coordinates, Z = 4^(−(n_A+n_B)) ‖C Cᵀ‖²_F with C_ab = ⟨P_a ⊗ P_b ⊗ I⟩. For a stabilizer state, C is a ±1 indicator of the subgroup G_AB of stabilizers acting trivially on C. The sign of C_a₁b C_a₂b does not depend on b. So ‖C Cᵀ‖²_F = |G_AB| |G_A| |G_B|, which equals the product of the three unnormalized purities. This uses only the group structure of the Bell-sampling support, the family-2 object. It is the Pauli form of the realignment bridge Z = Tr[(R R†)²] that the Dec 20 audit credits to Berthière and Gaudin.

## 3. Local check at the zero set (script checks, not proofs)

At three Majorana-pairing states in (2,2,2) (two triangles; one triangle, an AB Bell pair and a local C pair; three bipartite Bell pairs), GM₂ is 0 and its gradient along the 66-parameter Gaussian manifold is 0 (below 3·10⁻¹³). The Hessian has no negative eigenvalue (smallest 0, largest 2.0). A product control has an identically zero Hessian (`checks/hess2.log`). So GM₂ does not go negative near these points to second order.

## 4. Evidence for the general statement (script checks, not proofs)

- **All covariances, parties up to five modes.** I adversarially minimized GM₂ over all antisymmetric contractions, using Theorem A's evaluator (L-BFGS, random restarts), for (m_A, m_B) = (1,1), (2,1), (2,2), (3,2), (3,3), (4,4) and (5,5), with C of any size. Over 280 restarts the least value reached is 8.3·10⁻¹⁴, and none is negative (`checks/advdet2_*.log`, `checks/advdet_*_11.json`).
- **State vectors, (2,2,2).** The same search with my state-vector evaluator, which does not use the paper's formula, over 80 restarts in both parity sectors: the least value is 10⁻¹⁰, and none is negative (`checks/adv2_a.log`, `checks/adv2_b.log`).
- **A slice.** On a random two-dimensional slice through the two-triangle state, GM₂ is a bowl with minimum 2.2·10⁻¹⁶ at that state (`figures/gm2_gaussian_nonnegativity.svg`).

**Conjecture E (the open obligation).** For every real antisymmetric contraction Γ on R^(2m_A) ⊕ R^(2m_B):

  det(I + UUᵀ)² ≤ det(I + WWᵀ) · det(I − U)².

Equivalently, GM₂ ≥ 0 for every pure fermionic Gaussian state in every tripartition. I expect equality exactly on local-unitary products of bipartite pieces and Majorana triangles. Status: open in general as far as checked. Proved: when any party's marginal is maximally mixed (Theorem G), on the stratum of Proposition B, and at high noise (Proposition D). The paper's Theorem 4 covers the case where one party has one mode (not rerun here; the fermionic dossier finds it supported by adversarial search, not yet fully proved).

**Lemma F (proved here).** For every real square matrix M whose symmetric part P satisfies 0 ⪯ P ⪯ I, with antisymmetric part A:

  det(I + MMᵀ) ≤ det(I + A) · det(I + M).

*Proof.* Put B = I + A.
1. Conjugating [[I, M], [−Mᵀ, I]] by the block Hadamard matrix gives [[B, −P], [P, Bᵀ]]. So det(I + MMᵀ) = det(B) · det(Bᵀ + P B⁻¹ P), by the Schur complement over B. Since det(I + M) = det(B + P), the lemma says det(Bᵀ + P B⁻¹ P) ≤ det(B + P).
2. Write P = V D Vᵀ, where V has orthonormal columns spanning the range of P and D = diag(p₁, …, p_k) has entries in (0, 1]. Put G = Vᵀ B⁻¹ V. Sylvester's identity gives det(Bᵀ + P B⁻¹ P) = det(B) det(I + D G D Gᵀ) and det(B + P) = det(B) det(I + D G). With N = D^½ G D^½, these are det(B) det(I + NNᵀ) and det(B) det(I + N).
3. The key fact: 2B⁻¹ − I = (I + A)⁻¹(I − A) is orthogonal (the Cayley transform of A). So 2G − I, a compression of an orthogonal matrix, has norm at most 1. This gives GGᵀ ⪯ sym(G) and ‖G‖ ≤ 1.
4. Since D ⪯ I: NNᵀ = D^½ G D Gᵀ D^½ ⪯ D^½ G Gᵀ D^½ ⪯ D^½ sym(G) D^½ = sym(N). Also ‖N‖ ≤ 1, so the eigenvalues x of NNᵀ lie in [0, 1].
5. det(I + N)² = det(I + 2 sym(N) + NNᵀ) ≥ det(I + 3NNᵀ) ≥ det(I + NNᵀ)², because 1 + 3x ≥ (1 + x)² on [0, 1]. Both determinants are positive, so det(I + NNᵀ) ≤ det(I + N). ∎

Equality needs sym(N) = NNᵀ with NNᵀ an orthogonal projector. Every step is also checked numerically on 400 random cases of sizes 2 to 8: identities to 3·10⁻¹⁴, and no inequality violated (`checks/lemmaF_proof_check.log`). An adversarial search of the lemma itself up to size 10 found no violation (`checks/lemmaF.log`).

**Theorem G (proved here, given the paper's Theorem 1).** If any one party's marginal is maximally mixed, then GM₂ ≥ 0, in every mode tripartition.

*Proof.* GM₂ does not change when the three parties are permuted. The fermionic dossier gives a one-line proof on fixed-parity sectors (`fermion/DOSSIER.md`). For the determinant formula it is checked numerically: the largest spread over all six orderings is 1.9·10⁻¹⁴ on 60 random pure Gaussian states (`checks/lemmaF_proof_check.log`). So call the maximally mixed party A; then Γ_AA = 0. In Theorem A, U = W − YᵀY. Put M = −U, so that P = YᵀY with 0 ⪯ P ⪯ I, and A = −W. Since det(I − W) = det(I + WWᵀ)^½ for antisymmetric W, the ratio equals det(I + MMᵀ) / (det(I + A) det(I + M)), which is at most 1 by Lemma F. ∎

This widens the paper's own special case, where both A and B are maximally mixed (Γ_AA = Γ_BB = 0), to any one party, with no condition on the mode numbers.

**What a general proof must use.** Lemma F's route does not extend as it stands. When Γ_AA ≠ 0, Theorem A's ratio can exceed 1 if W = Γ_BB is decoupled from (X, Y): the largest log R found is 0.238, with ‖[X Y]‖ ≤ 1 but the full block matrix of norm 2.27, so not a covariance. For every true contraction Γ the same search finds none above zero (`checks/coupling_check.log`). So a proof of Conjecture E must use the contraction link between Γ_BB and the A-side blocks. Lemma F's case, Γ_AA = 0, is exactly the case where no link is needed.

## 5. Sharp converse: each supplied premise is needed (exact rational checks)

- **Parity superselection.** Read as plain qubit states, generalized GHZ states violate non-negativity. For (3/5)|000⟩ + (4/5)|111⟩: Z = 72097/390625, every purity is 337/625, and the ratio is 45060625/38272753 > 1, so GM₂ < 0. With weights 4/5 and 1/5 the ratio is 6425/4913 (`checks/exact_obstruction.log`). These states superpose fermion parities, so they are not fermionic states. Non-negativity is therefore not a property of the multi-entropy alone.
- **Gaussianity.** The paper's even-parity (2,1,1) witness has ratio 16807/15979 > 1 (paper 03, Theorem 5a, `main.tex:81`). Every pure definite-parity state of three modes is Gaussian, so the smallest non-Gaussian witness needs four modes.
- **Controls.** The single-particle W state gives exactly 81/125 (GM₂ > 0), and the even Majorana triangle gives exactly 1 (GM₂ = 0).

## 6. Priority, as far as checked

| Item | Status | Basis |
|---|---|---|
| GM₂ = 0 on stabilizer states (Theorem C, qubit form) | known | Eriksson, Zenodo 10.5281/zenodo.25405040 (17 Dec 2026); Bravyi-Fattal-Gottesman normal form (2006); conjectured in arXiv 2607.06050 |
| Theorem C for non-contiguous fermionic parties | known kind | regrouping argument here |
| Pauli-realignment proof of the stabilizer collapse | known result, different method | here |
| Theorem A (reduction to a 2m_B-dimensional determinant) | not found in the works checked; known kind (Schur complements of Gaussian determinants) | searched arXiv 2612.23129, 2610.26814 and the Dec 20 audit's list |
| Proposition B | not found in the works checked | as above |
| Proposition D | not found in the works checked; an elementary expansion | as above |
| Lemma F and Theorem G | not found in the works checked | Liu, Zhang, Ohyama, Kusuki and Ryu (arXiv 2410.08284, Oct 2024) define the same quantity (their κ), compute it for free fermions by a covariance method and conjecture κ ≥ ((c + c̄)/8) ln 2 for (2+1)-dimensional topological ground states; they make no general positivity claim |
| Conjecture E | open as far as checked | arXiv 2410.08284 conjectures a positive bound only for topological ground states; arXiv 2612.23129 makes no such claim; OpenAlex and alphaXiv searches on "genuine multi-entropy", "Markov gap", "reflected entropy" with "stabilizer" or "Gaussian" found no proof |

Convention. GM₂ here is the paper's: the ordinary four-replica contraction, equal to the Liu et al. κ. Tasuki (arXiv 2611.34715 v2, 14 Dec 2026) cites an unpublished paper that proposes a graded fermionic contraction restoring additivity; that convention may differ from this one (fermionic dossier, §4).

Agreement between research lanes is not counted as evidence here. The new atlas (`4a2d84ce2` on `claude/obelisk-visual-atlas-20270101`) reports shared dependencies between every pair of its 43 lanes. Every check above is my own code or a primary paper.

## 7. The Obelisk algorithm reading (section 4.1 of `algorithm-20261223/ALGORITHM.md` on `claude/obelisk-algorithm-walkthrough`, lines 1283-1336; my reading)

- **Step 0, ground.** This is a quantum-information question. The 32 words, D1 to D7 and F1 to F22 give no reading of it beyond the protocol, and none of their words is used. All notation here is adjacent language, and no new `.obl` primitive is introduced. D7 applies in its own words: "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." Gaussianity and parity superselection are such additional model assumptions, and they are declared.
- **Step 1, formulate.** X is the pure fermionic Gaussian states of a tripartition (equivalently, antisymmetric contractions Γ). S is Γ. T is the sign of GM₂. 𝒜 is local Gaussian unitaries and tensor products. C is not priced.
- **Step 2, strip.** Both premises are load-bearing. Removing either admits a case with GM₂ < 0, named in section 5.
- **Steps 3 and 4, test and force.** Is GM₂ ≥ 0? Is, when any party's marginal is maximally mixed (Theorem G), on Proposition B's stratum, at high noise (Proposition D), and with one party of one mode (paper 03, not rerun). Unknown in general, with the work bound stated in section 4: 360 restarts, parties of up to five modes. No collision has been found.
- **Step 7, composition.** GM₂ is additive under tensor products, so the answer survives composition of blocks.
- **Step 9, outcome.** *Reduce*: Theorem A turns a determinant of size 4(m_A + m_B) into one of size 2m_B. *Unify*: the zero set contains the Clifford ∩ Gaussian class, tying the stabilizer family to the fermionic family.
- **Dec 21 foundations.** The Dec 21 Portfolio puts "Fisher transition, Majorana compression and constrained operator recovery" at the center of the longer program (`4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md:350`). This result is in the Majorana line. The recovered Dec 21 Atlas gradebook files (`5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip`, both Atlas files) do not mention the three manuscripts.

## 8. Evidence roles

| Item | Written proof | Our script check | Lean | Native `.obl` |
|---|---|---|---|---|
| Paper 03, Theorem 1 (determinant) | paper's sketch; the Dec 20 audit finds the bridge incomplete | yes: matches state vectors to 2.7·10⁻¹⁵ on 150 states | reported by the source, not rebuilt | none |
| Theorem A | mine, above | yes: 1,600 contractions | none | none |
| Proposition B | mine, above | implied by the Theorem A checks | none | none |
| Proposition D | mine, above | yes: 200 contractions | none | none |
| Theorem C | mine (regrouping) plus known results | exact triangle value; Hessian checks | none | none |
| Local check at the zero set | none | yes (finite differences) | none | none |
| Conjecture E | none | 360 adversarial restarts, no counterexample | none | none |
| Lemma F | mine, above | every step checked on 400 random cases; adversarial search to size 10 | none | none |
| Theorem G | mine, above (given the paper's Theorem 1) | party symmetry checked on 60 states | none | none |
| Obstructions | exact arithmetic | yes (`fractions.Fraction`) | none | none |

## 9. Replay

From `checks/`, with `OMP_NUM_THREADS=1`: `python3 detform.py` (Theorem 1 against state vectors), `python3 ureduce.py` (Theorem A), `python3 exact_obstruction.py` (section 5), `python3 hess2.py` (section 3), `python3 advdet.py MA MB RESTARTS 11` and `python3 adv2.py 6 2,2,2 20 SEED` (section 4), `python3 slice_fig.py` (the figure; needs matplotlib). The scripts use numpy and scipy. They are my own code and run nothing from the collection.
