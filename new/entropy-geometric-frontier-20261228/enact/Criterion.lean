import Coincidence
import Service
/-! The guarantee and the December comparison are equivalent on the
forced-or-balanced packet, without an intervention or weight postulate. -/
set_option autoImplicit false
noncomputable section
namespace Criterion
open Coincidence Service Finset ReturnRead

theorem opposite (x y : Bool) : x ≠ y ↔ Z y = -Z x := by
  cases x <;> cases y <;> norm_num [Z]

theorem signed (x : Bool) : Z x=1 ∨ Z x= -1 := by
  cases x <;> simp [Z]

variable {I : Type*} [Fintype I] [Nonempty I] {Ω : I → Type*}
variable [∀ i, Nonempty (Ω i)]

theorem link {p : I → ℝ} (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1)
    (m : I → ℝ) (f : ∀ i, Ω i → Bool) (c : I → Bool) (S : ∀ i, Ω i → Ω i)
    (free : ∀ i, c i = true ↔ varying (fun w => Z (f i w)))
    (fixed : ∀ i, c i = false → ∀ w, m i = Z (f i w))
    (fair : ∀ i, c i = true → m i=0)
    {b : ℝ} (same : ∀ i, c i = true → p i=b) :
    (∀ i w, base I ≤ score p c f (fun j x => f j (S j x)) i w) ↔
    (∀ i w, Z (f i (S i w)) = predicted p m (fun j x => Z (f j x)) i w) := by
  rw [Service.unique p hp one, identify hp one m (fun i w => Z (f i w)) S
      (fun _ _ => signed _) (fun i h => fixed i (by
        cases k : c i
        · rfl
        · exact (h ((free i).mp k)).elim))
      (fun i h => same i ((free i).mpr h))]
  constructor
  · rintro ⟨flat,rev⟩
    refine ⟨fun i j => (flat i).trans (flat j).symm,fun i h => ?_⟩
    have a := (free i).mpr h
    exact ⟨fair i a, fun w => (opposite ..).mp (rev i a w)⟩
  · rintro ⟨eq,rev⟩
    constructor
    · intro i
      have s : ∑ _j : I, p i = 1 := by
        calc
          _ = ∑ j, p j := sum_congr rfl (fun j _ => eq i j)
          _ = _ := one
      have z : ∑ _j : I, p i = ∑ _j : I, base I := s.trans total.symm
      simp only [sum_const, card_univ, nsmul_eq_mul] at z
      have a : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
      exact mul_left_cancel₀ a.ne' z
    · exact fun i h w => (opposite ..).mpr ((rev i ((free i).mp h)).2 w)

#print axioms opposite
#print axioms signed
#print axioms link
end Criterion
