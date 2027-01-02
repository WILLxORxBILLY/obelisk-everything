# Fermionic multi-entropy: GM₂ ≥ 0, and exactly when GM₂ = 0, when any party is maximally mixed

Agent-written, 2027-01-01 (UTC), for a request whose text is item 10 of the coordinating lane's agent-written dispatch note (`e45d68db6:new/joint-acquisition-frontier/NEXT-TEN-RESTORED-FRONTIERS-20270101.md:41-43`, 21:12 UTC), relayed into this session as a user message (corrected after reader R60, finding R60-06): "Then actually pursue ONE stronger cross-manuscript generalization or sharp converse whose proof uses material from at least two previously separate result families."

**Corrected after an independent referee's audit** (`audit-X1/X1.jsonl`: 3 high, 6 medium and 13 low findings, 11 confirmations; its scripts are in `audit-X1/mine/`). The main corrections:
- The earlier "Theorem A" is the paper's own Schur formula, restated.
- The three-party stabilizer result is credited to Akella, Gadde and Pandey.
- The Dec 21 Atlas did grade this family, contrary to an earlier line here.
- The link to the Bell-rigidity paper was nominal and is withdrawn.
- Parity superselection is implied by Gaussianity, so it is not a separate premise.

The proofs of Lemma F, Theorem G, Propositions B and D, and Theorem C all survived the audit.

**Added after the first audit, then audited** (audit X2, `audit-X2/X2.jsonl`: 2 medium and 7 low findings, 7 confirmations; scripts in `audit-X2/x2/`): Theorem H, the exact zero set on the strata where GM₂ ≥ 0 is proved, and Proposition D′, the written proof that the weak-correlation quadratic form is positive. Both proofs survived. The fixes are to how the checks are read and to the credit lines.

**Added 2027-01-02: paper 03's Theorem 1 is proved** (`THEOREM-1-PROOF.md`; the visual atlas session proved it independently 106 seconds earlier, `visual-atlas/GAUSSIAN.md` at `e99629536`, where Theorems G and H are also re-proved). Every result here that was stated "given the paper's Theorem 1" now holds unconditionally, under the conventions stated there: party-grouped Jordan–Wigner order, either parity, any order of the parties, and the fermionic convention for parties whose modes are not consecutive, which is paper 03's own (`main.tex:89`, `main.tex:124`). Audit X3 (`audit-X3/`) found no mathematical error in the proof and confirmed that Theorems G and H and Propositions B, D, D′ and H′ now hold unconditionally (finding X3-14); the sharp general-W constant of Proposition H′ is still open; peer lanes have since proved a floor of 3/16 for every W (Proposition H′ below).

Pins use the form `commit:path:line`. `d92abba42` holds the Dec 19 paper packages; the same files are on this branch under `4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/`.

## 1. The families and the question

**Family 1, fermionic multi-entropy.** This is Dec 19 paper 03 (register entries C007 to C009 at `2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md`), graded in the Dec 21 Atlas as B71, B65, A75 and B60 (section 7).
- *Definitions.* For a pure state on parties A, B, C, let Z be the four-replica contraction with g_A = (12)(34), g_B = (13)(24), g_C = e, and let E_X = Tr ρ_X². Then GM₂ = −½ log(Z / (E_A E_B E_C)).
- *Theorem 1* (`d92abba42:.../paper-03-fermionic-multi-entropy/main.tex:40-50`) gives Z for any pure fermionic Gaussian state as a determinant. Its second display (`main.tex:46-49`) gives the ratio Z / (E_A E_B E_C) after eliminating A by a Schur complement. Both are proved in full in `THEOREM-1-PROOF.md` (2027-01-02).
- *Theorem 4* (`main.tex:70-76`) claims 0 ≤ GM₂ ≤ ½ log(125/81) when one party has one mode. The Dec 20 frontier audit finds the reduction's proof incomplete (`4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/M12.md:14`), though the claim is numerically supported. Theorem M below gives a written proof of its reduction step, so the one-mode claim now rests on the (1,1,2) case alone.

**Family 2, stabilizer multi-entropy (the Clifford side).** For tripartite stabilizer states GM₂ = 0.
- It follows from the Bravyi-Fattal-Gottesman normal form (2006).
- Akella, Gadde and Pandey proved it explicitly by counting stabilizer subgroups (arXiv 2601.16258, January 2026, §V, Eqs. 32 and 45).
- Eriksson extends the n = 2 factorization to every number of parties and every prime dimension (Zenodo, doi 10.5281/zenodo.25405040, 17 December 2026, a deposit that is not peer-reviewed).
- The collapse for four or more parties was conjectured by Akella, Iizuka and Miyata (arXiv 2607.06050).
- The Dec 21 Atlas graded an all-party factorization as A81, with independent review still pending.

**What is not used.** No result of the Bell-rigidity paper (paper 07; Haug, arXiv 2609.27128) is used in any proof below. An earlier version of this file called that family "family 2"; that link was nominal (referee finding X1-07).

**The question.** Is GM₂ ≥ 0 for every pure fermionic Gaussian state in every tripartition?
- The Dec 20 frontier audit posed it: "Test whether that value is an upper bound and whether nonnegativity survives." (`frontier-audit-20261220/field/M12.md:16`)
- The Dec 21 Atlas claims the case where some pair of parties has Majorana cross-covariance of rank at most 2, by a review argument whose proof text is not recovered. It records the general case as open: "The unrestricted sharp bound at arbitrary cross-covariance rank remains open. The source's trace argument requires an additional inequality that has yet to be established." (`5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md:78`)
- *Outside the collection.* Liu, Zhang, Ohyama, Kusuki and Ryu define the same invariant (their κ, Eq. 16) and compute it for free fermions by a covariance method (App. C). They conjecture κ ≥ ((c + c̄)/8) ln 2 only for (2+1)-dimensional topological ground states (arXiv 2410.08284, Oct 2024). Iizuka, Miyata and Nishida note GM₂ = ½ h₂,₂ and that the Rényi Markov gap can be negative in general (arXiv 2507.15262). Yang, Falstin and Dai make no positivity claim for h₂,₂ (arXiv 2612.23129).
- No general proof was found anywhere.

## 2. What is proved here (written proofs, mine)

**Setting.** Write the Majorana covariance of the AB marginal as Γ = [[X, Y], [−Yᵀ, W]], with X = Γ_AA, Y = Γ_AB and W = Γ_BB. Every real antisymmetric Γ with ‖Γ‖ ≤ 1 is such a marginal, because it has a Gaussian purification on C.

**The paper's Schur form, in one variable (a restatement, with two new identities).** Let K = Yᵀ(I − X)⁻¹Y and U = W − K. Paper 03's second display (`main.tex:46-49`) can be rewritten as

  Z / (E_A E_B E_C) = det(I + UUᵀ) / ( det(I + WWᵀ)^½ · det(I − U) ).

With the paper's sign convention, its K is the transpose of this K, and its numerator equals det(I + UUᵀ) by one determinant identity.

New here:
- U + Uᵀ = −2S, with S = Yᵀ(I + XᵀX)⁻¹Y, because the symmetric part of (I − X)⁻¹ is (I − X²)⁻¹ = (I + XᵀX)⁻¹.
- 0 ⪯ S ⪯ YᵀY. (That ‖U‖ ≤ 1, and so S ⪯ I, is already in paper 03's Lean package: `lean/GeneralBounds.lean:17-22`, with the lemmas `inv_skew_contraction_psd` and `schur_block_contraction` at lines 63-120; reported there, not rebuilt here. Finding X2-02.)
- det(I − U) ≥ det(I + S) ≥ 1, by the Ostrowski-Taussky inequality, so the ratio is continuous on the whole closed contraction ball.

*Status:* written proof. Theorem 1 itself is now proved (`THEOREM-1-PROOF.md`); before that it was only checked numerically:
- against my state-vector contraction, a different route (largest difference in GM₂ 2.7·10⁻¹⁵ over 150 random states in six partitions, `checks/detform.log`);
- against the restatement above (1,600 contractions, `checks/ureduce.log`);
- by the referee, on ground states of random quadratic Hamiltonians and on parties that are not contiguous (finding X1-23).

**Lemma F (proved).** For every real square matrix M whose symmetric part P satisfies 0 ⪯ P ⪯ I, with antisymmetric part A:

  det(I + MMᵀ) ≤ det(I + A) · det(I + M).

*Proof.* Put B = I + A.
1. Conjugating [[I, M], [−Mᵀ, I]] by the block Hadamard matrix gives [[B, −P], [P, Bᵀ]]. So det(I + MMᵀ) = det(B) · det(Bᵀ + P B⁻¹ P), by the Schur complement over B. Since det(I + M) = det(B + P), the lemma says det(Bᵀ + P B⁻¹ P) ≤ det(B + P).
2. Write P = V D Vᵀ, where V has orthonormal columns spanning the range of P and D = diag(p₁, …, p_k) with entries in (0, 1]. Put G = Vᵀ B⁻¹ V. Sylvester's identity gives det(Bᵀ + P B⁻¹ P) = det(B) det(I + D G D Gᵀ) and det(B + P) = det(B) det(I + D G). With N = D^½ G D^½ these are det(B) det(I + NNᵀ) and det(B) det(I + N).
3. The key fact: 2B⁻¹ − I = (I + A)⁻¹(I − A) is orthogonal (the Cayley transform of A). So 2G − I, a compression of an orthogonal matrix, has norm at most 1. This gives GGᵀ ⪯ sym(G) and ‖G‖ ≤ 1.
4. Since D ⪯ I: NNᵀ = D^½ G D Gᵀ D^½ ⪯ D^½ G Gᵀ D^½ ⪯ D^½ sym(G) D^½ = sym(N). Also ‖N‖ ≤ 1, so the eigenvalues x of NNᵀ lie in [0, 1].
5. det(I + N)² = det(I + 2 sym(N) + NNᵀ) ≥ det(I + 3NNᵀ) ≥ det(I + NNᵀ)², because 1 + 3x ≥ (1 + x)² on [0, 1]. Both determinants are positive, so det(I + NNᵀ) ≤ det(I + N). ∎

Equality needs sym(N) = NNᵀ with NNᵀ an orthogonal projector. The checks:
- every step numerically, on 400 random cases of sizes 2 to 8 (`checks/lemmaF_proof_check.log`);
- an adversarial search of the lemma itself up to size 10 (`checks/lemmaF.log`);
- the referee's re-derivation by hand and its 3,000 independent cases, with no counterexample (finding X1-26).

**Theorem G (proved).** If any one party's marginal is maximally mixed, then GM₂ ≥ 0, in every mode tripartition.

*Proof.* GM₂ does not change when the three parties are permuted, as two facts show:
- The qubit multi-entropy is symmetric in its three parties, and on fixed-parity sectors the Jordan-Wigner reordering sign is a product of local phases (`fermion/DOSSIER.md`; the referee verified the identity, finding X1-27).
- For the determinant itself there is a one-line exact proof of the A ↔ B symmetry: conjugating the paper's matrix Q = I − (σ_z ⊗ Π_A + σ_x ⊗ Π_B)(I₂ ⊗ Γ) by H ⊗ I, with H = (σ_x + σ_z)/√2, swaps Π_A and Π_B and fixes I₂ ⊗ Γ (finding X1-21). As a numerical control, the largest spread over all six orderings is 1.9·10⁻¹⁴ on 60 random pure Gaussian states (`checks/lemmaF_proof_check.log`).

So call the maximally mixed party A; then X = Γ_AA = 0. In the formula above U = W − YᵀY. Put M = −U, so that P = YᵀY with 0 ⪯ P ⪯ I, and A = −W. Since det(I − W) = det(I + WWᵀ)^½ for antisymmetric W, the ratio equals det(I + MMᵀ) / (det(I + A) det(I + M)), which is at most 1 by Lemma F. ∎

This widens the paper's special case, where both A and B are maximally mixed (Γ_AA = Γ_BB = 0, `main.tex:118-122`), to any one party, with no condition on the mode numbers.

**Proposition B (a non-negative stratum of every size).** If the antisymmetric part of U is zero, then GM₂ ≥ 0. Equality holds exactly when W = 0 and S is an orthogonal projector.

*Proof.* Then U = −S, and the ratio is det(I + S²) / (det(I + WWᵀ)^½ det(I + S)). Here det(I + WWᵀ) ≥ 1, and each eigenvalue s of S lies in [0, 1], so 1 + s² ≤ 1 + s, with equality only at s = 0 or s = 1. ∎

The referee checked the proof and the equality case on 2,933 contractions (finding X1-24).

**Theorem H (the exact zero set on the proved strata).** Call a pure fermionic Gaussian state *two-party decomposable* if, after a local orthogonal change of Majorana basis in each party, its covariance is a direct sum of blocks that each involve at most two parties. Equivalently, without a choice of basis (the referee's proof, finding X2-04): the cross blocks of the full covariance satisfy Γ_ABᵀΓ_AC = Γ_ABΓ_BC = Γ_ACΓ_BCᵀ = 0. A block with an odd share always contains an exact cross-party Majorana pair, so odd shares occur only through such pairs. Liu et al. ask for exactly this (arXiv 2410.08284, §V): "Finding structure theorems – or lack thereof – for κ_n and related quantities remains an intriguing direction to explore." For the von Neumann Markov gap, the structure theorem they cite (Zou et al., 2021) says it vanishes exactly on sums of triangle states. Two-party-decomposable Gaussian states are the Majorana-level triangle states. Then:
- *(a)* If A's marginal is maximally mixed (X = 0), GM₂ = 0 exactly when Y is a partial isometry: every singular value of Y is 0 or 1, that is, P = YᵀY is an orthogonal projector. Then WP = 0 holds automatically, because YᵀY + WᵀW ⪯ I for any contraction (finding X2-03).
- *(b)* On Proposition B's stratum (U symmetric), GM₂ = 0 exactly when W = 0 and S is an orthogonal projector.
- In both cases, GM₂ = 0 exactly when the state is two-party decomposable; otherwise GM₂ > 0.
- By party symmetry, (a) applies to whichever party is maximally mixed.

*Proof of (a).* In Theorem G's proof, R = det(I + NNᵀ) / det(I + N), with N = D^½ G D^½, by steps 1 and 2 of Lemma F. So GM₂ = 0 exactly when step 5 holds with equality. That needs two things:
1. *Step 5's equalities.* First, sym(N) = NNᵀ, because for matrices S₁ ⪰ S₂ ≻ 0, det S₁ = det S₂ forces S₁ = S₂. Second, every eigenvalue x of NNᵀ satisfies 1 + 3x = (1 + x)², so NNᵀ is an orthogonal projector Π.
2. *N = Π.* Write N = Π + J, with J antisymmetric. Then NNᵀ = Π gives JΠ − ΠJ = J². In blocks along range(Π) and ker(Π), the first diagonal block reads J₁₁² = J₁₂J₁₂ᵀ. The left side is ⪯ 0 and the right side is ⪰ 0, so J₁₁ = J₁₂ = 0, and then J₂₂² = 0. So J = 0.
3. *Step 4 holds with equality.* So (I − D)^½ Gᵀ D^½ = 0: every column of G at an index with p_i < 1 is zero. But each diagonal entry of G is positive, because sym(G) = Vᵀ(I + AᵀA)⁻¹V ≻ 0. So D = I: P is a projector.
4. *A vanishes on range(P).* Now G = N = Π is a positive definite projector, so G = I. So Vᵀ(I + AᵀA)⁻¹V = I, which forces AV = 0. That is, W vanishes on range(P).
5. *Conversely,* if P is a projector and WP = 0, then G = I and N = I, so R = 2ᵏ / 2ᵏ = 1. ∎

*Proof of (b).* Proposition B's ratio equals 1 exactly when det(I + WWᵀ) = 1 and every eigenvalue of S is 0 or 1. ∎

*Structure.* In case (a):
1. *Y is a partial isometry.* Let Π_B = YᵀY and Π_A = YYᵀ.
2. *A pure block splits off.* The block on range(Π_A) ⊕ range(Π_B) has covariance [[0, Y₁], [−Y₁ᵀ, 0]] with Y₁ orthogonal, so its square is −I. Rows of the pure covariance have norm 1, so this block is decoupled from everything else.
3. *The rest is a product.* What remains has A–B cross covariance 0 (Y = YΠ_B) and A covariance 0. So the rows of the remaining A Majoranas have all their weight in C, and they split off a block with part of C. The remainder is a block on B and C.

So the covariance is the direct sum of an A–B block, an A–C block and a B–C block. Case (b) is the same argument, with Y mapping range(S) isometrically into ker(X).

*Conversely, every two-party-decomposable state has GM₂ = 0* (this needs neither stratum). After the local change of basis, X, Y, W, K and U are all block diagonal, so the ratio is a product over blocks. Each block contributes exactly 1:
- *A block seen in only one party's marginal.* The B part of a B–C block has Y = 0 and U = W, so its ratio is det(I + WWᵀ) / (det(I + WWᵀ)^½ det(I − W)) = 1. The A part of an A–C block does not enter the formula at all.
- *A pure A–B block.* Purity gives YᵀY = I + W² and XY = −YW. So (I − X)⁻¹Y = Y(I + W)⁻¹, K = (I + W²)(I + W)⁻¹ and U = −(I − W)(I + W)⁻¹, which is orthogonal. Then det(I + UUᵀ) = 2ⁿ, det(I − U) = 2ⁿ / det(I + W) and det(I + WWᵀ)^½ = det(I + W), so the ratio is 1. This holds whatever the parity of each party's share of the block, so the closed Majorana ring is covered, and so is any set of exact cross pairs combined with two-mode blocks on whole modes. For blocks on whole modes alone the converse was already known, from additivity and the vanishing on two-party states (arXiv 2410.08284, §V); the new part is the Majorana-split blocks (finding X2-09).

The (1,1,1) case agrees. The fermion dossier's exact classification finds the zeros to be the biseparable states and the equal-weight dimer (the closed three-site Majorana ring). These are exactly the two-party-decomposable (1,1,1) states: the ring is three cross-party Majorana pairs.

Checks (`checks/zeroset.log`):
- *State vectors,* which do not use Theorem 1: on 36 zero-set cases of (a) and 16 of (b), |GM₂| ≤ 2.9·10⁻¹⁵; on 36 generic cases of (a), GM₂ ≥ 0.029.
- *Decomposable states, by state vectors:* 20 random two-party-decomposable (2,2,2) states, with odd and even shares and random local rotations, give |GM₂| ≤ 1.7·10⁻¹⁵.
- *A control inside stratum (a), where Theorem H(a) is proved:* constrained minimization with parties up to three modes gave least GM₂ 0.0011, 0.0042 and 0.0146 at residual δ ≥ 0.05, 0.1 and 0.2, where δ = ‖P − P²‖_F + ‖WP‖_F. The apparent 0.4·δ² law is an effect of the ‖WP‖ term, which can be of order √ε. Along the plain singular-value direction, GM₂ ≈ ‖P − P²‖/4, which is linear (finding X2-01). This control does not test Conjecture E\* off the strata; the referee's global search, in section 4, does.
- *Figure:* `figures/gm2_zero_set.svg`. Left: 600 random states with A maximally mixed, with GM₂ plotted against the singular-value defect ‖P − P²‖_F, which is 0 exactly on the zero set. Every point lies above the line ‖P − P²‖/4 (Proposition H′). Right: GM₂ / Q(Y) → 1 along 40 random rays (Proposition D′).

**Proposition H′ (how fast GM₂ grows off the zero set, with A maximally mixed).**
- *Proved when B is maximally mixed too* (paper 03's special case, X = W = 0): GM₂ ≥ ‖P − P²‖_F / 4, and the constant 1/4 is sharp.
- *Proof.* Here GM₂ = ½ Σ ln((1 + p)/(1 + p²)) over the eigenvalues p of P (Proposition B with W = 0). Put g(p) = ln(1 + p) − ln(1 + p²) − p(1 − p)/2. Then g(0) = g(1) = 0, and g′(p) = (p − 1)(2p³ + 3p² + 2p − 1) / (2(1 + p)(1 + p²)). The cubic factor increases and changes sign once in (0, 1), so g first rises and then falls, and g ≥ 0 on [0, 1]. Summing over eigenvalues gives GM₂ ≥ Σ p(1 − p)/4 ≥ ‖P − P²‖_F / 4. Near p = 1 both sides are (1 − p)/4 to first order, so 1/4 is sharp. ∎
- *Observed for general W:* constrained minimization of GM₂ / ‖P − P²‖_F converged to 0.2500 in all six partitions up to (3,2), with 72 restarts (`checks/zeroset_linear.log`). So the same floor appears to hold whenever A is maximally mixed.
- *Extended by two peer lanes (not rechecked here):* when W commutes with P (and X = 0), the master-unification lane proves the sharp matrix bound G ≥ tr(P − P²)/4 ≥ ‖P − P²‖_F / 4, with both constants best possible, and uses `THEOREM-1-PROOF.md` to turn it into a statement about GM₂ (`research/master-unification-d92abba-7f31`, `new/master-unification/recorder/history/Marginal.md` and `recorder/late/README.md`, at `b61464d7e`; reader R68, records R68-02 to R68-05). That lane notes that the coordinating lane's stability note reaches the same commuting bound independently, on a larger domain. For every admissible W, the coordinating lane's notes prove the floor GM₂ ≥ (3/16) Tr(P − P²), and the sharp 1/4 on direct sums of blocks of size at most two, commuting or not (`1aa2273bc:new/joint-acquisition-frontier/FERMIONIC-DEFECT-STABILITY-II-20270102.md`; reader R69, records R69-05 and R69-07). Reader R69 followed the universal 1/16 and 3/16 arguments step by step; it did not recheck the sharp cases (commuting, rank-one, two-dimensional) or the note's exact certificate for the 2 × 2 case (audit N23, finding N23-05). Audit X5 then rechecked the two-dimensional theorem, which the pairing reduction below relies on: its hypotheses (P ⪰ 0, W antisymmetric, P + WᵀW ⪯ I) contain the admissible set here, its numerator, denominator and concavity step re-derive symbolically, both Bernstein tables reproduce exactly with every entry nonnegative, and an exact rational grid and 200,000 samples found no violation (finding X5-21; `audit-X5/`). The commuting and rank-one cases are still not rechecked here. So the sharp general constant lies between 3/16 and 1/4, and the observed value 0.2500 suggests 1/4.
- *Meaning:* this is the linear growth the referee found along the singular values (finding X2-01), with a proved floor in the special case.

**The sharp constant 1/4 for every W: partial results (Jan 2; conjectured, not proved; corrected and extended after audit X5).** With A maximally mixed, the admissible pairs are exactly P = YᵀY with 0 ⪯ P ⪯ I and W = EΘE, where E = (I − P)^½ and Θ is any antisymmetric contraction. This is the X = 0 case of the classical parametrization of norm-one block completions (Parrott 1978; Davis, Kahan and Weinberger, SIAM J. Numer. Anal. 19 (1982) 445–469), and it is the Hermitian Schur condition I − P + iW ⪰ 0 of Theorem M, step 2: if W = EΘE, this reads E(I + iΘ)E ⪰ 0; conversely, I − P + iW ⪰ 0 makes W vanish on the eigenvalue-1 eigenspace of P, and Θ = E⁺WE⁺ then has I + iΘ ⪰ 0, that is ‖Θ‖ ≤ 1 (audit X5, findings X5-01 and X5-02). For a pure state, Tr(P − P²) = ‖Γ_ABᵀΓ_AC‖²_F, the quantity of Theorem H's zero-set test, and it is the same for B and for C. So the conjecture reads GM₂ ≥ ¼‖Γ_ABᵀΓ_AC‖²_F.
- *Near pure AB: exact, and a local theorem.* With P = I − εQ and W = εW₁ (forced by W = EΘE; W₁ = Q^½ΘQ^½), GM₂ − ¼ Tr(P − P²) = (ε²/16)(3‖Q‖²_F + ‖W₁‖²_F) + O(ε³). Derivation: expand the coordinating lane's identity G = ½ log[det(I + N)/det(I + NNᵀ)] (see "Where the 3/16 proof loses" below). Here N = I + ε(W₁ − Q) + ε²(W₁² − ½(QW₁ + W₁Q)) + O(ε³), so log det(I + N) = n log 2 − (ε/2) Tr Q − (ε²/8)(‖Q‖²_F + 3‖W₁‖²_F) + O(ε³) and log det(I + NNᵀ) = n log 2 − ε Tr Q − (ε²/2)‖W₁‖²_F + O(ε³). Audit X5 confirmed the formula by series in n = 2 and 3, by exact rationals in n = 4 and 6, and at 60 digits up to n = 10 (X5-04). The expression is analytic in ε jointly with (Q, Θ) on the compact set ‖Q‖ = 1, ‖Θ‖ ≤ 1, so the remainder is uniform there, while 3‖Q‖²_F ≥ 3. **So in each dimension there is ε₀ > 0 such that GM₂ ≥ ¼ Tr(P − P²) for every admissible pair with ‖I − P‖ ≤ ε₀, whatever W is.** Both sides agree at first order for every Θ; W helps at second order.
- *Near P = 0, and near any projector, at first order.* With P = εQ, GM₂ = (ε/2) Tr[(I + WᵀW)⁻¹Q] + O(ε²). Since WᵀW ⪯ I − P, this is at least the target at first order, with equality only when W is isometric on the range of Q: the part of B that A sees is nearly pure (X5-06; an earlier version said "only when W is orthogonal", which was too narrow). Near any projector, P = diag(I − εa, εb) in its eigenbasis, audit X5 stated, and checked at 60 digits, GM₂ = ε[¼ Tr a + ½ Tr((I + TᵀT)⁻¹ diag b) + ¼ Tr(X(I + TᵀT)⁻¹Xᵀ)] + O(ε²), with T = Θ₂₂ and X = diag(√a)Θ₁₂ (checked at 60 digits to 2·10⁻¹⁶ on 40 cases, X5-07). So near every projector the ratio is at least 1 at first order, and it tends to 1 exactly on direct sums of the two regimes: a part where P → I (any W there) and a part where P → 0 with W isometric where P grows, with no coupling between them. (An earlier version said "exactly two regimes"; that did not follow and was false, X5-07.) At second order near projectors of every rank, the least value of (G − t)/t² found was 0.40, and 0.74 on a two-scale family. For orthogonal Θ near P = 0, the duality below turns the first bullet into an exact gap (ε²/16)(3‖Q‖²_F + ‖Q^½ΘQ^½‖²_F) + O(ε³) (X5-08), **so for orthogonal Θ the sharp bound also holds whenever ‖P‖ ≤ ε₀.**
- *Local theorem near every projector (proved here, Jan 2; corrected after audit X7).* **In each dimension there is δ > 0 such that GM₂ ≥ ¼ Tr(P − P²) for every admissible pair whose P has all its eigenvalues within δ of 0 or 1, whatever W is.** Proof. By orthogonal invariance take P diagonal. For each of the finitely many ways to split the coordinates into a group near 1 and a group near 0, write P = diag(I − εa, εb) with a, b ≥ 0 and max(a, b) = 1, so that (a, b, Θ) ranges over a compact set (take δ < ½, so the split is unambiguous; if P is a projector, then t = 0 = G, since N = P). (i) g = G − ¼ Tr(P − P²) is analytic in ε, with a remainder uniform on that set. W₁₂ carries a factor √ε, but P enters the Schur ratio without square roots, and G is even in W₁₂ (conjugation by diag(I, −I) commutes with P). So G, written as F(ε, s) with s the scale of W₁₂, is holomorphic near (0, 0) and even in s, hence a holomorphic function of (ε, s²), and g has no half powers. At the real base points the three determinants of the Schur ratio are at least 1, so continuity and compactness give a radius and a bound uniform over the parameter set, and Cauchy estimates give the uniform remainder (audit X7, X7-07, checked this at 50 digits with complex ε). (ii) The first-order coefficient is A′ = ¼ Tr(X(I + TᵀT)⁻¹Xᵀ) + ½ Tr([(I + TᵀT)⁻¹ − ½I] diag b) ≥ 0, with X = diag(√a)Θ₁₂ and T = Θ₂₂ (the formula of the previous bullet). Derivation: with P^½ = diag(√(I − εa), √ε√b) in N = P^½(I − W)⁻¹P^½, the block Schur complement of I − W gives R₁₁ = I + ε(W̃₁₁ − X(I − T)⁻¹Xᵀ) + O(ε²), R₁₂ = √ε X(I − T)⁻¹ + O(ε^{3/2}), R₂₁ = −√ε (I − T)⁻¹Xᵀ + O(ε^{3/2}) and R₂₂ = (I − T)⁻¹ + O(ε), where W̃₁₁ = √a Θ₁₁ √a. Hence, up to O(ε²), N₁₁ = I + εA₁ with A₁ = W̃₁₁ − X(I − T)⁻¹Xᵀ − diag a, the blocks N₁₂ and N₂₁ are O(ε), and N₂₂ = ε√b(I − T)⁻¹√b. So log det(I + N) = k log 2 + ε(½ Tr A₁ + Tr[√b(I − T)⁻¹√b]) and log det(I + NNᵀ) = k log 2 + ε Tr A₁, up to O(ε²), where k is the size of the group near 1; with sym (I − T)⁻¹ = (I + TᵀT)⁻¹ this gives the formula (50-digit check to 4·10⁻²⁴ on 30 cases, `checks/sharp_near_projector_check.log`; audit X7 found 3·10⁻³¹ on 60 more). A′ = 0 exactly when X = 0 and T is isometric on the support of b (X5-07). (iii) At such a point the pair is, for every ε, a direct sum of three pairs: a part near pure AB with any Θ₁₁; a part near P = 0 on which T is orthogonal (the subspace V where T is isometric is invariant under T and contains the support of b, so V also reduces diag b and E; on V⊥, P = 0); and a part with P = 0, where G = 0 = t. By the first bullet and the duality below, the second-order coefficient there is B′ = (1/16)(3‖a‖² + ‖√a Θ₁₁ √a‖² + 3‖b‖² + ‖√b T √b‖²) ≥ (3/16)(‖a‖² + ‖b‖²) ≥ 3/16 (50-digit check: least ratio to the lower bound 1.056 on 20 cases). (iv) By compactness, B′ ≥ 3/32 on a neighbourhood U of the zero set of A′, and A′ ≥ a₀ > 0 off U. For small ε, g ≥ (3/32)ε² − Cε³ > 0 on U and g ≥ a₀ε − O(ε²) > 0 off U. ∎ The δ is not explicit. The theorem contains the two bounds above and takes both tight regimes out of the open problem: what is left is P with at least one eigenvalue in (δ, 1 − δ), for instance a spectrum like (0.999, 0.5). There t ≥ δ(1 − δ)/4 > 0, so the ratio is continuous on a compact set, and in each small dimension an explicit δ together with a finite computation with rigorous error bounds on that whole set, mixed spectra included, would settle the sharp bound. Numerically the least ratio there is attained at mixed spectra (one eigenvalue at 1 − δ, the rest closer to 1, W ≈ 0) and falls slowly with the dimension: from 1.0316 (n = 2) to 1.0181 (n = 10) at δ = 0.05, and from 1.0062 to 1.0036 at δ = 0.01 (closed form at W = 0; descents over all Θ up to n = 8 agree to 4 digits; X7-01). An earlier version said "every eigenvalue in [δ, 1 − δ]", which is the wrong complement, and quoted values from that smaller box (corrected after audit X7).
- *A duality for orthogonal Θ (proved).* If ΘᵀΘ = I, then G(P, √(I − P) Θ √(I − P)) = G(I − P, √P Θ √P). Proof (audit X5, X5-10; the earlier argument here was not a proof, since its first sentence holds for every state with X = 0 and it never computed C's data): take Γ_AB = P^½, Γ_BB = EΘE, Γ_AC = E, Γ_BC = EΘᵀP^½ and Γ_CC = P^½ΘP^½. When ΘᵀΘ = I this covariance is antisymmetric with Γ² = −I, block by block from P + E² = I, ΘΘᵀ = I and Θᵀ = −Θ (the six blocks were rechecked by hand here), so it is a pure state with A maximally mixed. Its C-side data are (Γ_ACᵀΓ_AC, Γ_CC) = (I − P, P^½ΘP^½), and GM₂ is symmetric in the three parties. No inverse is used, so degenerate P is covered. Checked to 10⁻¹⁵ on 2,000 cases here and to 2·10⁻¹⁵ on 6,000 cases by audit X5, degenerate spectra included; it fails when ‖Θ‖ < 1 (by 0.077 in one sample with ‖Θ‖ = 0.6; `checks/sharp_duality_check.log`). It exchanges the two tight regimes: P → I on the B side is P → 0 with W orthogonal on the C side.
- *What does not work.* GM₂ is not monotone in W: it can fall below its value at W = 0, by 0.146 already at six Majorana dimensions, and the drop adds over direct sums, so it is unbounded in the dimension (X5-12; `checks/sharp_mono_test.log` found 0.065 in a random sample). So Proposition H′'s W = 0 proof does not transfer. G is invariant under Θ → DΘD for diagonal sign matrices D, but it is not convex in Θ, so averaging fails (X5-24). Replacing a non-orthogonal Θ by the orthogonal dilation [[Θ, D], [−D, −Θ]] on a larger B, with D = (I + Θ²)^½ and P ↦ P ⊕ 0 (same target), is no reduction either: GM₂ fell in 3,313 and rose in 2,687 of 6,000 cases (`checks/sharp_compact_dilation.log`). The Schur ratio R on the full contraction ball is not quasiconvex either ("A failed route, recorded", below).
- *Where the 3/16 proof loses.* The coordinating lane's chain (Proposition H′'s peer bullet above) starts from its identity 4G = log det(I + 2S + K) − 2 log det(I + K), that is G = ½ log[det(I + N)/det(I + NNᵀ)], with N = P^½(I − W)⁻¹P^½, S = sym N and K = NNᵀ (stability I, `1e1c96d48`, derived there from Lemma F by the block Hadamard conjugation of [[I, M], [−Mᵀ, I]]; rechecked here to 4·10⁻¹⁵ on 6,000 cases, `checks/sharp_compact_dilation.log`). Its next step is K ⪯ P^½R(I + W²)RᵀP^½ = 2S − P, with R = (I − W)⁻¹, and the slack of that step is exactly Δ = P^½ R (I − P − WᵀW) Rᵀ P^½ (X5-14, X5-15: the coordinating lane displays the step, so only its slack is named here). Δ equals P − P² at W = 0, and Δ = (P − P²) + O(ε²) near P = I for every Θ (X5-16). Dropping Δ costs exactly a quarter of the target as P → I and nothing as P → 0 with W orthogonal, so a sharp proof must keep Δ at least near P = I; how the chain's later steps change with Δ kept is open (X5-17).
- *Evidence (script checks).* The least ratio GM₂ / (¼ Tr(P − P²)) was 1.0012 on 40,000 random admissible pairs up to six Majorana dimensions. On spectra drawn uniformly from [0.05, 0.95] the least ratio over Θ was above 1.18; closer to p = 1 it is lower and attained at Θ = 0 (1.155 at p = (0.9, 0.85, 0.8, 0.75) and 1.023 at p = (0.99, 0.98, 0.97, 0.96); X5-19, which corrects an earlier "above 1.19, with minimizers at ‖Θ‖ = 1"). An adversarial descent in dimensions 2 and 4 reported ratios down to 0.99974; each of the eight lowest, re-evaluated at 60 digits with consistent inputs, is 1 + O(ε) (`checks/sharp_verify_min2.log`; X5-20). Audit X5's own search (2,000,000 random admissible pairs up to ten Majorana dimensions, with boundary, near-singular, mixed and degenerate spectra and non-orthogonal, near-orthogonal and partial-isometry Θ) found 447 double-precision ratios below 1, all with t ≤ 1.3·10⁻⁸, and every one is at least 1 at 50 digits with consistent inputs; descents restricted to p ∈ [δ, 1 − δ] end at P = (1 − δ)I, W = 0 (X5-18).
- *A reduction to pairings (conjecture with strong evidence).* In the eigenbasis of P, call Θ *paired* if it is a direct sum of 2 × 2 blocks θ_k J on pairs of eigenvectors (and zeros). Then (P, W) splits into 2 × 2 blocks (diag(p_a, p_b), √((1 − p_a)(1 − p_b)) θ J), G and the target add over blocks, and the coordinating lane's sharp two-dimensional theorem applies (rechecked by audit X5, peer bullet above). So the sharp bound follows from the **pairing conjecture**: for every P, the minimum of G(P, EΘE) over antisymmetric contractions Θ is attained at a paired Θ. This makes precise the next step the coordinating lane proposed in the same note: "test whether every admissible real pair can be reduced to a direct sum of extremal 1–2 dimensional blocks **at the level of this determinant inequality**" (stability II, l.90, `1aa2273bc`; X5-25). The session's first test (13 cases, `checks/sharp_pairing_exact.log`) was weak: its general search often stopped above the paired value, and its paired search could not reach |θ| = 1 or the mixed corners (X5-22). Audit X5 tested it much harder (X5-23): the exact paired minimum (a closed-form one-dimensional minimum per pair, over all matchings) against projected-gradient descent with the exact projection onto the ball, from 41 starts, on 757 spectra of dimensions 4 to 12 in nine families (ties, degenerate spectra and exact zeros and ones included). The general search never went below the paired minimum by more than 1.5·10⁻¹⁵. An exhaustive grid over the whole 4 × 4 ball (every antisymmetric 4 × 4 Θ is aJ⁺ + bJ⁻, with J⁺ and J⁻ complex structures of the two orientations, and lies in the ball exactly when |a| + |b| ≤ 1; 9.45 million points per spectrum, 60 spectra), ascents from tied spectra and scans between tied minimizers found nothing either. Each 2 × 2 minimum sits at θ = 0 or |θ| = 1. Audit X5 also sketched, not in full, why pairing holds asymptotically: as P = εQ → 0 with Q ≻ 0, first order forces Θ towards orthogonal Θ, and then the ε² term (ε²/16)(3‖Q‖²_F + qᵀ(Θ∘Θ)q) is linear in Θ∘Θ, a symmetric doubly stochastic matrix, so Birkhoff's theorem and the rearrangement inequality give the anti-sorted perfect matching, which a paired Θ realizes; as P → I the ε² term ‖W₁‖²_F is least at Θ = 0.
- *Status.* Open. The sharp constant lies in [3/16, 1/4]. Known: the sharp bound for paired Θ (the coordinating lane's two-dimensional theorem, rechecked by audit X5), for W commuting with P (the master lane and the coordinating lane), and, for every W, in a neighbourhood of every projector (the local theorem above, which contains the bounds near pure AB and near P = 0). Open: P with at least one eigenvalue in (δ, 1 − δ), for instance spectra like (0.999, 0.5) (corrected after audit X7). Everything points to 1/4, and it would follow from the pairing conjecture.


**Proposition D (weak correlation).** For any Γ, the pure Gaussian state whose AB covariance is tΓ (a Gaussian covariance-scaling channel followed by purification) has GM₂ = (t²/2)‖Y‖²_F + O(t⁴). The expansion is even in t, because the ratio does not change under Γ → −Γ.

*Proof.* With tΓ:
- U = tW − t²YᵀY + O(t³);
- log det(I + UUᵀ) = t²‖W‖²_F + O(t⁴);
- log det(I + t²WWᵀ)^½ = (t²/2)‖W‖²_F + O(t⁴);
- log det(I − U) = −tr U − ½ tr U² + … = t²‖Y‖²_F + (t²/2)‖W‖²_F + O(t⁴), because tr W = 0 and −tr W² = ‖W‖²_F.

So log R = −t²‖Y‖²_F + O(t⁴). ∎

Checked on 200 contractions at t ≤ 0.01 (`checks/smallt.py`).

**Proposition D′ (weak correlation at fixed local covariances; proved).** For fixed X and W,

  GM₂ = Q(Y) + O(‖Y‖⁴), with Q(Y) = ½ tr(Yᵀ(I − X)⁻¹ Y (I + W)⁻¹).

The form Q is positive semidefinite: the symmetrized matrix of 2Q has the eigenvalues (1 − ωξ) / ((1 + ω²)(1 + ξ²)), where iξ runs over the eigenvalues of X and iω over those of W. So Q(Y) ≥ (1 − ‖X‖‖W‖) ‖Y‖²_F / 8. The expansion and the positivity argument are from the referee (finding X1-11). The written derivation, the lower bound and the positive definiteness on allowed Y are added here (finding X2-07).

*Proof.* Put K = Yᵀ(I − X)⁻¹Y = O(‖Y‖²) and U = W − K.
1. *The zeroth order vanishes.* ½ log det(I + WWᵀ) = log det(I − W), because det(I − W)² = det(I − W²).
2. *The first order in K.* It is −tr[(I − W²)⁻¹(KWᵀ + WKᵀ)] − tr[(I − W)⁻¹K] = tr[K(2W(I − W²)⁻¹ − (I + W)(I − W²)⁻¹)] = −tr[K(I + W)⁻¹].
3. *So* log R = −2Q(Y) + O(‖K‖²). The expansion is even in Y, because the parity operator of B maps Y to −Y and fixes X and W.
4. *Positivity.* Q(Y) = ½ vec(Y)ᵀ (Rᵀ ⊗ L) vec(Y), with L = (I − X)⁻¹ and R = (I + W)⁻¹. Both are normal, with eigenvalues 1/(1 − iξ) and 1/(1 + iω). So the symmetric part of Rᵀ ⊗ L has the eigenvalues Re[(1 + iω)(1 + iξ)] / ((1 + ω²)(1 + ξ²)) = (1 − ωξ) / ((1 + ω²)(1 + ξ²)). These are ≥ 0, because |ω|, |ξ| ≤ 1. ∎

A zero eigenvalue needs ωξ = 1: the component of Y joining a pure local mode of A to a pure local mode of B. The contraction condition makes Y vanish there, so Q is positive definite on every Y that the contraction condition allows.

Checks:
- The expansion, on 300 cases: relative error 1.4·10⁻⁶ at ‖Y‖ = 10⁻³ (`checks/smallcorr.log`).
- The eigenvalue formula, on 200 cases: largest difference 1.2·10⁻¹⁵ (`checks/zeroset.log`).

So GM₂ > 0 whenever A and B are weakly but not zero correlated, whatever the local covariances: every state with Y = 0 is a strict local minimum of GM₂ in the Y directions.

**Theorem C (the Clifford ∩ Gaussian zero set; unconditional).** Every pure fermionic Gaussian state that is also a stabilizer state has GM₂ = 0 in every tripartition. These are the Majorana-pairing states, whose covariance entries are all 0 or ±1.

*Proof.* Reordering fermionic modes is a product of fermionic swaps, which are Clifford operations. So the party-grouped Jordan-Wigner image of a Majorana-pairing state is a qubit stabilizer state, and the tripartite stabilizer collapse (Akella-Gadde-Pandey; the Bravyi-Fattal-Gottesman normal form) gives GM₂ = 0. ∎

This needs neither the paper's Theorem 1 nor any regrouping (finding X1-12). A second route, through the determinant formula, regroups the Majorana pairs: the counts of pairs between parties have one parity, so the state is a product of local pieces, bipartite pieces and Majorana triangles, and the even triangle gives exactly Z = 1/8 and purities 1/2 (`checks/exact_obstruction.log`). The referee checked GM₂ = 0 to 2.8·10⁻¹⁶ on 2,275 random Majorana matchings in random non-contiguous tripartitions with 3 to 12 modes (`audit-X1/mine/t3_thmC.py`).

**The counting argument in Pauli coordinates (known result, same mechanism).** In Pauli coordinates, Z = 4^(−(n_A+n_B)) ‖C Cᵀ‖²_F, with C_ab = ⟨P_a ⊗ P_b ⊗ I⟩. For a stabilizer state, C is a ±1 indicator of the subgroup G_AB of stabilizers acting trivially on C, and the sign of C_a₁b C_a₂b does not depend on b. So ‖C Cᵀ‖²_F = |G_AB| |G_A| |G_B|, which equals the product of the three unnormalized purities. This is the Akella-Gadde-Pandey count (arXiv 2601.16258, §V.A) written as a realignment; it is not a different method (finding X1-06).

### Theorem M: a one-mode party reduces to (1,1,2) (added 2027-01-02)

Let B have one mode (n_B = 1) and A any number of modes, and let Γ = [[X, Y], [−Yᵀ, W]] be an antisymmetric contraction, with W = wJ and J = [[0, 1], [−1, 0]]. Put K = Yᵀ(I − X)⁻¹Y, a real 2 × 2 matrix, and write K = P + bJ with P symmetric. Then U = W − K, so the ratio R = det(I + UUᵀ) / (det(I + W) det(I − U)) depends only on K and w.

**Theorem M.** If det P > b², the one-mode choice τ = b / √det P, X₁ = τJ, Y₁ = √(1 + τ²) P^½, W₁ = W is an antisymmetric contraction with the same K, so R(Γ₁) = R(Γ). Consequently:
- The bounds 0 ≤ GM₂ ≤ ½ log(125/81) hold for every state in which some party has one mode if and only if they hold for all 4 × 4 antisymmetric contractions, the (1,1,2) case.
- The ratio R is continuous on the closed contraction ball: K = Yᵀ(I − X)⁻¹Y is continuous there, since I − X is invertible for every real antisymmetric X, and every factor of R is at least 1 (section 2, the lines on det(I − U) ≥ 1). The states with det P > b² are dense: 𝒦 = Yᵀ(I + iX)(I − X²)⁻¹Y ⪰ 0, and in a contraction the rows of Y on pure A-modes vanish, so 𝒦 ≻ 0, that is det P > b², exactly when Y has rank 2. This needs n_A ≥ 1; n_A = 0 is trivial. So no singular boundary remains.

*Proof.*
1. **Same K.** (I − τJ)⁻¹ = (I + τJ) / (1 + τ²), and MᵀJM = det(M) J for every 2 × 2 matrix M. So Y₁ᵀ(I + τJ)Y₁ = Y₁ᵀY₁ + τ det(Y₁) J = (1 + τ²)P + τ(1 + τ²)√det P · J = (1 + τ²)(P + bJ). Hence K₁ = K.
2. **The contraction condition in Hermitian form.** For a real antisymmetric Γ, ‖Γ‖ ≤ 1 if and only if I + iΓ ⪰ 0, since iΓ is Hermitian with a spectrum symmetric about 0. If ‖X‖ < 1, the Schur complement of I + iX gives: Γ is a contraction if and only if 𝒢 := Yᵀ(I + iX)⁻¹Y ⪯ I + iW. So it suffices to show 𝒢₁ ⪯ 𝒢.
3. **A convex map.** For a 2 × 2 Hermitian positive definite N with real part Q and imaginary part βJ, put λ(N) = (det Q + β²) / (det Q − β²) and c(N) = λ(N) N. For 2 × 2 matrices, N̄⁻¹ = J N Jᵀ / det N, so
   c(N) = N + 2 (βJ)ᵀ N̄⁻¹ (βJ).
   The map (L, M) ↦ L* M⁻¹ L is jointly Loewner-convex for M ≻ 0, and L = βJ and M = N̄ depend real-linearly on N. So c is Loewner-convex; it is also positively homogeneous, hence subadditive: c(Σ N_k) ⪯ Σ c(N_k).
4. **Block by block.** Bring X to 2 × 2 blocks τ_k J in an orthonormal real basis, and let Y_k be the matching 2 × 2 blocks of rows of Y. Since (I + iτJ)⁻¹ = (I − iτJ) / (1 − τ²), the block contributions are N_k := Y_kᵀ(I − iτ_kJ)Y_k / (1 + τ_k²) to 𝒦̄, where 𝒦 := Yᵀ(I + iX)(I − X²)⁻¹Y = P + ibJ, and (1 + τ_k²)/(1 − τ_k²) · N_k to 𝒢. A direct computation gives λ(N_k) = (1 + τ_k²)/(1 − τ_k²) when Y_k is invertible, so 𝒢 = Σ c(N_k) there (with pseudo-inverses, a rank-one block has zero imaginary part and c(N_k) = N_k ⪯ λ_k N_k, so in general 𝒢 ⪰ Σ c(N_k), which is all step 5 needs). The same computation for the one-mode Γ₁ gives N₁ = P − ibJ = 𝒦̄, so 𝒢₁ = c(𝒦̄).
5. **Conclusion.** 𝒢₁ = c(Σ N_k) ⪯ Σ c(N_k) ⪯ 𝒢 ⪯ I + iW on the set where ‖X‖ < 1 and every Y_k is invertible. That set is dense in {det P > b²}: fix a real block basis of X (any fixed choice when τ_k repeat), perturb Y so that every 2 × 2 block Y_k is invertible, and shrink by 1 − δ (on pure blocks, |τ_k| = 1, Y_k = 0 in a contraction, so the perturbation goes with the shrinking). The map Γ ↦ Γ₁ is continuous where det P > b², and the set of contractions is closed, so Γ₁ is a contraction whenever det P > b². Continuity of R then gives the corollary. ∎

**Theorem M′ (general form).** Let M_A ≥ M_B (relabel the parties if needed; GM₂ is symmetric in them). Write K = Yᵀ(I − X)⁻¹Y = P + B, with P symmetric and B antisymmetric. If P ≻ 0 and P + iB ≻ 0, the square choice B̃ = P^(−½) B P^(−½), X₁ = B̃, Y₁ = (I − B̃²)^½ P^½, W₁ = W is an antisymmetric contraction with M_B modes on A and the same K, so the same GM₂. So Conjecture E holds for all mode counts if and only if it holds for (m, m, 2m), for every m ≥ 1.

*Proof.* The same five steps, with these changes.
- Step 1: Y₁ᵀ(I − X₁)⁻¹Y₁ = P^½ (I − B̃²)(I − B̃)⁻¹ P^½ = P^½ (I + B̃) P^½ = P + B.
- Step 3: c(N) := N + 2 Bᵀ N̄⁻¹ B, where N = P − iB, is Loewner-convex and positively homogeneous by the same joint-convexity argument. With pseudo-inverses it extends to positive semidefinite N whose range contains the range of B.
- Step 4: each 2 × 2 block of X contributes N_k = Y_kᵀ(I − iτ_kJ)Y_k / (1 + τ_k²), where Y_k is now 2 × 2M_B, together with its antisymmetric part. When Y_k has rank 2, the computation on the real plane spanned by its rows is the 2 × 2 one, so c(N_k) = λ_k N_k, with λ_k = (1 + τ_k²)/(1 − τ_k²). A rank-one block has zero imaginary part and c(N_k) = N_k ⪯ λ_k N_k. So 𝒢 ⪰ Σ c(N_k), with equality when every Y_k has rank 2.
- For the square block, with B̃ commuting with itself: 𝒢₁ = P^½ (I − B̃²)(I + iB̃)⁻¹ P^½ = P^½ (I − iB̃)(I − B̃²)(I + B̃²)⁻¹ P^½ = c(P − iB).
- Step 5: 𝒢₁ = c(Σ N_k) ⪯ Σ c(N_k) = 𝒢 ⪯ I + iW. The conditions P ≻ 0 and P + iB ≻ 0 hold exactly when Y has full column rank (the reason is the one given after Theorem M), a dense set when M_A ≥ M_B; as in step 5, Γ ↦ Γ₁ is continuous there and the set of contractions is closed, and continuity of R covers the rest. If M_A < M_B, relabel A and B. (Padding A with uncorrelated pure modes keeps K and R but leaves P singular, so it gives the inequality only through density and continuity in the larger ball.) ∎

*Checks.* On 5,998 random states with n_B from 1 to 3 and n_A ≥ n_B: the square block keeps K to 7·10⁻¹³ and the ratio to 4·10⁻¹⁴; 𝒢₁ = c(P − iB) to 1·10⁻¹⁰; 𝒢 − 𝒢₁ ⪰ 0 to rounding (least relative eigenvalue −2·10⁻¹⁰); the square block is always a contraction (least margin 1·10⁻⁴) (`checks/general_reduction_check.log`).

*Status and credit (corrected after audit X4).* The construction and the inequality are paper 03's; only the route is new. The one-mode choice and the square choice are paper 03's equivalent block, and the inequality 𝒢₁ ⪯ 𝒢 is its stated Loewner bound (`MinOneReduction.lean:13-19` and `108-121`; `GeneralDimensionReduction.lean:74-92` and `236-271`; `main.tex:135`). c(𝒦̄) is paper 03's M_eq. Paper 03 proves the bound in every dimension with the matrix Cauchy inequality of Marshall and Olkin (`variational_Q_lower_bound`, `general_variational_loewner_bound`), which needs only 𝒦 ≻ 0 and ‖X‖ < 1. Its Lean modules compile (rebuilt here: `lean-rebuild/README.md`), but no theorem there composes the pieces, the square roots and inverses are assumed to exist, and its Theorem 4 claims the reduction for every state (`main.tex:72`), which fails as an exact reduction when M_A < M_B. The Dec 20 audit found the proof incomplete at the singular boundary (`M12.md:14`; audit X3, finding X3-03). New here, as far as checked: a second proof of the inequality by the convexity and homogeneity of c (the joint convexity of (L, M) ↦ L*M⁻¹L is classical: Kiefer 1959; Lieb and Ruskai 1974); the composed, written argument; density and continuity at the singular boundary; and the restriction M_A ≥ M_B. The convexity and subadditivity of c were not found in the sources read, nor a one-mode positivity result outside paper 03 (audit X4's literature search).

*The one-mode theorem, completed (Jan 2).* Paper 03's Lean modules `GeneralBounds.lean` and `MinOneReduction.lean` were rebuilt here as tracked (Lean 4.36.0, Mathlib v4.36.0; only propext, Classical.choice and Quot.sound; kernel replay passes; `lean-rebuild/`). Their theorems are inequalities in four real numbers: (a, b, s1, s2) for `GeneralBounds.lean`, and (b, j, l1, l2) for `MinOneReduction.lean` and the chain. The reduction of an arbitrary 4 × 4 contraction to `GeneralBounds.lean`'s normal form is not in Lean; the chain does not need it. A 28-line chaining file (`lean-rebuild/Chain.lean`, same axioms, replayed) gives, under the hypotheses of `schur_psd_implies_4x4_contraction`, both (1 + l1²)(1 + l2²) + 2(b + j)²(1 + l1·l2) + (b + j)⁴ ≤ (1 + b²)((1 + l1)(1 + l2) + (b + j)²) and the same with the factors 81 and 125 the other way round. Take l1 and l2 to be the eigenvalues of P, b = w and j = −b_K, where K = P + b_K J. Then these hypotheses are exactly step 5's one-mode condition c(𝒦̄) ⪯ I + iW written in the eigenbasis of P, and the two sides are det(I + UUᵀ) and det(I + W) det(I − U). On 29,996 random states the hypotheses hold and the sides agree to 8·10⁻¹⁶ (`checks/minone_lean_bridge.log`). So, with Theorem 1, Theorem M and continuity: **for every pure fermionic Gaussian state in which some party has one mode, 0 ≤ GM₂ ≤ ½ log(125/81)**, the bounds of paper 03's Theorem 4. The step from states to the four numbers is written here, not in Lean. Script checks here: on 200,000 random 4 × 4 contractions and descent from the 200 lowest, the least GM₂ was −4·10⁻¹⁶ (rounding), and ascent reached ½ log(125/81) = 0.216932, paper 03's sharp maximum (`checks/c112_check.log`).

*Checks.* On 29,977 random one-mode-B contractions with up to five A-modes, the one-mode Γ₁ reproduces K to 1.1·10⁻¹⁴ and R to 6·10⁻¹⁵, and it is always a contraction (least margin 2.4·10⁻⁵). The identity in step 3 holds to 3·10⁻¹³ (`checks/minone_check.log`). c is subadditive on 200,000 random families of two to four positive definite 2 × 2 matrices (`checks/subadd_test.log`). These checks sample the interior only. Audit X4 added boundary and singular families (singular values exactly 1, τ = ±1, repeated τ, nearly rank-one Y, n_A up to 12) and found no violation; near the singular set double precision gives spurious outliers, which vanish at 60 digits (`audit-X4/x4/`).

*A failed route, recorded.* GM₂ = 0 at every extreme point of the contraction ball (pure AB states). So if R were quasiconvex, positivity would follow in every dimension. It is not: on 16,501 of 20,000 random segments R rises above both endpoints, by up to 0.030 (`checks/quasiconvex_test.log`).

## 3. Local check at the zero set (script checks, not proofs)

At three Majorana-pairing states in (2,2,2), GM₂ is 0 and its gradient is 0 (below 3·10⁻¹³). These are two triangles; one triangle with an AB Bell pair and a local C pair; and three bipartite Bell pairs. No Hessian eigenvalue falls below the threshold of −10⁻⁴; the smallest round to zero at five decimals, finite-difference noise (`checks/hess2.log`). The 66 Givens angles over-parametrize the 30-dimensional manifold, so many zero eigenvalues are gauge or zero-set directions, and this second-order test is weak. At product states the Hessian vanishes; the referee's fourth-order probe finds GM₂ ≈ cθ⁴ with c > 0 (`audit-X1/mine/t10_near_product.py`, `t11_quartic_min.py`).

## 4. The general conjecture, and the evidence (script checks, not proofs)

**Conjecture E.** For every real antisymmetric contraction Γ on R^(2m_A) ⊕ R^(2m_B):

  det(I + UUᵀ)² ≤ det(I + WWᵀ) · det(I − U)².

Equivalently, GM₂ ≥ 0 for every pure fermionic Gaussian state in every tripartition.

**Conjecture E\* (the equality case).** GM₂ = 0 exactly on the two-party-decomposable states.
- *Proved:* the "if" direction for every state (Theorem H's converse), and both directions on the strata of Theorem H.
- *Known at (1,1,1):* both directions, by the fermion dossier's exact classification.
- *Tested off the strata (the referee's global search, finding X2-14):* over all pure Gaussian states in the partitions (1,1,1), (2,1,1), (1,2,1), (2,2,1), (2,2,2), (3,2,1) and (3,2,2), GM₂ was minimized subject to T ≥ τ. Here T = ‖Γ_ABᵀΓ_AC‖ + ‖Γ_ABΓ_BC‖ + ‖Γ_ACΓ_BCᵀ‖ is the basis-free test above. The least GM₂ was about 10⁻⁴ at τ = 0.05, 9·10⁻⁴ at τ = 0.2, and 0.006 to 0.011 at τ = 0.5. No zero was found off the decomposable states (`audit-X2/x2/t26_offstrata_search.py`).
- *A quantitative form:* the ratio GM₂ / T² never fell below about 0.0208, close to 1/48, in any partition (`audit-X2/x2/t27_ratio_min.py`). This suggests GM₂ ≥ T²/48, a stronger target for a proof.
- *Local test:* at five kinds of decomposable state, every flat direction of the second derivative keeps the state decomposable (`audit-X2/x2/t24b_hessian_kernel_unions.py`).
- *These searches are finite. They use paper 03's formula, which is now proved.*
- *Consequence, if true:* among fermionic Gaussian states, GM₂ would be a faithful witness of blocks that involve all three parties, a Gaussian structure theorem of the kind asked for in arXiv 2410.08284, §V. On qubit stabilizer states, by contrast, it is identically 0, even on genuinely tripartite states such as GHZ.

**Status.**
- *Open in general*, as far as checked.
- *Proved:* when any party's marginal is maximally mixed (Theorem G); on the stratum of Proposition B; and for every Γ with Y ≠ 0 at all sufficiently small t (Proposition D).
- *Proved:* one party with one mode, 0 ≤ GM₂ ≤ ½ log(125/81) (Theorem M with paper 03's Lean inequalities, rebuilt here).
- *Reduced here:* every partition reduces to the square case (m, m, 2m) (Theorem M′, written proof).
- *Proved elsewhere, not rechecked here:* the visual atlas session (atlas 12, `e99629536`, `visual-atlas/GAUSSIAN.md` l.121-123) reduces Conjecture E to one determinant inequality for three positive semidefinite matrices a + b + c = 1, and proves it when a, b and c commute. That covers every Slater state whose three party matrices commute, including every one-particle state, with 0 ≤ GM₂ ≤ (N/2) log(125/81) (reader R69, records R69-73 and R69-74). The same note puts the matrix core of Theorem G in Lean (`one_party_mixed`, R69-71).
- *Claimed elsewhere, numerically supported, not proved here:* some pair of parties with cross-covariance rank at most 2 (Dec 21 Atlas A75; the referee found no violation on rank-2 slices up to (4,4), `audit-X1/mine/t12_upper_rank2.py`).

**Evidence.**
- *My searches.* Adversarial minimization of GM₂ over all covariances with parties up to five modes (280 restarts) and over (2,2,2) state vectors (80 restarts) found no negative value (`checks/advdet2_*.log`, `checks/adv2_*.log`, `figures/gm2_gaussian_nonnegativity.svg`). But minimizing GM₂ itself converges to the large zero set Y = 0, so this is weak evidence (finding X1-14).
- *The referee's stronger test.* It minimized the scale-free ratio GM₂ / ‖Γ_AB‖²_F with two new parametrizations up to (6,6): minimum 5.4·10⁻⁸ > 0 (`audit-X1/mine/t9_conjE.py`).

**What a general proof must use.** Lemma F's route does not extend as it stands. When Γ_AA ≠ 0, the ratio can exceed 1 if W = Γ_BB is decoupled from (X, Y): the largest log R found is 0.238, with ‖[X Y]‖ ≤ 1 but the full block matrix of norm 2.27, so not a covariance. For every true contraction Γ the same search finds none above zero (`checks/coupling_check.log`). So a proof must use the contraction link between Γ_BB and the A-side blocks. Lemma F's case, Γ_AA = 0, is exactly the case where no link is needed. This is the "additional inequality" the Dec 21 Atlas recorded as missing.

## 5. Gaussianity is needed; obstructions outside the fermionic setting (exact rational checks)

- **Gaussianity is the load-bearing premise.** Every pure fermionic Gaussian state has definite total parity (eigenvalue Pf(Γ) = ±1), so parity superselection is implied by Gaussianity and is not a separate premise (finding X1-08). Weakening Gaussianity to definite parity admits the paper's even-parity (2,1,1) witness, with ratio 16807/15979 > 1, so GM₂ < 0 (paper 03, Theorem 5a, `main.tex:81`; rechecked exactly in `fermion/check_witnesses_exact.log`). Every definite-parity state of three modes is Gaussian, so the smallest such witness needs four modes.
- **Without any fermionic structure.** As plain qubit states, generalized GHZ states have GM₂ < 0. For (3/5)|000⟩ + (4/5)|111⟩: Z = 72097/390625, every purity is 337/625, and the ratio is 45060625/38272753 > 1. With weights 4/5 and 1/5 the ratio is 6425/4913 (`checks/exact_obstruction.log`). Negativity of the Rényi Markov gap outside the Gaussian class is already known (arXiv 2507.15262, §2.2; arXiv 2410.08284, §V); the Gadde-Krishna-Sharma pair gives GM₂ = −0.1011 (`fermion/DOSSIER.md`).
- **Controls.** The single-particle W state gives exactly 81/125 (GM₂ > 0), and the even Majorana triangle gives exactly 1 (GM₂ = 0).

## 6. Priority, as far as checked

| Item | Status | Basis |
|---|---|---|
| The Schur form of Z / (E_A E_B E_C) | known | paper 03, Theorem 1, second display (`main.tex:46-49`); a covariance evaluation of the same Z in arXiv 2410.08284, App. C, and in arXiv 2612.38483, §4.1 (23 Dec 2026), which equals paper 03's determinant identically (audit X3, finding X3-12); the number-conserving case in arXiv 2307.11009 |
| U + Uᵀ = −2S, 0 ⪯ S ⪯ YᵀY, det(I − U) ≥ 1 | new as far as checked (elementary) | ‖U‖ ≤ 1, and so S ⪯ I, is already in paper 03's Lean package (`GeneralBounds.lean:17-22`, 63-120; finding X2-02) |
| Lemma F | new as far as checked | no prior statement found in the works read by the referee (arXiv 2410.08284, 2507.15262, 2509.00593, 2601.16258, 2607.06050, 2610.26814, 2611.34715, 2612.15680, 2612.23129); step 3's compression inequality is of the same kind as paper 03's Lean lemmas `inv_skew_contraction_psd` and `schur_block_contraction` |
| Theorem G | new in the outside works checked | the Dec 21 Atlas's "Sharp maximally mixed subsystem bound" (B60) very likely matches paper 03's own Lean theorem `maximally_mixed_factor_bounds` (`GeneralBounds.lean:24-26`, 145-160), the case where both A and B are maximally mixed, which Theorem G widens (finding X2-09) |
| Proposition B | new as far as checked | as above |
| Proposition D and the small-correlation form | new as far as checked; elementary expansions | as above |
| Theorem H (the zero set) | new as far as checked | not in the works above, nor in arXiv 2612.48143 (30 Dec 2026; qubit spin models near product states). It answers, within Gaussian states and on its strata, the structure-theorem question of arXiv 2410.08284, §V. It generalizes the equality case of paper 03's special case (`main.tex:118-122`; Lean `maximally_mixed_factor_bounds`). The converse was known for blocks on whole modes; it is new for Majorana-split blocks. The Dec 21 Atlas's four-party fermionic entries ("Complete 105-matching classification", B60; "Strict positivity of binary replica contraction", B60) survive only as table rows |
| Proposition D′ | the expansion and positivity argument are the referee's (X1-11); the written proof, the lower bound and the positive definiteness are added here | as above |
| Theorem C | known kind | the tripartite stabilizer collapse (Akella-Gadde-Pandey 2026; Bravyi-Fattal-Gottesman 2006), applied through Clifford reordering; the Dec 21 Atlas A81 |
| The Pauli form of the stabilizer count | known result, same mechanism | arXiv 2601.16258, §V.A |
| Theorems M and M′ (the one-mode and square reductions) | the construction and the Loewner bound are paper 03's (`MinOneReduction.lean`, `GeneralDimensionReduction.lean`, `main.tex:135`), and c(𝒦̄) is its M_eq; new as far as checked: a second proof of the bound by the convexity of c, the composed argument, density and continuity at the singular boundary, and the restriction M_A ≥ M_B | audit X4, findings X4-01 and X4-14; the Dec 20 audit (`M12.md:14`); audit X3, finding X3-03 |
| Conjecture E | open as far as checked | the Dec 21 Atlas records the arbitrary-rank case as open; arXiv 2410.08284 conjectures a positive bound only for topological ground states |

Agreement between research lanes is not counted as evidence here. The atlas at `4a2d84ce2` on `claude/obelisk-visual-atlas-20270101` reports shared dependencies between every pair of its 43 lanes. Every check above is my own code, the referee's code, or a primary paper.

**Convention.** GM₂ here is the paper's: the ordinary four-replica contraction, equal to Liu et al.'s κ. Tasuki (arXiv 2611.34715 v2, 14 Dec 2026) cites an unpublished paper that proposes a graded fermionic contraction restoring additivity, and that convention may give different values. For the ordinary contraction, the referee checked additivity under fermionic products, including non-Gaussian factors (finding X1-32).

## 7. The Obelisk algorithm reading (section 4.1 of `37279a4ba:algorithm-20261223/ALGORITHM.md:1284-1336`; at the current tip `b6b825763` the section is at lines 1295-1348; my reading)

- **Step 0, ground.** This is a quantum-information question. The 32 words, D1 to D7 and F1 to F22 give no reading of it beyond the protocol, and none of their words is used. All notation here is adjacent language, and no new `.obl` primitive is introduced. D7 applies in its own words: "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." Gaussianity is such an additional model assumption, and it is declared.
- **Step 1, formulate.** X is the pure fermionic Gaussian states of a tripartition (equivalently, antisymmetric contractions Γ). S is Γ. T is the sign of GM₂. 𝒜 is local Gaussian unitaries and tensor products. C is not priced.
- **Step 2, strip.** One premise is load-bearing: Gaussianity. Weakening it to definite parity admits the (2,1,1) witness. Parity is implied by Gaussianity, so it is not separately supplied.
- **Steps 3 and 4, test and force.** Is GM₂ ≥ 0?
  - *Is:* when any party's marginal is maximally mixed (Theorem G, with Lemma F as certificate); and on Proposition B's stratum.
  - *Is = 0 exactly when:* on those strata, the state is two-party decomposable (Theorem H); the "if" direction holds everywhere.
  - *Is locally:* near every state with Y = 0, in the Y directions (Proposition D′).
  - *Is for small t:* for every Γ with Y ≠ 0, at all sufficiently small t (Proposition D).
  - *Is, with bounds:* when some party has one mode, 0 ≤ GM₂ ≤ ½ log(125/81) (Theorem M with paper 03's Lean inequality in four real numbers, rebuilt here; the link from states to the four numbers is written here and checked by script).
  - *Unknown:* at cross-covariance rank 2 (claimed elsewhere, numerically supported); and in general, where by Theorem M′ only the square partitions (m, m, 2m) remain to be settled.
  - No collision has been found.
- **Step 7, composition.** For the ordinary contraction GM₂ is additive under tensor products, so the answer survives composition of blocks.
- **Step 9, outcome.** *Prove:* paper 03's Theorem 1 (`THEOREM-1-PROOF.md`); Lemma F; Theorem G; Theorem H, a sharp converse on the same strata; Propositions B, D and D′; Theorem C (unconditional). *Reduce:* every partition to the square case (m, m, 2m), and a one-mode party to (1,1,2) (Theorems M′ and M: paper 03's construction and Loewner bound, completed here with a second proof, the composition and the singular boundary). In the protocol's terms, the record (U, W) fixes GM₂, and every record that some state realizes is also realized with M_A = M_B, so every fibre of the record meets the square partitions (my reading). The Schur form is the paper's. *Unify:* not claimed.
- **Dec 21 foundations.** The Dec 21 Atlas graded this family directly. The deep pass's register already lists these entries (`deep-pass-20261222/claims/O-atlas.jsonl:29`, `:32`, `:35`).
  - *Entries:* the three-mode extremum (B71) and the one-mode theorem (B65) (`Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md:9-21` and `:64`).
  - *Rank 2:* sharp bounds at cross-covariance rank two with all parties arbitrarily large (A75, a review argument), and a "Sharp maximally mixed subsystem bound" (B60) (`Atlas-morning-supplement.md:61` and `:68`; `new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md:32-45`). The B60 entry very likely matches paper 03's own Lean theorem `maximally_mixed_factor_bounds`, for both A and B maximally mixed (finding X2-09).
  - *Stabilizer side:* the all-party stabilizer factorization (A81, review pending) (`new-in-1.69GB-version.zip!12-sprint30h/Atlas-gradebook-chronology.md:149`).
  - *Four-party fermionic audit:* a "Complete 105-matching classification" (B60) and a "Strict positivity of binary replica contraction" (B60) (`new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md:28-30`). Their statements are not recovered; 105 is the number of Majorana pairings of eight Majoranas, so the first is likely related to Theorem C.
  - *Open:* it records the arbitrary-rank case as open (`Atlas-morning-supplement.md:78`).
  - The Dec 21 Portfolio puts "Fisher transition, Majorana compression and constrained operator recovery" at the center of the longer program (`4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md:350`); this result is in the Majorana line.

## 8. Evidence roles

| Item | Written proof | Our script check | Lean | Native `.obl` |
|---|---|---|---|---|
| Paper 03, Theorem 1 (determinant and Schur form) | proved here (`THEOREM-1-PROOF.md`); the paper's own sketch was incomplete | yes: matches state vectors to 2.7·10⁻¹⁵ on 150 states; the referee's independent checks | reported by the source, not rebuilt | none |
| U + Uᵀ = −2S, 0 ⪯ S ⪯ I | mine | yes: 1,600 contractions | none | none |
| Lemma F | mine; the referee re-derived every step | every step on 400 cases; adversarial search to size 10; the referee's 3,000 cases | none | none |
| Theorem G | mine; the referee checked it | party symmetry on 60 states; the referee's state-vector tests with each party maximally mixed | none | none |
| Proposition B | mine | the referee's 2,933 cases | none | none |
| Proposition D; small-correlation form | mine; the referee's | 200 and 300 cases | none | none |
| Proposition D′ | positivity argument the referee's (X1-11), written proof mine, audited in X2 | eigenvalue formula on 200 cases; the referee's check of 2Q | none | none |
| Theorem H and the decomposable converse | mine; every step re-derived in X2 | state vectors: 52 zero-set cases, 36 positive cases, 20 decomposable states; the referee's 132 decomposable states up to 7 modes | none | none |
| Proposition H′ | mine, for X = W = 0 (not yet audited) | the scalar inequality on 10⁶ grid points; for general W, a constrained search (minimum ratio 0.2500 in six partitions) | none | none |
| Conjecture E\* | the "if" direction and two strata | as for Theorem H; (1,1,1) by the fermion dossier; the referee's global search in seven partitions and its local test | none | none |
| Theorem C | unconditional, via Clifford reordering and the known collapse | exact triangle value; the referee's 2,275 matchings | none | none |
| Theorem M and the one-mode theorem | here (five steps, and the bridge to four numbers) | 29,977 random contractions; subadditivity on 200,000 families; bridge on 29,996 states | the four-number inequalities: paper 03's `GeneralBounds.lean` and `MinOneReduction.lean` and `lean-rebuild/Chain.lean`, rebuilt here; the step from states to numbers is not in Lean | none |
| Theorem M′ | here (five steps, general form) | 5,998 random states, n_B up to 3 | none (paper 03's `GeneralDimensionReduction.lean` holds unchained pieces) | none |
| Conjecture E | none | 360 restarts; the referee's scale-free search to (6,6) | none | none |
| Obstructions | exact arithmetic | yes (`fractions.Fraction`) | none | none |

## 9. Replay

From `checks/`, with `OMP_NUM_THREADS=1` (numpy and scipy; matplotlib for the figure). Each script is my own code and runs nothing from the collection.
- `python3 detform.py`: Theorem 1 against state vectors.
- `python3 theorem1_check.py`: every step of the proof of Theorem 1, all party orders, and the convention control.
- `python3 minone_check.py`, `python3 subadd_test.py`, `python3 c112_check.py`, `python3 quasiconvex_test.py`: Theorem M, the subadditivity of c, the (1,1,2) search and the failed quasiconvexity route.
- `python3 ureduce.py`: the U form.
- `python3 lemmaF_proof_check.py`: Lemma F step by step, and party symmetry.
- `python3 lemmaF.py`: the Lemma F adversarial search and A ↔ B symmetry.
- `python3 smallt.py` and `python3 smallcorr.py`: Proposition D and the small-correlation form.
- `python3 zeroset.py`: Theorem H, the decomposable converse and Proposition D′.
- `python3 zeroset_fig.py`: the figure for Theorem H and Proposition D′.
- `python3 zeroset_linear.py`: Proposition H′ (the scalar inequality on a grid; the constrained search for general W).
- `python3 coupling_check.py`: section 4.
- `python3 exact_obstruction.py`: section 5.
- `python3 hess2.py`: section 3.
- `python3 advdet.py MA MB RESTARTS 11` and `python3 adv2.py 6 2,2,2 20 SEED`: section 4.
- `python3 slice_fig.py`: the figure.

The referee's scripts are in `audit-X1/mine/` and `audit-X2/x2/`.
