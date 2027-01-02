import Mathlib
/-! Why four ways, on states. `m` involutions, each two anticommuting, on a complex space of dimension `N`.
If what they tell is the same for every state (no state is singled out), then `m = N + 1`, and so `(m, N)` is `(3, 2)` or `(5, 4)`. -/
open Matrix Finset
open scoped ComplexOrder
namespace States
variable {d : Type*} [Fintype d] [DecidableEq d]

/-- The mean answer of `A` on the vector `v` (not divided by the length). -/
noncomputable def q (A : Matrix d d ℂ) (v : d → ℂ) : ℂ := star v ⬝ᵥ A *ᵥ v

noncomputable def e (j : d) : d → ℂ := Pi.single j 1
noncomputable def z : Fin 4 → ℂ := ![1, Complex.I, -1, -Complex.I]

theorem form (A : Matrix d d ℂ) (j k : d) (a b : ℂ) :
    star (a • e j) ⬝ᵥ A *ᵥ (b • (e k : d → ℂ)) = star a * b * A j k := by
  simp only [e, star_smul, smul_dotProduct, mulVec_smul, dotProduct_smul, mulVec_single, smul_eq_mul]
  have : (star (Pi.single j (1 : ℂ)) : d → ℂ) = Pi.single j 1 := by
    ext i; by_cases h : i = j
    · subst h; simp
    · simp [Pi.single_eq_of_ne h]
  rw [this, single_dotProduct]; simp; ring

theorem q_one (A : Matrix d d ℂ) (j : d) : q A (e j) = A j j := by
  have := form A j j 1 1; simpa [q] using this

theorem q_two (A : Matrix d d ℂ) (j k : d) (c : ℂ) :
    q A ((1 : ℂ) • e j + c • e k) = A j j + star c * c * A k k + c * A j k + star c * A k j := by
  unfold q
  rw [star_add, add_dotProduct, mulVec_add, dotProduct_add, dotProduct_add, form, form, form, form]
  simp; ring

/-- Four states for each pair add up to a trace. -/
theorem q_four (A : Matrix d d ℂ) (j k : d) :
    ∑ r, q A ((1 : ℂ) • e j + z r • e k) ^ 2 = 4 * (A j j + A k k) ^ 2 + 8 * (A j k * A k j) := by
  simp only [q_two, Fin.sum_univ_four, z]
  simp only [cons_val_zero, cons_val_one, head_cons, cons_val_two, tail_cons, cons_val_three]
  have i2 : Complex.I ^ 2 = -1 := Complex.I_sq
  simp only [star_one, star_neg, Complex.star_def, Complex.conj_I]
  ring_nf
  simp only [i2, show Complex.I ^ 4 = 1 by rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, i2]; norm_num,
    show Complex.I ^ 3 = -Complex.I by rw [pow_succ, i2]; ring]
  ring

/-- **The finite mean.** Over a fixed finite list of states the squared answers add up to two traces. -/
theorem mean (A : Matrix d d ℂ) :
    ∑ j, ∑ k, ∑ r, q A ((1 : ℂ) • e j + z r • e k) ^ 2 - 8 * (Fintype.card d : ℂ) * ∑ j, q A (e j) ^ 2
      = 8 * (A.trace ^ 2 + (A * A).trace) := by
  simp only [q_four, q_one]
  have h1 : ∑ j, ∑ k, (4 * (A j j + A k k) ^ 2 + 8 * (A j k * A k j))
      = 8 * (Fintype.card d : ℂ) * ∑ j, A j j ^ 2 + 8 * (∑ j, A j j) ^ 2 + 8 * ∑ j, ∑ k, A j k * A k j := by
    have : ∀ j k, 4 * (A j j + A k k) ^ 2 + 8 * (A j k * A k j)
        = 4 * A j j ^ 2 + 4 * A k k ^ 2 + 8 * (A j j * A k k) + 8 * (A j k * A k j) := by intro j k; ring
    simp only [this, sum_add_distrib, ← mul_sum, sum_const, card_univ, nsmul_eq_mul]
    rw [sq (∑ j, A j j), sum_mul_sum]
    simp only [← mul_sum]; ring
  rw [h1]
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]; ring

/-- If what the `m` questions tell is `C` for every state, then `m = C (N + 1)`. -/
theorem count {m : ℕ} (G : Fin m → Matrix d d ℂ) (hs : ∀ i, G i * G i = 1) (ht : ∀ i, (G i).trace = 0)
    (hd : 0 < Fintype.card d) (C : ℂ) (h : ∀ v, ∑ i, q (G i) v ^ 2 = C * q 1 v ^ 2) :
    (m : ℂ) = C * (Fintype.card d + 1) := by
  have h1 := mean (1 : Matrix d d ℂ)
  have h2 : ∑ i, (∑ j : d, ∑ k : d, ∑ r, q (G i) ((1 : ℂ) • e j + z r • e k) ^ 2
      - 8 * (Fintype.card d : ℂ) * ∑ j : d, q (G i) (e j) ^ 2) = ∑ _i : Fin m, 8 * (Fintype.card d : ℂ) := by
    refine sum_congr rfl fun i _ => ?_
    rw [mean, ht, hs, trace_one]; ring
  rw [sum_sub_distrib, ← mul_sum] at h2
  have s1 : ∑ i, ∑ j : d, ∑ k : d, ∑ r, q (G i) ((1 : ℂ) • e j + z r • e k) ^ 2
      = C * ∑ j : d, ∑ k : d, ∑ r, q (1 : Matrix d d ℂ) ((1 : ℂ) • e j + z r • e k) ^ 2 := by
    rw [sum_comm, mul_sum]; refine sum_congr rfl fun j _ => ?_
    rw [sum_comm, mul_sum]; refine sum_congr rfl fun k _ => ?_
    rw [sum_comm, mul_sum]; exact sum_congr rfl fun r _ => h _
  have s2 : ∑ i, ∑ j : d, q (G i) (e j) ^ 2 = C * ∑ j : d, q (1 : Matrix d d ℂ) (e j) ^ 2 := by
    rw [sum_comm, mul_sum]; exact sum_congr rfl fun j _ => h _
  rw [s1, s2] at h2
  have h3 : C * (8 * ((1 : Matrix d d ℂ).trace ^ 2 + ((1 : Matrix d d ℂ) * 1).trace)) = m * (8 * Fintype.card d) := by
    rw [← h1, mul_sub]; rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at h2; rw [← h2]; ring
  rw [mul_one, trace_one] at h3
  have hN : (Fintype.card d : ℂ) ≠ 0 := by exact_mod_cast hd.ne'
  have : (8 * (Fintype.card d : ℂ)) * (m : ℂ) = (8 * (Fintype.card d : ℂ)) * (C * (Fintype.card d + 1)) := by
    linear_combination -h3
  exact mul_left_cancel₀ (mul_ne_zero (by norm_num) hN) this

/-- Anticommuting with an involution: no trace. -/
theorem no_trace (A B : Matrix d d ℂ) (hB : B * B = 1) (h : A * B = -(B * A)) : A.trace = 0 := by
  have h1 : (B * A * B).trace = A.trace := by rw [mul_assoc, trace_mul_comm, mul_assoc, hB, mul_one]
  have h2 : B * A * B = -A := by rw [mul_assoc, h, mul_neg, ← mul_assoc, hB, one_mul]
  rw [h2, trace_neg] at h1
  have : (2 : ℂ) * A.trace = 0 := by linear_combination -h1
  simpa using this

/-- There is a state that is sure of the first question, and it says nothing on the others. So `C = 1`. -/
theorem sure {m : ℕ} (G : Fin m → Matrix d d ℂ) (hm : 2 ≤ m) (hH : ∀ i, (G i).IsHermitian)
    (hs : ∀ i, G i * G i = 1) (ha : ∀ i j, i ≠ j → G i * G j = -(G j * G i)) (hd : 0 < Fintype.card d)
    (C : ℂ) (h : ∀ v, ∑ i, q (G i) v ^ 2 = C * q 1 v ^ 2) : C = 1 := by
  let i0 : Fin m := ⟨0, by omega⟩
  let i1 : Fin m := ⟨1, by omega⟩
  have h01 : i0 ≠ i1 := by simp [i0, i1, Fin.ext_iff]
  have hne : G i0 ≠ -1 := by
    intro hc; have := ha i0 i1 h01; rw [hc] at this
    have h2 : G i1 = 0 := by
      have h3 : G i1 = -G i1 := by simpa using this.symm
      ext a b; have h4 := congrFun (congrFun h3 a) b
      simp only [neg_apply, zero_apply] at h4 ⊢
      have : (2 : ℂ) * G i1 a b = 0 := by linear_combination h4
      simpa using this
    have h5 := hs i1; rw [h2, zero_mul] at h5
    obtain ⟨x⟩ := Fintype.card_pos_iff.1 hd
    have := congrFun (congrFun h5 x) x; simp at this
  obtain ⟨u, hu⟩ : ∃ u : d → ℂ, u + G i0 *ᵥ u ≠ 0 := by
    by_contra hc; push_neg at hc; apply hne
    ext a b
    have := congrFun (hc (Pi.single b 1)) a
    simp only [Pi.add_apply, mulVec_single, mul_one, Pi.zero_apply] at this
    rw [neg_apply, one_apply]
    by_cases hab : a = b
    · subst hab; rw [Pi.single_eq_same] at this; rw [if_pos rfl]; linear_combination this
    · rw [Pi.single_eq_of_ne hab] at this; rw [if_neg hab]; linear_combination this
  set v := u + G i0 *ᵥ u
  have fv : G i0 *ᵥ v = v := by
    simp only [v, mulVec_add, mulVec_mulVec, hs, one_mulVec]; rw [add_comm]
  have sv : star v ᵥ* G i0 = star v := by
    have := congrArg star fv; rw [star_mulVec, (hH i0).eq] at this; exact this
  have q0 : q (G i0) v = q 1 v := by unfold q; rw [fv, one_mulVec]
  have qi : ∀ i, i ≠ i0 → q (G i) v = 0 := by
    intro i hi
    have h1 : q (G i) v = -q (G i) v := by
      calc q (G i) v = (star v ᵥ* G i0) ⬝ᵥ G i *ᵥ (G i0 *ᵥ v) := by rw [sv, fv]; rfl
        _ = star v ⬝ᵥ (G i0 * G i * G i0) *ᵥ v := by
            rw [← dotProduct_mulVec, mulVec_mulVec, mulVec_mulVec, mul_assoc]
        _ = -q (G i) v := by
            rw [ha i0 i hi.symm, neg_mul, mul_assoc, hs, mul_one, neg_mulVec, dotProduct_neg]; rfl
    have : (2 : ℂ) * q (G i) v = 0 := by linear_combination h1
    simpa using this
  have hv := h v
  rw [Finset.sum_eq_single i0 (fun i _ hi => by rw [qi i hi]; ring) (by simp), q0] at hv
  have qn : q 1 v ≠ 0 := by
    unfold q; rw [one_mulVec]; intro hc; exact hu (dotProduct_star_self_eq_zero.1 hc)
  have : (q 1 v) ^ 2 * (C - 1) = 0 := by linear_combination -hv
  rcases mul_eq_zero.1 this with h | h
  · exact absurd (pow_eq_zero_iff (by norm_num) |>.1 h) qn
  · linear_combination h

/-- **No state singled out: one question more than there are sure answers.** -/
theorem one_more {m : ℕ} (G : Fin m → Matrix d d ℂ) (hm : 2 ≤ m) (hH : ∀ i, (G i).IsHermitian)
    (hs : ∀ i, G i * G i = 1) (ha : ∀ i j, i ≠ j → G i * G j = -(G j * G i)) (hd : 0 < Fintype.card d)
    (C : ℂ) (h : ∀ v, ∑ i, q (G i) v ^ 2 = C * q 1 v ^ 2) : m = Fintype.card d + 1 := by
  have h1 := sure G hm hH hs ha hd C h
  have ht : ∀ i, (G i).trace = 0 := by
    intro i
    obtain ⟨j, hj⟩ : ∃ j : Fin m, i ≠ j := by
      by_cases hi : i = ⟨0, by omega⟩
      · exact ⟨⟨1, by omega⟩, by rw [hi]; simp [Fin.ext_iff]⟩
      · exact ⟨_, hi⟩
    exact no_trace _ (G j) (hs j) (ha i j hj)
  have := count G hs ht hd C h
  rw [h1, one_mul] at this; exact_mod_cast this

/-! ### How large the space must be -/
open Module in
/-- `m` involutions, each two anticommuting, need a space of at least `2 ^ (m / 2)` dimensions. -/
theorem room : ∀ (n : ℕ) (V : Type) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [Nontrivial V]
    (m : ℕ) (_ : m / 2 = n) (G : Fin m → V →ₗ[ℂ] V) (_ : ∀ i x, G i (G i x) = x)
    (_ : ∀ i j, i ≠ j → ∀ x, G i (G j x) = -G j (G i x)), 2 ^ n ≤ finrank ℂ V := by
  intro n
  induction n with
  | zero => intro V _ _ _ _ m _ G _ _; simpa using finrank_pos (R := ℂ) (M := V)
  | succ n ih =>
    intro V _ _ _ _ m hm G hs ha
    let i0 : Fin m := ⟨0, by omega⟩
    let i1 : Fin m := ⟨1, by omega⟩
    have h01 : i0 ≠ i1 := by simp [i0, i1, Fin.ext_iff]
    let P : Submodule ℂ V := LinearMap.ker (G i0 - LinearMap.id)
    let M : Submodule ℂ V := LinearMap.ker (G i0 + LinearMap.id)
    have mP : ∀ x, x ∈ P ↔ G i0 x = x := by intro x; simp [P, sub_eq_zero]
    have mM : ∀ x, x ∈ M ↔ G i0 x = -x := by intro x; simp [M, add_eq_zero_iff_eq_neg]
    have hc : IsCompl P M := by
      rw [isCompl_iff, Submodule.disjoint_def, codisjoint_iff]
      constructor
      · intro x h1 h2; rw [mP] at h1; rw [mM, h1] at h2
        have : (2 : ℂ) • x = 0 := by rw [two_smul]; nth_rewrite 1 [h2]; simp
        simpa using this
      · rw [eq_top_iff]; intro x _
        rw [Submodule.mem_sup]
        refine ⟨(1/2 : ℂ) • (x + G i0 x), ?_, (1/2 : ℂ) • (x - G i0 x), ?_, ?_⟩
        · rw [mP, LinearMap.map_smul, LinearMap.map_add, hs, add_comm]
        · rw [mM, LinearMap.map_smul, LinearMap.map_sub, hs, ← smul_neg, neg_sub]
        · rw [← smul_add, add_add_sub_cancel, ← two_smul ℂ x, smul_smul]; norm_num
    have hPM : finrank ℂ P = finrank ℂ M := by
      refine LinearEquiv.finrank_eq (LinearEquiv.ofLinear
        ((G i1).restrict (p := P) (q := M) (fun x hx => ?_)) ((G i1).restrict (p := M) (q := P) (fun x hx => ?_)) ?_ ?_)
      · rw [mM, ha i0 i1 h01, (mP x).1 hx]
      · rw [mP, ha i0 i1 h01, (mM x).1 hx, LinearMap.map_neg, neg_neg]
      · ext x; simp [LinearMap.restrict_apply, hs]
      · ext x; simp [LinearMap.restrict_apply, hs]
    have hsum : finrank ℂ P + finrank ℂ M = finrank ℂ V := Submodule.finrank_add_eq_of_isCompl hc
    have hpos : 0 < finrank ℂ P := by have := finrank_pos (R := ℂ) (M := V); omega
    haveI : Nontrivial P := finrank_pos_iff.1 hpos
    let g : Fin (m - 2) → Fin m := fun a => ⟨a + 2, by omega⟩
    have g0 : ∀ a, i0 ≠ g a := by intro a; simp [i0, g, Fin.ext_iff]
    have g1 : ∀ a, i1 ≠ g a := by intro a; simp [i1, g, Fin.ext_iff]
    have gi : ∀ a b, a ≠ b → g a ≠ g b := by intro a b h; simpa [g, Fin.ext_iff] using h
    have hT : ∀ a, ∀ x ∈ P, (Complex.I • (G i1 ∘ₗ G (g a))) x ∈ P := by
      intro a x hx
      rw [mP]; simp only [LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.map_smul]
      rw [ha i0 i1 h01, ha i0 (g a) (g0 a), (mP x).1 hx, LinearMap.map_neg, neg_neg]
    have := ih P (m - 2) (by omega) (fun a => (Complex.I • (G i1 ∘ₗ G (g a))).restrict (hT a)) (by
        intro a x; apply Subtype.ext
        simp only [LinearMap.restrict_apply, LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.map_smul, smul_smul, Complex.I_mul_I]
        rw [ha (g a) i1 (g1 a).symm, hs, LinearMap.map_neg, hs]; simp) (by
        intro a b hab x; apply Subtype.ext
        simp only [LinearMap.restrict_apply, LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.map_smul, smul_smul, Complex.I_mul_I,
          Submodule.coe_neg]
        rw [ha (g a) i1 (g1 a).symm, ha (g b) i1 (g1 b).symm, LinearMap.map_neg, hs, LinearMap.map_neg, hs, ha (g a) (g b) (gi a b hab)]; simp)
    rw [pow_succ]; omega

/-- **Three questions on two, or five on four.** If no state is singled out, there are two or four ways from a thing. -/
theorem three_or_five {n m : ℕ} (G : Fin m → Matrix (Fin n) (Fin n) ℂ) (hm : 2 ≤ m) (hH : ∀ i, (G i).IsHermitian)
    (hs : ∀ i, G i * G i = 1) (ha : ∀ i j, i ≠ j → G i * G j = -(G j * G i)) (hn : 0 < n)
    (C : ℂ) (h : ∀ v, ∑ i, q (G i) v ^ 2 = C * q 1 v ^ 2) : (m = 3 ∧ n = 2) ∨ (m = 5 ∧ n = 4) := by
  have h1 := one_more G hm hH hs ha (by simpa using hn) C h
  rw [Fintype.card_fin] at h1
  haveI : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have h2 := room (m / 2) (Fin n → ℂ) m rfl (fun i => Matrix.toLin' (G i))
    (fun i x => by simp [Matrix.toLin'_apply, Matrix.mulVec_mulVec, hs])
    (fun i j hij x => by simp only [Matrix.toLin'_apply, Matrix.mulVec_mulVec]; rw [ha i j hij, Matrix.neg_mulVec])
  rw [Module.finrank_fin_fun] at h2
  have gr : ∀ k, 3 ≤ k → 2 * k + 1 < 2 ^ k := by
    intro k hk; induction k, hk using Nat.le_induction with
    | base => norm_num
    | succ k _ ih => rw [pow_succ]; omega
  have hk : m / 2 < 3 := by
    by_contra hc; push_neg at hc; have := gr _ hc; omega
  have : m ≤ 5 := by omega
  interval_cases m <;> simp at h2 <;> omega

/-- And so it is, for two: -/
theorem two_even (v : Fin 2 → ℂ) :
    q !![0, 1; 1, 0] v ^ 2 + q !![0, -Complex.I; Complex.I, 0] v ^ 2 + q !![1, 0; 0, -1] v ^ 2 = q 1 v ^ 2 := by
  simp [q, dotProduct, mulVec, Fin.sum_univ_two]
  ring_nf; simp only [Complex.I_sq]; ring

/-- and for four (five anticommuting involutions on four states). -/
theorem four_even (v : Fin 4 → ℂ) :
    q !![0, 0, 0, 1; 0, 0, 1, 0; 0, 1, 0, 0; 1, 0, 0, 0] v ^ 2
    + q !![0, 0, 0, -Complex.I; 0, 0, Complex.I, 0; 0, -Complex.I, 0, 0; Complex.I, 0, 0, 0] v ^ 2
    + q !![0, 0, 1, 0; 0, 0, 0, -1; 1, 0, 0, 0; 0, -1, 0, 0] v ^ 2
    + q !![0, 0, -Complex.I, 0; 0, 0, 0, -Complex.I; Complex.I, 0, 0, 0; 0, Complex.I, 0, 0] v ^ 2
    + q !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, -1, 0; 0, 0, 0, -1] v ^ 2 = q 1 v ^ 2 := by
  simp [q, dotProduct, mulVec, Fin.sum_univ_four]
  ring_nf; simp only [Complex.I_sq]; ring

end States
#print axioms States.mean
#print axioms States.one_more
#print axioms States.room
#print axioms States.three_or_five
#print axioms States.two_even
#print axioms States.four_even
