import Mathlib.Analysis.InnerProductSpace.Symmetric
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# O2 on arbitrary real inner product spaces

Sector means are homogeneous. For a unit state x, the probability of the
positive V outcome is (1 + ⟪x,Vx⟫)/2. No dimension or completeness assumption
is needed. The signed equivalence does not even require V to square to one.
-/

namespace Obelisk.Operational
open scoped RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {U V : Module.End ℝ E}

/-- The two means are initially independent. -/
def Means (U V : Module.End ℝ E) (a b : ℝ) : Prop :=
  (∀ x, U x = x → ⟪x, V x⟫ = a * ⟪x, x⟫) ∧
  (∀ x, U x = -x → ⟪x, V x⟫ = b * ⟪x, x⟫)

/-- The sector averages specify the two diagonal blocks of V. -/
theorem means_iff (hU : U.IsSymmetric) (hV : V.IsSymmetric) (hu : U * U = 1)
    (a b : ℝ) :
    Means U V a b ↔ U * V + V * U = (a - b) • (1 : Module.End ℝ E) + (a + b) • U := by
  unfold LinearMap.IsSymmetric at hU hV
  have uu (x : E) : U (U x) = x := DFunLike.congr_fun hu x
  constructor
  · intro h
    rw [← sub_eq_zero]
    have sym : (U * V + V * U - ((a - b) • (1 : Module.End ℝ E) + (a + b) • U)).IsSymmetric := by
      intro x y
      simp only [LinearMap.sub_apply, LinearMap.add_apply, mul_apply_eq_comp,
        LinearMap.smul_apply, one_apply_eq_self, inner_sub_left, inner_sub_right,
        inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right, hU, hV]
      ring
    apply sym.inner_map_self_eq_zero.mp
    intro x
    have p := h.1 (x + U x) (by rw [map_add,uu,add_comm])
    have m := h.2 (x - U x) (by rw [map_sub,uu,neg_sub])
    simp only [LinearMap.sub_apply, LinearMap.add_apply, mul_apply_eq_comp,
      LinearMap.smul_apply, one_apply_eq_self, inner_sub_left, inner_add_left,
      real_inner_smul_left, hU, hV]
    simp only [map_add,map_sub,inner_add_left,inner_add_right,inner_sub_left,inner_sub_right,
      hU,uu] at p m
    linear_combination (p - m) / 2
  · intro eq
    have diag (x : E) : ⟪U x, V x⟫ + ⟪x, V (U x)⟫ =
        (a-b) * ⟪x,x⟫ + (a+b) * ⟪x,U x⟫ := by
      have e := congrArg (fun A : Module.End ℝ E => ⟪x, A x⟫) eq
      simpa only [LinearMap.add_apply,mul_apply_eq_comp,LinearMap.smul_apply,
        one_apply_eq_self,inner_add_right,real_inner_smul_right,hU] using e
    constructor
    · intro x hx
      have h := diag x
      rw [hx] at h
      linear_combination h / 2
    · intro x hx
      have h := diag x
      rw [hx,map_neg,inner_neg_left,inner_neg_right,inner_neg_right] at h
      linear_combination -h / 2

theorem signed_iff (hU : U.IsSymmetric) (hV : V.IsSymmetric) (hu : U * U = 1)
    (κ : ℝ) :
    Means U V κ (-κ) ↔ U * V + V * U = (2 * κ) • (1 : Module.End ℝ E) := by
  rw [means_iff hU hV hu,sub_neg_eq_add,← two_mul,add_neg_cancel,zero_smul,add_zero]

/-- The anticommutator always commutes with an involutive second observable. -/
theorem means_comm (hU : U.IsSymmetric) (hV : V.IsSymmetric)
    (hu : U * U = 1) (hv : V * V = 1) {a b : ℝ} (m : Means U V a b) :
    a + b = 0 ∨ U * V = V * U := by
  have c : (U * V + V * U) * V = V * (U * V + V * U) := by
    rw [add_mul,mul_add,mul_assoc U,hv,← mul_assoc V V,hv,mul_one,one_mul,mul_assoc,add_comm]
  rw [(means_iff hU hV hu a b).mp m,add_mul,mul_add,smul_mul_assoc,smul_mul_assoc,
    mul_smul_comm,mul_smul_comm,mul_one,one_mul,add_right_inj] at c
  have k : (a+b) • (U * V - V * U) = 0 := by rw [smul_sub,c,sub_self]
  exact (smul_eq_zero.mp k).imp_right sub_eq_zero.mp

theorem opposite_of_noncommuting (hU : U.IsSymmetric) (hV : V.IsSymmetric)
    (hu : U * U = 1) (hv : V * V = 1) (nc : U * V ≠ V * U)
    {a b : ℝ} (m : Means U V a b) : b = -a :=
  by linarith [(means_comm hU hV hu hv m).resolve_right nc]


/-- Excluding a scalar second observable suffices, even in the commuting case. -/
theorem opposite_of_nonscalar (hU : U.IsSymmetric) (hV : V.IsSymmetric)
    (hu : U * U = 1) (hv : V * V = 1)
    (ns : ∀ t : ℝ, V ≠ t • (1 : Module.End ℝ E))
    {a b : ℝ} (m : Means U V a b) : b = -a := by
  by_contra ne
  have hn : a+b ≠ 0 := by intro h; apply ne; linarith
  have com := (means_comm hU hV hu hv m).resolve_left hn
  have c := (means_iff hU hV hu a b).mp m
  rw [← com] at c
  have d := congrArg (fun A : Module.End ℝ E => U * A) c
  simp only [mul_add, ← mul_assoc, hu, one_mul, mul_smul_comm, mul_one] at d
  have e := congrArg (fun A : Module.End ℝ E => A * V) d
  simp only [add_mul,hv,smul_mul_assoc,one_mul] at e
  have eq : (4*(a+b)) • V = (4+(a+b)^2-(a-b)^2) • (1 : Module.End ℝ E) := by
    linear_combination (norm := module) (-(a-b)) • c + (a+b) • d - (2 : ℝ) • e
  have hn4 : 4*(a+b) ≠ 0 := mul_ne_zero (by norm_num) hn
  have aux := congrArg (fun A : Module.End ℝ E => (4*(a+b))⁻¹ • A) eq
  rw [inv_smul_smul₀ hn4, smul_smul] at aux
  exact ns _ aux

/-- Positive-outcome weight before normalization by the state's squared norm. -/
noncomputable def weight (V : Module.End ℝ E) (x : E) := (⟪x,x⟫ + ⟪x,V x⟫)/2

theorem weight_eq (hV : V.IsSymmetric) (hv : V * V = 1) (x : E) :
    weight V x = ‖(1/2 : ℝ) • (x+V x)‖^2 := by
  have vv : V (V x) = x := DFunLike.congr_fun hv x
  unfold LinearMap.IsSymmetric at hV
  rw [← real_inner_self_eq_norm_sq]
  simp only [weight, real_inner_smul_left, real_inner_smul_right, inner_add_left, inner_add_right, hV, vv]
  ring

def O2 (U V : Module.End ℝ E) : Prop :=
  ∃ p q : ℝ, (∀ x, U x = x → weight V x = p * ⟪x,x⟫) ∧
    (∀ x, U x = -x → weight V x = q * ⟪x,x⟫)

theorem o2_iff (hU : U.IsSymmetric) (hV : V.IsSymmetric)
    (hu : U * U = 1) (hv : V * V = 1)
    (ns : ∀ t : ℝ, V ≠ t • (1 : Module.End ℝ E)) :
    O2 U V ↔ ∃ κ : ℝ, U*V+V*U=(2*κ) • (1 : Module.End ℝ E) := by
  constructor
  · rintro ⟨p,q,hp,hq⟩
    have m : Means U V (2*p-1) (2*q-1) := by
      constructor
      · intro x hx; have h := hp x hx; unfold weight at h; linear_combination 2 * h
      · intro x hx; have h := hq x hx; unfold weight at h; linear_combination 2 * h
    have eq := opposite_of_nonscalar hU hV hu hv ns m
    rw [eq] at m
    exact ⟨_,(signed_iff hU hV hu _).mp m⟩
  · rintro ⟨κ,h⟩
    have m := (signed_iff hU hV hu κ).mpr h
    refine ⟨(1+κ)/2,(1-κ)/2,?_,?_⟩
    · intro x hx; unfold weight; rw [m.1 x hx]; ring
    · intro x hx; unfold weight; rw [m.2 x hx]; ring

end Obelisk.Operational

#print axioms Obelisk.Operational.signed_iff
#print axioms Obelisk.Operational.opposite_of_noncommuting

#print axioms Obelisk.Operational.o2_iff
