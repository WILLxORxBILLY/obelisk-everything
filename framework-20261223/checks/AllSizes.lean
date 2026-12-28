import Mathlib
/-! The chain's steps proved for every size (framework session, Dec 24). Mathlib v4.15.0. -/
open Function

/-! Step 19 (all types): symmetry is recovery. Q is constant on R's fibres exactly when every
permutation that preserves R preserves Q. No finiteness needed: one swap per pair. -/
theorem recover_iff_perm_invariant {X Y W : Type*} [DecidableEq X] (Q : X → Y) (R : X → W) :
    (∀ x y, R x = R y → Q x = Q y) ↔ (∀ g : Equiv.Perm X, R ∘ g = R → Q ∘ g = Q) := by
  constructor
  · intro h g hg
    funext x
    exact h _ _ (congrFun hg x)
  · intro h x y hxy
    have hg : R ∘ (Equiv.swap x y) = R := by
      funext z
      simp only [comp_apply]
      rcases eq_or_ne z x with rfl | hzx
      · simp [hxy]
      · rcases eq_or_ne z y with rfl | hzy
        · simp [hxy]
        · simp [Equiv.swap_apply_of_ne_of_ne hzx hzy]
    have := congrFun (h _ hg) x
    simpa using this.symm

/-! Steps 44 and 47b (every module over GF(2), every symmetric alternating form). -/
section turns
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

def T (a x : M) : M := x + (B x a) • a

lemma two_smul_zero (c : ZMod 2) (v : M) : c • v + c • v = 0 := by
  rw [← add_smul]; have : c + c = 0 := by fin_cases c <;> decide
  rw [this, zero_smul]

/-- Step 44: the crossing law, for every size. -/
theorem crossing_law (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0) (a q x : M) :
    T B a (T B q (T B a x)) = T B (T B a q) x := by
  simp only [T, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, halt]
  rw [hsymm q a]
  have h2 : ∀ c : ZMod 2, c + c = 0 := by intro c; fin_cases c <;> decide
  simp only [add_smul, mul_smul, smul_add, mul_zero, add_zero, zero_smul]
  match_scalars <;> ring_nf <;> reduce_mod_char

/-- Step 47b: a turn by an actor silent to x commutes with adding x. -/
theorem turn_add_silent (b a x : M) (h : B x b = 0) : T B b (a + x) = T B b a + x := by
  simp only [T, map_add, LinearMap.add_apply, h, add_zero]; abel
end turns

/-! Step 12 (every ring where 2 is a unit, scaled form): anticommuting involutions give the
half law. (1+A)(1+B)(1+A) = 2(1+A), i.e. PQP = P/2 for P = (1+A)/2, Q = (1+B)/2. -/
theorem half_law {R : Type*} [Ring R] (A B : R) (hA : A * A = 1) (hAB : A * B = -(B * A)) :
    (1 + A) * (1 + B) * (1 + A) = (1 + A) + (1 + A) := by
  have h1 : A * B * A = -B := by rw [hAB, neg_mul, mul_assoc, hA, mul_one]
  have e : (1 + A) * (1 + B) * (1 + A) = 1 + A + B + B * A + A + A * A + A * B + A * B * A := by
    noncomm_ring
  rw [e, h1, hA, hAB]; abel

/-! Step 9 (every finite list of replies): the cone identity and its sign. -/
theorem cone_identity (A B D : ℝ) : (A + D)^2 - (2*B)^2 - (A - D)^2 = 4 * (A*D - B^2) := by ring
theorem cone_nonneg {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i * b i)^2 ≤ (∑ i ∈ s, a i ^ 2) * (∑ i ∈ s, b i ^ 2) :=
  Finset.sum_mul_sq_le_sq_mul_sq s a b

/-! Steps 13 and 16 (every probability): δ = 1 − m², and the Fisher coefficient is 1/δ. -/
theorem delta_eq (p : ℝ) : 4 * p * (1 - p) = 1 - (1 - 2*p)^2 := by ring
theorem fisher_eq (m : ℝ) (h1 : 1 + m ≠ 0) (h2 : 1 - m ≠ 0) :
    (1/4) / ((1 + m)/2) + (1/4) / ((1 - m)/2) = 1 / (1 - m^2) := by
  have h3 : 1 - m^2 ≠ 0 := by
    have : 1 - m^2 = (1 + m) * (1 - m) := by ring
    rw [this]; exact mul_ne_zero h1 h2
  field_simp; ring

/-! Step 39 (every biadditive sign): the cocycle law, and B as its antisymmetric part. -/
theorem cocycle {M G : Type*} [AddCommGroup M] [AddCommGroup G] (c : M →+ M →+ G) (a b d : M) :
    c a b + c (a + b) d = c b d + c a (b + d) := by
  simp only [map_add, AddMonoidHom.add_apply]; abel

/-! Step 2 (every n): the constant is in the XOR span of K_n's rows exactly when n is even. -/
theorem constant_in_Kn (n : ℕ) :
    (∃ c : Fin n → ZMod 2, ∀ j, ∑ i, c i * (if i = j then 0 else 1) = 1) ↔ Even n := by
  constructor
  · rintro ⟨c, hc⟩
    have key : ∀ j, (∑ i, c i) - c j = 1 := by
      intro j
      have := hc j
      rw [← this]
      simp [mul_ite, mul_zero, mul_one, Finset.sum_ite, Finset.filter_ne']
    by_contra hodd
    rw [Nat.not_even_iff_odd] at hodd
    -- all c j are equal to S - 1
    have hconst : ∀ j, c j = (∑ i, c i) - 1 := by
      intro j; have := key j; rw [sub_eq_iff_eq_add] at this; rw [this]; ring
    have hS : (∑ i, c i) = (n : ZMod 2) * ((∑ i, c i) - 1) := by
      conv_lhs => rw [Finset.sum_congr rfl (fun i _ => hconst i)]
      simp [Finset.sum_const, nsmul_eq_mul]
    have hn : (n : ZMod 2) = 1 := by
      rcases hodd with ⟨k, rfl⟩; push_cast; simp [show (2 : ZMod 2) = 0 from rfl]
    rw [hn, one_mul] at hS
    have h' := hS.symm
    rw [sub_eq_self] at h'
    exact one_ne_zero h'
  · rintro ⟨k, rfl⟩
    refine ⟨fun _ => 1, fun j => ?_⟩
    simp only [one_mul, Finset.sum_ite, Finset.sum_const_zero, zero_add, Finset.sum_const,
      Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, mul_one]
    have : ((k + k - 1 : ℕ) : ZMod 2) = 1 := by
      rcases Nat.eq_zero_or_pos k with rfl | hk
      · exact absurd j.2 (by simp)
      · have : k + k - 1 = 2 * (k - 1) + 1 := by omega
        rw [this]; push_cast; simp [show (2 : ZMod 2) = 0 from rfl]
    exact this

#print axioms recover_iff_perm_invariant
#print axioms crossing_law
#print axioms turn_add_silent
#print axioms half_law
#print axioms cone_identity
#print axioms cone_nonneg
#print axioms delta_eq
#print axioms fisher_eq
#print axioms cocycle
#print axioms constant_in_Kn
