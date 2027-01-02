import Mathlib
/-! # Observers compare. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026.
eta = diag(-1,1,1,1). An observer is a direction u with eta(u,u) = -1. For a symmetric tensor S, S(u,u) is what u finds
(the energy density, when S is the matter tensor). Obelisk starts from comparison, so ask what two observers can compare. -/
open Matrix
namespace Observers
abbrev V := Fin 4 → ℝ
abbrev T4 := Matrix (Fin 4) (Fin 4) ℝ
def eta : T4 := Matrix.diagonal ![-1, 1, 1, 1]
/-- what the observer u finds -/
def finds (S : T4) (u : V) : ℝ := ∑ i, ∑ j, S i j * u i * u j
def Observer (u : V) : Prop := finds eta u = -1
theorem finds_eta (u : V) : finds eta u = -(u 0) ^ 2 + (u 1) ^ 2 + (u 2) ^ 2 + (u 3) ^ 2 := by
  simp [finds, eta, Fin.sum_univ_four, Matrix.diagonal]; ring
theorem finds_sub (S T : T4) (k : ℝ) (u : V) : finds (S - k • T) u = finds S u - k * finds T u := by
  simp only [finds, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
/-- ten observers: one at rest, six moving at 3/5 of light speed along three axes, three moving between two axes -/
noncomputable def ten : Fin 10 → V
  | 0 => ![1,0,0,0]
  | 1 => ![5/4,3/4,0,0]
  | 2 => ![5/4,-3/4,0,0]
  | 3 => ![5/4,0,3/4,0]
  | 4 => ![5/4,0,-3/4,0]
  | 5 => ![5/4,0,0,3/4]
  | 6 => ![5/4,0,0,-3/4]
  | 7 => ![3,2,2,0]
  | 8 => ![3,2,0,2]
  | 9 => ![3,0,2,2]
theorem ten_are_observers (i : Fin 10) : Observer (ten i) := by
  rw [Observer, finds_eta]; fin_cases i <;> simp [ten] <;> norm_num
/-- **1. If ten observers agree, there is nothing but vacuum energy:** S is a multiple of eta. -/
theorem ten_agree (S : T4) (hS : Sᵀ = S) (h : ∀ i, finds S (ten i) = finds S (ten 0)) : S = (-(S 0 0)) • eta := by
  have e : ∀ i j, S j i = S i j := fun i j => congrFun (congrFun hS i) j
  have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4; have h5 := h 5; have h6 := h 6
  have h7 := h 7; have h8 := h 8; have h9 := h 9
  simp [finds, ten, Fin.sum_univ_four, e 0 1, e 0 2, e 0 3, e 1 2, e 1 3, e 2 3] at h1 h2 h3 h4 h5 h6 h7 h8 h9
  have a1 : S 0 1 = 0 := by linarith
  have a2 : S 0 2 = 0 := by linarith
  have a3 : S 0 3 = 0 := by linarith
  have b1 : S 1 1 = -S 0 0 := by linarith
  have b2 : S 2 2 = -S 0 0 := by linarith
  have b3 : S 3 3 = -S 0 0 := by linarith
  have c1 : S 1 2 = 0 := by linarith
  have c2 : S 1 3 = 0 := by linarith
  have c3 : S 2 3 = 0 := by linarith
  ext i j
  fin_cases i <;> fin_cases j <;> simp [eta, Matrix.diagonal, e 0 1, e 0 2, e 0 3, e 1 2, e 1 3, e 2 3, a1, a2, a3, b1, b2, b3, c1, c2, c3]
/-- **2. All observers agree exactly when S is a multiple of eta.** -/
theorem all_agree_iff (S : T4) (hS : Sᵀ = S) : (∀ u w, Observer u → Observer w → finds S u = finds S w) ↔ ∃ l : ℝ, S = l • eta := by
  constructor
  · exact fun h => ⟨_, ten_agree S hS fun i => h _ _ (ten_are_observers i) (ten_are_observers 0)⟩
  · rintro ⟨l, rfl⟩ u w hu hw
    have k : ∀ v, finds (l • eta) v = l * finds eta v := fun v => by
      simp only [finds, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    rw [k, k, hu, hw]
/-- the trace, taken with eta -/
def tr (S : T4) : ℝ := -(S 0 0) + S 1 1 + S 2 2 + S 3 3
noncomputable def traceFree (S : T4) : T4 := S - (tr S / 4) • eta
/-- **3. The trace-free Einstein equation is what comparing observers can say.**
"Every two observers differ in curvature by k times what they differ in matter" is the same statement as Ellis's trace-free equation. -/
theorem comparison_is_trace_free (Ric T : T4) (hR : Ricᵀ = Ric) (hT : Tᵀ = T) (k : ℝ) :
    (∀ u w, Observer u → Observer w → finds Ric u - finds Ric w = k * (finds T u - finds T w)) ↔ traceFree Ric = k • traceFree T := by
  have sy : (Ric - k • T)ᵀ = Ric - k • T := by rw [Matrix.transpose_sub, Matrix.transpose_smul, hR, hT]
  have one : (∀ u w, Observer u → Observer w → finds Ric u - finds Ric w = k * (finds T u - finds T w)) ↔
      ∀ u w, Observer u → Observer w → finds (Ric - k • T) u = finds (Ric - k • T) w := by
    refine forall₂_congr fun u w => imp_congr_right fun _ => imp_congr_right fun _ => ?_
    rw [finds_sub, finds_sub]; constructor <;> intro h <;> linarith
  rw [one, all_agree_iff _ sy]
  have trs : ∀ l : ℝ, Ric - k • T = l • eta → tr Ric - k * tr T = 4 * l := by
    intro l h
    have h0 := congrFun (congrFun h 0) 0; have h1 := congrFun (congrFun h 1) 1
    have h2 := congrFun (congrFun h 2) 2; have h3 := congrFun (congrFun h 3) 3
    simp [eta] at h0 h1 h2 h3
    simp only [tr]; linarith
  constructor
  · rintro ⟨l, h⟩
    have := trs l h
    have e : Ric = k • T + l • eta := by rw [← h]; abel
    have hl : tr Ric / 4 = k * (tr T / 4) + l := by linarith
    rw [traceFree, traceFree, hl, e]; module
  · intro h
    refine ⟨tr Ric / 4 - k * (tr T / 4), ?_⟩
    rw [traceFree, traceFree] at h
    have : Ric = k • (T - (tr T / 4) • eta) + (tr Ric / 4) • eta := by rw [← h]; abel
    calc Ric - k • T = (k • (T - (tr T / 4) • eta) + (tr Ric / 4) • eta) - k • T := by rw [← this]
      _ = _ := by module
/-- **4. Vacuum energy is not seen by any comparison.** -/
theorem vacuum_energy_unseen (T : T4) (r : ℝ) (u w : V) (hu : Observer u) (hw : Observer w) :
    finds (T - r • eta) u - finds (T - r • eta) w = finds T u - finds T w := by
  rw [finds_sub, finds_sub, hu, hw]; ring
/-- eta as a list of ten numbers -/
def gen : Fin 10 → ℝ
  | 0 => -1
  | 4 => 1
  | 7 => 1
  | 9 => 1
  | _ => 0
/-- **5. Nine observers are never enough.** For any nine directions, some S that is not vacuum energy looks the same to all nine. -/
theorem nine_fail (u : Fin 9 → V) : ∃ S : T4, Sᵀ = S ∧ (∀ i, finds S (u i) = finds S (u 0)) ∧ ¬ ∃ l : ℝ, S = l • eta := by
  let sym : (Fin 10 → ℝ) →ₗ[ℝ] T4 :=
    { toFun := fun x => !![x 0, x 1, x 2, x 3; x 1, x 4, x 5, x 6; x 2, x 5, x 7, x 8; x 3, x 6, x 8, x 9]
      map_add' := fun x y => by ext i j; fin_cases i <;> fin_cases j <;> rfl
      map_smul' := fun c x => by ext i j; fin_cases i <;> fin_cases j <;> rfl }
  let F : (Fin 10 → ℝ) →ₗ[ℝ] (Fin 8 → ℝ) :=
    { toFun := fun x i => finds (sym x) (u i.succ) - finds (sym x) (u 0)
      map_add' := fun x y => by
        funext i; simp only [finds, map_add, Matrix.add_apply, add_mul, Finset.sum_add_distrib, Pi.add_apply]; ring
      map_smul' := fun c x => by
        funext i; simp only [finds, LinearMap.map_smul, Matrix.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum, Pi.smul_apply, RingHom.id_apply]; ring }
  have symT : ∀ x, (sym x)ᵀ = sym x := fun x => by ext i j; fin_cases i <;> fin_cases j <;> rfl
  by_contra hno
  push_neg at hno
  have rk := LinearMap.finrank_range_add_finrank_ker F
  have r8 : Module.finrank ℝ (LinearMap.range F) ≤ 8 := (Submodule.finrank_le _).trans (by simp)
  have k1 : LinearMap.ker F ≤ Submodule.span ℝ {gen} := by
    intro x hx
    have hx' : ∀ i, finds (sym x) (u i) = finds (sym x) (u 0) := by
      intro i
      refine Fin.cases rfl (fun j => ?_) i
      have := congrFun (LinearMap.mem_ker.1 hx) j
      exact sub_eq_zero.1 this
    obtain ⟨l, hl⟩ := hno (sym x) (symT x) hx'
    refine Submodule.mem_span_singleton.2 ⟨l, ?_⟩
    have g := fun i j => congrFun (congrFun hl i) j
    have g00 := g 0 0; have g01 := g 0 1; have g02 := g 0 2; have g03 := g 0 3; have g11 := g 1 1
    have g12 := g 1 2; have g13 := g 1 3; have g22 := g 2 2; have g23 := g 2 3; have g33 := g 3 3
    simp [sym, eta, Matrix.diagonal] at g00 g01 g02 g03 g11 g12 g13 g22 g23 g33
    funext i; fin_cases i <;> simp [gen, *]
  have k2 := (Submodule.finrank_mono k1).trans (finrank_span_singleton (fun h => by have := congrFun h 0; simp [gen] at this)).le
  simp at rk
  omega
/-! ## 6. Why Λ is one number and not a field. Then the full equation. -/
/-- The trace-free equation, its divergence, the Bianchi identity (div Ric = dR/2) and kept matter (div T = 0) leave one constant.
The two divergences are given here as data; that they obey these laws in a curved space is the standard fact that is cited. -/
theorem lambda_is_one_number (R Tr : V → ℝ) (dR : Differentiable ℝ R) (dT : Differentiable ℝ Tr) (k : ℝ)
    (divRic divT : V → (V →L[ℝ] ℝ)) (bianchi : ∀ x, divRic x = (1 / 2 : ℝ) • fderiv ℝ R x) (kept : ∀ x, divT x = 0)
    (eq : ∀ x, divRic x - (1 / 4 : ℝ) • fderiv ℝ R x = k • (divT x - (1 / 4 : ℝ) • fderiv ℝ Tr x)) :
    ∃ lam : ℝ, ∀ x, R x + k * Tr x = 4 * lam := by
  have z : ∀ x, fderiv ℝ (fun x => R x + k * Tr x) x = 0 := by
    intro x
    have h := eq x
    rw [bianchi, kept] at h
    rw [fderiv_add (dR x) ((dT x).const_mul k), fderiv_const_mul (dT x)]
    have : fderiv ℝ R x + k • fderiv ℝ Tr x = (4 : ℝ) • (((1 / 2 : ℝ) • fderiv ℝ R x - (1 / 4 : ℝ) • fderiv ℝ R x) - k • ((0 : V →L[ℝ] ℝ) - (1 / 4 : ℝ) • fderiv ℝ Tr x)) := by module
    rw [this, h, sub_self, smul_zero]
  refine ⟨(R 0 + k * Tr 0) / 4, fun x => ?_⟩
  have := is_const_of_fderiv_eq_zero (dR.add (dT.const_mul k)) z x 0
  linarith
/-- with that constant, the trace-free equation is Einstein's equation with Λ -/
theorem einstein_with_lambda (Ric T : T4) (k lam : ℝ) (h : traceFree Ric = k • traceFree T) (hl : tr Ric + k * tr T = 4 * lam) :
    Ric - (tr Ric / 2) • eta + lam • eta = k • T := by
  have e : Ric = k • (T - (tr T / 4) • eta) + (tr Ric / 4) • eta := by
    have := h; rw [traceFree, traceFree] at this; rw [← this]; abel
  have hl' : lam = (tr Ric + k * tr T) / 4 := by linarith
  calc Ric - (tr Ric / 2) • eta + lam • eta = (k • (T - (tr T / 4) • eta) + (tr Ric / 4) • eta) - (tr Ric / 2) • eta + lam • eta := by rw [← e]
    _ = k • T := by rw [hl']; module
end Observers
#print axioms Observers.comparison_is_trace_free
#print axioms Observers.nine_fail
#print axioms Observers.lambda_is_one_number
#print axioms Observers.einstein_with_lambda
