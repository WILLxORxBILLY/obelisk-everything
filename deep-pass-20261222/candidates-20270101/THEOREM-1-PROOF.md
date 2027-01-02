# Paper 03's Theorem 1, proved: the four-replica contraction of a fermionic Gaussian state is a determinant

Agent-written, 2027-01-02 (UTC), for assignment 7 of the coordinating lane's handoff (`98474f95c:new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md:20`): "Close paper03 determinant theorem (including arbitrary parity/reordering conventions) independently via replica/Pfaffian/covariance proof".

Pins use `commit:path:line`. Paper 03 is `d92abba42:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-03-fermionic-multi-entropy/main.tex` (written `main.tex` below). Every step below was checked numerically by `checks/theorem1_check.py` (log `checks/theorem1_check.log`) and, with separate code, by the referee of audit X3, who found no mathematical error (`audit-X3/`); the checks are listed in section 6.

## 1. Statement and conventions

**Setting.** There are three parties with n_A, n_B and n_C fermionic modes, 2n_X Majorana operators γ_a per party, and a pure fermionic Gaussian state |ψ⟩. Its Majorana covariance is Γ_ab = i⟨γ_a γ_b⟩ for a ≠ b, a real antisymmetric orthogonal matrix. Write Γ also for its A∪B block, of size N = 2n_A + 2n_B, with blocks X = Γ_AA, Y = Γ_AB and W = Γ_BB. Π_A and Π_B are the coordinate projectors onto the A and B indices.

**The quantity.** Z is the four-replica contraction with g_A = (12)(34), g_B = (13)(24) and g_C = e of the Jordan–Wigner qubit image of |ψ⟩. Then GM₂ = −½ log(Z / (E_A E_B E_C)), with E_X = Tr ρ_X². Z equals Tr[(R R†)²], where R is the realignment of the qubit reduced state ρ_AB between A and B (Liu, Zhang, Ohyama, Kusuki and Ryu, arXiv 2410.08284, Eq. (6) and §IV.A, "Z(A : B : C) = Tr[((ρ^R_AB)†ρ^R_AB)²]").

**Conventions.** The Jordan–Wigner order puts the modes of each party consecutively. The three party blocks may come in any order, and the state may have either total parity. For parties whose modes are not consecutive, the *fermionic convention* is used: relabel the modes into party order by a fermionic relabeling (a permutation of the modes, which moves each mode's two Majorana operators together), then apply Jordan–Wigner. This is paper 03's own convention: it expands the state "in the mode-grouped Fock basis" (`main.tex:89`), and its contraction "is computed intrinsically on the $\mathbb{Z}_2$-graded CAR algebra, without choosing a Jordan--Wigner ordering" (`main.tex:124`; finding X3-06). Section 5 shows that the convention matters.

**Theorem 1.** Under these conventions,

  Z = 2^(−2(n_A+n_B)) det K′,  with  K′ = [[Π_A + Γ, Π_B], [−Π_B, Π_A − Γ]]  (a 2N × 2N matrix).

Moreover det K′ = det Q, where Q = [[I − Π_AΓ, −Π_BΓ], [−Π_BΓ, I + Π_AΓ]] is the matrix of paper 03's display (`main.tex:44`). So paper 03's Theorem 1 (`main.tex:40-50`) holds as stated, under these conventions.

Its second display (`main.tex:46-49`), the Schur form in one variable U = W − Yᵀ(I − X)⁻¹Y, follows by eliminating the A blocks. The referee re-derived that step by hand (`audit-X1/X1.jsonl`, finding X1-23), and section 4 below derives it again from K′.

**Two remarks (audit X3, findings X3-08 and X3-12).**
- *The formula is more general.* Steps 2 to 4 never use purity or ‖Γ‖ ≤ 1: ‖CCᵀ‖²_F = det K′ = det Q are polynomial identities in an arbitrary real antisymmetric Γ (the referee checked them exactly, in rational arithmetic), and Lemma 1 holds for every even ρ_AB. So Tr[(RR†)²] = 4^(−(n_A+n_B)) det K′ for every fermionic Gaussian ρ_AB, pure or mixed. The value does not depend on the sign convention of Γ or on Majorana phase conventions: det K′ is unchanged by Γ → −Γ and by Γ → DΓD for diagonal D with entries ±1. Eliminating the B blocks instead of the A blocks gives the mirror form det K′ = det(I + W)² det(I + VVᵀ), with V = X − Y(I − W)⁻¹Yᵀ, which shows the A ↔ B symmetry directly.
- *It is the same function as the literature's determinant.* The referee proved that the canonical-purification determinant of Liu et al. (arXiv 2410.08284, App. C) and of Anegawa, Miyata, Suzuki and Tamaoka (arXiv 2612.38483, §4.1, Eqs. (4.36), (4.65), (4.103)–(4.104)) equals 4^(−(n_A+n_B)) det K′ identically: a Cayley transform of V, then the elimination of B from K′. Each step was checked on 240 contractions (largest difference 2.7·10⁻¹⁵), and the purification value against the literal contraction on 168 cases (6.9·10⁻¹⁵). So Theorem 1 also has a second proof, through the reflected-entropy bridge and that paper's Gaussian purification, subject to its ordering argument.

## 2. Step 1: reduction to a matrix of Majorana correlation coefficients (any state of definite parity)

Paper 03 states this expansion, composed with Wick's theorem, without proof (`main.tex:99-102`: "evaluating the Clifford trace gives the basis-independent Pfaffian expansion"). Lemma 1 supplies the proof that the Dec 20 audit asked for: "show the general trace-to-Pfaffian equality, spanning both parity blocks" (`M12.md:14`). An antecedent of its steps 2 to 4 is in arXiv 0706.2480, Sec. III: for a contiguous cut, the Majorana-monomial and Pauli operator bases give the same operator-Schmidt data up to a permutation of indices and signs (the referee's lookup, finding X3-07).

**Lemma 1.** Let |ψ⟩ be any pure state of definite total parity, in party-grouped Jordan–Wigner order A, B, C. Put c_S = Tr(ρ_AB γ̃_S) for subsets S of the A∪B Majorana indices. Here γ̃_S = i^(|S|(|S|−1)/2) γ_S, where γ_S is the product in increasing index order, so γ̃_S is Hermitian. Let C be the matrix with rows indexed by subsets S_A ⊆ A, columns by S_B ⊆ B, and entries C[S_A, S_B] = c_(S_A ∪ S_B). Then

  Z = 4^(−(n_A+n_B)) ‖C Cᵀ‖²_F.

*Proof.*
1. **ρ_AB is even.** With P_X the parity of party X, P_AB ρ_AB P_AB = Tr_C[P_C |ψ⟩⟨ψ| P_C] = ρ_AB, because P_ABC |ψ⟩ = ±|ψ⟩ and the partial trace is cyclic over operators on C. So ρ_AB commutes with P_AB, and c_S = 0 whenever |S| is odd. This holds in both parity sectors.
2. **Jordan–Wigner.** For a ∈ A, γ_a acts on the A qubits only. For b ∈ B, γ_b = P_A ⊗ β_b, with β_b acting on the B qubits only. So γ_(S_B) = P_A^(|S_B|) ⊗ β_(S_B).
3. **The phases factor.** Since A indices come first, γ_(S_A ∪ S_B) = γ_(S_A) γ_(S_B). The Hermitian normalization gives γ̃_(S_A ∪ S_B) = i^(ab) γ̃_(S_A) γ̃_(S_B), with a = |S_A| and b = |S_B|, because (a+b)(a+b−1)/2 − a(a−1)/2 − b(b−1)/2 = ab. On the support a ≡ b (mod 2).
   - If a and b are both even, then ab ≡ 0 (mod 4), so i^(ab) = 1.
   - If both are odd, then i^(ab) = i · (−1)^((a−1)/2) · (−1)^((b−1)/2).
   
   Either way i^(ab) = f(a) g(b) for unimodular f and g. Likewise P_A^(|S_B|) = P_A^(|S_A|) on the support.
4. **Product operator bases.** Put α_(S_A) = γ̃_(S_A) P_A^(|S_A|). The map S_A ↦ α_(S_A) is, up to phases, a bijection onto the n_A-qubit Pauli operators: P_A is proportional to the product of all A Majoranas, so α_(S_A) is proportional to γ̃ of S_A for even S_A and of its complement for odd S_A. The β̃_(S_B) likewise form a Pauli basis of B.
5. **The realignment.** Since {2^(−n/2) γ̃_S} is an orthonormal operator basis, ρ_AB = 2^(−(n_A+n_B)) Σ_S c_S γ̃_S. By steps 2 to 4 this is Σ R[S_A, S_B] α̂_(S_A) ⊗ β̂_(S_B) in orthonormal product bases, with R = 2^(−(n_A+n_B)/2) D_A C D_B for unimodular diagonal matrices D_A and D_B. Tr[(R R†)²] does not depend on the choice of orthonormal bases on each side. Since C is real, Tr[(R R†)²] = 2^(−2(n_A+n_B)) ‖D_A C Cᵀ D_A*‖²_F = 4^(−(n_A+n_B)) ‖C Cᵀ‖²_F. ∎

**Other orders of the parties.** Moving one consecutive block X past an adjacent block Y changes the qubit image by the register swap times (−1)^(P_X P_Y). On a state of total parity p, with Z the third party, (−1)^(P_X P_Y) = i^(P_X) i^(P_Y) i^(−(P_Z ⊕ p)), a product of local unitaries (the identity is in `fermion/DOSSIER.md`; the referee verified it, finding X1-27). So Z, and every purity, is the same for all six orders of the blocks.

**Gaussian states.** By Wick's theorem Tr(ρ γ_(a1) ⋯ γ_(a2k)) = (−i)^k Pf(Γ_S). With the Hermitian normalization, c_S = i^(k(2k−1)) (−i)^k Pf(Γ_S) = Pf(Γ_S), because k(2k − 1) − k = 2k(k − 1) is divisible by 4. So C[S_A, S_B] = Pf(Γ_(S_A ∪ S_B)). For parties whose modes are not consecutive, the fermionic convention relabels the indices, which permutes the rows and columns of Γ together. det K′ is invariant under that, so the statement holds as given.

## 3. Step 2: gluing two copies along B (Grassmann integration)

Let θ = (θ_A, θ_B) and η = (η_A, η_B) be two sets of Grassmann generators, one per Majorana index of A ∪ B. For a subset S, θ_S is the product in increasing order, and η_S^rev is the product in decreasing order.
- *Pfaffian expansion:* exp(½ θᵀΓθ) = Σ_S Pf(Γ_S) θ_S.
- *Reversal:* exp(−½ ηᵀΓη) = Σ_S Pf(−Γ_S) η_S = Σ_S Pf(Γ_S) η_S^rev, because Pf(−Γ_S) = (−1)^(|S|/2) Pf(Γ_S) and η_S^rev = (−1)^(|S|(|S|−1)/2) η_S = (−1)^(|S|/2) η_S for even |S|.

**Lemma 2.** Let P = C Cᵀ, so P[S_A, S′_A] = Σ_(S_B) Pf(Γ_(S_A ∪ S_B)) Pf(Γ_(S′_A ∪ S_B)). Put K = [[Γ, Π_B], [−Π_B, −Γ]] on the 2N variables (θ, η). Split them into Θ = (θ_A, η_A) and the B variables χ = (θ_B, η_B). Let M = K_ΘΘ − K_Θχ K_χχ⁻¹ K_χΘ. Then, for all S_A and S′_A,

  P[S_A, S′_A] = κ · (−1)^(|S′_A|(|S′_A|−1)/2) · Pf(K_χχ) · Pf(M_(S_A ⊔ S′_A)),  with κ = ε₂/ε₁ = ±1,

where ε₁ and ε₂ are the fixed signs of steps 1 and 4 of the proof. The proof shows that they do not depend on S_A, S′_A or Γ. With χ ordered (θ_B, η_B) and the Berezin measure normalized by ∫dχ χ_all = 1, ε₁ = (−1)^(n_B) and ε₂ = +1, so κ Pf(K_χχ) = +det(I − W²)^½ and the lemma takes the sign-free form P[S_A, S′_A] = det(I − W²)^½ · (−1)^(|S′_A|(|S′_A|−1)/2) · Pf(M_(S_A ⊔ S′_A)). (The referee computed these values with an explicit Grassmann algebra and Berezin integral, finding X3-04. Only squares enter Theorem 1.)

*Proof.*
1. **The pairing.** Put ω = Σ_(b∈B) θ_b η_b. For subsets S and T of B, the product θ_S η_T^rev exp(ω) integrates over all the B variables to ε₁·δ_(S,T).
   - If S = T, then θ_S η_S^rev = Π_(s∈S)(θ_s η_s): pull the innermost pair out, since an even element commutes with everything, and repeat. So the top-degree part is Π_(b∈B)(θ_b η_b) for every S, and the integral is a constant ε₁ = ±1 that depends only on the order of the measure.
   - If S ≠ T, some generator appears twice or is missing, and the top-degree part vanishes.
2. **Expansion.** exp(½ θᵀΓθ) exp(−½ ηᵀΓη) exp(ω) expands into terms Pf(Γ_(S_A ∪ S_B)) Pf(Γ_(S′_A ∪ T_B)) θ_(S_A) θ_(S_B) η_(T_B)^rev η_(S′_A)^rev exp(ω). Only terms with T_B = S_B survive the integration. In those, the block θ_(S_B) η_(S_B)^rev is even and moves freely. The A variables pass through the measure without sign, since it has an even number of differentials.
3. **The integral.** So the integral over χ equals ε₁ Σ P[S_A, S′_A] θ_(S_A) η_(S′_A)^rev = ε₁ Σ (−1)^(|S′_A|(|S′_A|−1)/2) P[S_A, S′_A] θ_(S_A) η_(S′_A).
4. **The Gaussian side.** The exponent is ½ ΦᵀKΦ with Φ = (θ, η); the term θ_b η_b gives K_(θ_b, η_b) = 1. The Gaussian Berezin integral with Grassmann sources gives ε₂ Pf(K_χχ) exp(½ ΘᵀMΘ) = ε₂ Pf(K_χχ) Σ_T Pf(M_T) Θ_T, with a fixed sign ε₂ = ±1. Its derivation: complete the square, with source J = K_Θχᵀ Θ entering as Jᵀχ. K_χχ = [[W, I], [−I, −W]] has det K_χχ = det(I − W²) ≥ 1, so it is invertible.
5. **Comparison.** With Θ ordered (θ_A, η_A), Θ_(S_A ⊔ S′_A) = θ_(S_A) η_(S′_A). Comparing coefficients gives P[S_A, S′_A] = (ε₂/ε₁) (−1)^(|S′_A|(|S′_A|−1)/2) Pf(K_χχ) Pf(M_(S_A ⊔ S′_A)), the lemma. ∎

The reversal is what makes the sign uniform. Without it, the pairing would carry (−1)^(|S_B|(|S_B|−1)/2), which depends on the summation variable and would spoil the identity.

## 4. Step 3: squaring and summing; Step 4: the paper's form

**Sum of squares.** By Lemma 2, P[S_A, S′_A]² = det(K_χχ) Pf(M_T)² with T = S_A ⊔ S′_A. For an antisymmetric matrix, Σ_T Pf(M_T)² = Σ_T det(M_T) = det(I + M): the sum of all principal minors, where the odd ones vanish. So

  ‖C Cᵀ‖²_F = det(K_χχ) det(I + M) = det(K + D),

where D is the identity on the Θ coordinates and 0 on χ (Schur complement over χ). In the (θ, η) block order, K + D = [[Π_A + Γ, Π_B], [−Π_B, Π_A − Γ]] = K′. With Lemma 1, Z = 4^(−(n_A+n_B)) det K′. ∎

**The paper's display.** Write K′ = Λ + σ_z ⊗ Γ with Λ = [[Π_A, Π_B], [−Π_B, Π_A]]:
1. Λ is orthogonal with det Λ = 1: on each coordinate it is the 2 × 2 identity (A) or [[0, 1], [−1, 0]] (B).
2. So ΛᵀK′ = I + Σ(I₂ ⊗ Γ) with Σ = [[Π_A, Π_B], [Π_B, −Π_A]], a symmetric involution.
3. Put Γ̃ = I₂ ⊗ Γ, which is antisymmetric. Then det K′ = det(I + ΣΓ̃) = det Σ · det(Σ + Γ̃).
4. Transposing, det(Σ + Γ̃) = det(Σ − Γ̃). So det K′ = det Σ · det(Σ − Γ̃) = det(I − ΣΓ̃) = det Q. ∎

**The Schur form, and positivity of each factor.** Reorder K′ to (A, A′, B, B′). Eliminating the two A blocks diag(I + X, I − X) gives det K′ = det(I − X²) · det [[−Uᵀ, I], [−I, −U]] = det(I + X)² det(I + UᵀU). Likewise det(I + Γ) = det(I + X) det(I − U). With 4^(n_A+n_B) E_A E_B E_C = det(I + X) det(I + W) det(I + Γ), this gives the ratio used throughout `CROSS-FAMILY.md`:

  Z / (E_A E_B E_C) = det(I + UUᵀ) / (det(I + W) det(I − U)).

Every factor here is at least 1, so nothing is singular anywhere on the closed contraction ball.

## 5. What depends on the convention, and what it changes downstream

- **Parity sectors:** both are covered (Lemma 1, step 1).
- **Orders of the parties:** all six orders of consecutive blocks give the same Z.
- **Non-consecutive parties:** the theorem computes the fermionic convention. The other convention puts Jordan–Wigner in the interleaved mode order and then groups the qubits by party; it gives a different number in general. In the control of `checks/theorem1_check.log` (one sampled family: 5 modes, parties (2,2,1)) it differs by up to 23%. The referee, relabelling the state vector itself, found differences up to 40% (median 16%) and exact agreement in 3 of 13 interleavings (finding X3-06). So the value differs in general; neither number is a bound. That convention is not covered, and paper 03's formula, which takes the fermionic convention (section 1), does not claim it.
- **Downstream: the conditions fall away.** Theorem G, Theorem H and its converse, and Propositions B, D, D′ and H′ in `CROSS-FAMILY.md` were stated "given the paper's Theorem 1". They now hold unconditionally, under the conventions of section 1.
- **Downstream: paper 03's Theorem 4.** Of the two gaps the Dec 20 frontier audit named in the proof, the determinant-to-contraction bridge is now closed. The audit writes: "The manuscript needs a complete proof of the determinant-to-contraction bridge and of the singular boundary of the reduction." (`4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/M12.md:3`). For the singular boundary, section 4 shows that every factor of the ratio is at least 1, so the ratio is continuous on the closed ball. That does not discharge the obligation the audit names: "the density/compactness argument yielding an exact dimension-preserving limit at singular (S), the resulting real skew contraction, and its pure Gaussian dilation" (`M12.md:14`). Continuity extends Theorem 4's inequality to singular S = Yᵀ(I + XᵀX)⁻¹Y once the states with S invertible are shown to be dense; that is true when the one-mode party is labelled B, but it is not written here. The exact reduction at singular S is still open. So is the case M_A < M_B: there S has rank at most 2M_A < 2M_B for every state, so the invertibility hypothesis of the Lean reduction (`GeneralDimensionReduction.lean:242-258` in paper 03's package) fails everywhere, not only on a boundary (finding X3-03). The reduction of Theorem 4 to its normal form is not re-examined here.

## 6. Checks (script checks, not proofs; `checks/theorem1_check.log`)

| Step | What was compared | Cases | Largest difference |
|---|---|---|---|
| Lemma 1 | Z from state vectors against 4^(−(n_A+n_B)) ‖CCᵀ‖²_F, with brute-force Pfaffians | 30 states, both parities | relative 2.4·10⁻¹⁵ |
| Lemma 2 | \|P[S,S′]\| against \|Pf(K_χχ) Pf(M_T)\|, and the sign pattern (one κ = ±1 times the column sign) | every entry of the same 30 states | 4.4·10⁻¹⁶; sign pattern exact in every state |
| Step 3 | det(K_χχ) det(I + M) against det K′ | same | relative 8.9·10⁻¹⁶ |
| Step 4 | det K′ against det Q | same | relative 4.4·10⁻¹⁶ |
| Theorem 1 | Z from state vectors against 2^(−2(n_A+n_B)) det K′, all six ordered choices of A and B among the blocks | 240 cases, up to 7 modes, both parities | relative 7.1·10⁻¹⁵ |
| Fermionic convention | non-consecutive parties, relabeled | 12 states | relative 7.6·10⁻¹⁵ |
| Control | interleaved Jordan–Wigner order, qubits grouped by party | 12 states | differs by up to 23% |

The state vectors are built by Givens rotations (`checks/fastgauss.py`) or as the top eigenvector of Σ Γ_ab iγ_aγ_b, and Z is computed directly from the qubit tensor. No step uses paper 03's formula.

**Audit X3's separate checks** (the referee's own code, `audit-X3/x3/`, scripts t31 to t39):

| Step | What was compared | Cases | Largest difference |
|---|---|---|---|
| Lemma 1 on non-Gaussian states | Z against 4^(−(n_A+n_B)) ‖CCᵀ‖²_F with c_S = ⟨ψ\|γ̃_S\|ψ⟩, paper 03's literal contraction (`main.tex:32`) as reference | 24 definite-parity states, six partitions | relative 1.6·10⁻¹⁵; with indefinite parity the identity fails by up to 54% |
| c_S = Pf(Γ_S) | Wick normalization | 16 Gaussian states | 3.8·10⁻¹⁵ |
| Lemma 2 | every coefficient, with an explicit Grassmann algebra and Berezin integral; Steps 2 to 4 exactly in rationals | 12 states in four partitions; 11 integer antisymmetric matrices | 10⁻¹⁶; exact |
| Theorem 1 | against the literal contraction, with states built differently (sector ground states of random quadratic Hamiltonians) | 240 cases, ten partitions, up to 6 modes, both parities, all ordered (A, B) | relative 6.2·10⁻¹⁵ |
| Non-consecutive parties | the state relabelled by an explicit fermionic mode permutation | 13 states | 2.9·10⁻¹⁵ |
| Canonical-purification identity | the literature's determinant against det K′ | 240 contractions; 168 state cases | 2.7·10⁻¹⁵; 6.9·10⁻¹⁵ |

A scratch copy of `checks/theorem1_check.py` reproduced the committed log byte for byte (finding X3-11).

## 7. Priority, as far as checked

Corrected after audit X3 (findings X3-01, X3-02, X3-07, X3-12, X3-13). Lookups marked "the referee's" were not rechecked here; arXiv 2612.38483 was.

- **An equivalent general closed form came earlier.**
  - Berthière and Parez (arXiv 2307.11009, 2023), for number-conserving states, through the canonical purification's correlation matrix.
  - Liu et al. (arXiv 2410.08284, App. C, 2024), for general Gaussian states with pairing: Z = (Tr ρ²)² Tr ρ²_AA*, with Tr ρ²_AA* an explicit determinant of the AA* block of the purification covariance (their Eqs. (C8) to (C13); the referee's reading).
  - Anegawa, Miyata, Suzuki and Tamaoka (arXiv 2612.38483, v1 of 23 Dec 2026: after paper 03, before this proof), §4.1: the same canonical-purification determinant for general Gaussian states (Eqs. (4.36), (4.65), (4.103), (4.104)). It is derived from the site-basis (Jordan–Wigner) vectorization, with an antiunitary copy map and a descending auxiliary mode order chosen so that the purification stays Gaussian (their Eq. (4.57) and the text after it). Its Eq. (4.58) writes ρ_AA′ as a sum over B of products X X*, the realignment product, and its footnote 9 says that for non-contiguous blocks the Jordan–Wigner and fermionic partial traces can give different reduced density matrices.
  - Yang, Falstin and Dai (arXiv 2612.23129, §II, Dec 2026), for number-conserving states, and in the continuum with the spin structure inherited from the gluing.

  The referee proved that the canonical-purification determinant equals 4^(−(n_A+n_B)) det K′ identically (section 1, second remark). So the earlier evaluations compute the same function; what no earlier source gives, as far as checked, is paper 03's 2N × 2N form with a complete proof.
- **The reflected-entropy bridge is older than first cited.** GM₂ = ½ (S_R^(2,2) − I₂) = ½ h₂,₂, with the AA* reduced state built from the realignment, is in Berthière and Parez (arXiv 2307.11009, Eqs. (14) and (15)) and in Liu et al. (arXiv 2410.08284, Eq. (8) and (B6), citing arXiv 2211.16045 and 2212.11978) (the referee's lookups). It is also in Iizuka, Miyata and Nishida (arXiv 2507.15262), in Berthière and Gaudin (Phys. Rev. D 113, 065029, 2026), as the Dec 20 audit found (`M12.md`), and in arXiv 2612.38483, Eq. (4.31).
- **Paper 03 stated the closed form on Dec 19.** Its proof (`main.tex:99-116`) asserts the Pfaffian expansion (`main.tex:101`); never defines the matrix M₀ of its Pfaffian ratio or the order of its Grassmann blocks (`main.tex:105`); asserts the crossing sign and the Neveu–Schwarz choice (`main.tex:103`); and leaves the branch of the square root open (`main.tex:116`). The Dec 20 audit found it incomplete, and the referee agrees independently (finding X3-13). arXiv 2612.15680, §10 (9 Dec 2026), only says that an analogous determinant formula exists (the referee's lookup).
- **Two complete proofs the same night.** the visual atlas session (branch `claude/obelisk-visual-atlas-20270101`) proved the same theorem independently, 106 seconds earlier: `deep-pass-20261222/visual-atlas/GAUSSIAN.md` at `e99629536` (01:10:20 UTC), Theorem 1, in the form Z = E_C² det ½(1 + 𝒪_A𝒪_Aᵀ) = 4^(−n) det(J − 1 ⊗ Γ) with 𝒪 = (1 + Γ)(1 − Γ)⁻¹ and J = σ_z ⊗ P_A + σ_x ⊗ P_B (found by audit N22). This proof came at 01:12:06 UTC (`97ffaa1a7`). As far as checked, no complete proof predates these two; audit X3's finding X3-13, which says none predates this one, missed the atlas note.
- **New here, as far as checked:** one of those two complete proofs of paper 03's specific 2N × 2N form, directly from the replica contraction, with both parity sectors, all orders of the parties and the non-consecutive convention made explicit.
  - Lemma 1 is paper 03's own first step (`main.tex:99-102`), proved here: that proof is what the Dec 20 audit asked for (`M12.md:14`). Its idea has an antecedent in arXiv 0706.2480, Sec. III (section 2).
  - The different route is the gluing step: Lemma 2, a two-copy gluing with a reversed second copy, with the principal-minor identity (Step 3). It replaces the paper's four-copy Pfaffian and its square-root step.
  - A control shows which convention the formula computes.

  The proof uses only standard tools: Wick's theorem, Berezin integration and Schur complements.

## 8. Evidence roles

| Item | Written proof | Script check | Lean | Native `.obl` |
|---|---|---|---|---|
| Lemma 1 | here | 30 states | none | none |
| Lemma 2 and Step 3 | here | every entry of 30 states | none | none |
| det K′ = det Q | here (four lines) | 30 states | none | none |
| Theorem 1 | here | 240 + 12 cases | none | none |

Audit X3 rechecked every row above with separate code (section 6), and the second proof through the canonical purification (section 1) is a written chain checked by script.

Paper 03's package reports Lean checks of related finite identities. They were not rebuilt here, and they do not cover the general theorem (`M12.md`, "Residual proof and publication risks").
