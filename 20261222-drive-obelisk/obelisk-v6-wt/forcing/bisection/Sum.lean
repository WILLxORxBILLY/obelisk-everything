import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Tactic.Linarith

/-!
A conditional subdivision rule on unit quaternions. The real algebra supplies
the sum and its normalized value. Availability of that value as a control
is a separate closure condition.
-/
namespace Obelisk.Bisection
open scoped Quaternion
open NormedSpace
noncomputable section

def bisect (u : ℍ) : ℍ := NormedSpace.normalize (1 + u)

private theorem unit_sq {u : ℍ} (hu : ‖u‖ = 1) : Quaternion.normSq u = 1 := by
  rw [Quaternion.normSq_eq_norm_mul_self, hu, one_mul]

/-- The coherent sum with identity selects the positive square root. -/
theorem bisect_spec {u : ℍ} (hu : ‖u‖ = 1) (hn : u ≠ -1) :
    ‖bisect u‖ = 1 ∧ (bisect u)^2 = u ∧ 0 < (bisect u).re := by
  have ne : 1 + u ≠ 0 := by
    intro h
    exact hn (eq_neg_of_add_eq_zero_left (add_comm u 1 |>.trans h))
  have pos : 0 < ‖1 + u‖ := norm_pos_iff.mpr ne
  have hu' := unit_sq hu
  have bridge : star (1 + u) * u = 1 + u := by
    rw [star_add, star_one, add_mul, one_mul, Quaternion.star_mul_self, hu',
      Quaternion.coe_one, add_comm]
  have prod : (1 + u) * (1 + u) = Quaternion.normSq (1 + u) • u := by
    calc
      _ = (1 + u) * (star (1 + u) * u) := by rw [bridge]
      _ = _ := by rw [← mul_assoc, Quaternion.self_mul_star, Quaternion.coe_mul_eq_smul]
  refine ⟨norm_normalize ne, ?_, ?_⟩
  · rw [bisect, NormedSpace.normalize, sq, smul_mul_assoc, mul_smul_comm, prod,
      Quaternion.normSq_eq_norm_mul_self, mul_smul, inv_smul_smul₀ pos.ne',
      inv_smul_smul₀ pos.ne']
  · have h : 0 < Quaternion.normSq (1 + u) := by
      rw [Quaternion.normSq_eq_norm_mul_self]
      exact mul_pos pos pos
    rw [Quaternion.normSq_add, map_one, hu', one_mul, Quaternion.re_star] at h
    rw [bisect, NormedSpace.normalize, Quaternion.re_smul, smul_eq_mul, Quaternion.re_add, Quaternion.re_one]
    exact mul_pos (inv_pos.mpr pos) (by linarith)

/-- Conversely, a positive unit square root is exactly the normalized sum. -/
theorem bisect_of_square {v : ℍ} (hv : ‖v‖ = 1) (hp : 0 < v.re) :
    bisect (v^2) = v := by
  have h : 1 + v^2 = (2 * v.re) • v := by
    rw [← Quaternion.coe_mul_eq_smul, ← Quaternion.star_add_self', add_mul,
      Quaternion.star_mul_self, unit_sq hv, Quaternion.coe_one, sq]
  rw [bisect, h, normalize_smul_of_pos (by linarith), normalize_eq_self_of_norm_eq_one hv]

/-- If the allowed controls are closed under this sum, one can repeat
the subdivision indefinitely. No closure under limits is used. -/
theorem bisect_tower (Allowed : ℍ → Prop)
    (closed : ∀ v, Allowed v → ‖v‖ = 1 → v ≠ -1 → Allowed (bisect v))
    {u : ℍ} (ok : Allowed u) (hu : ‖u‖ = 1) (hn : u ≠ -1) :
    ∃ f : ℕ → ℍ, f 0 = u ∧ ∀ n, Allowed (f n) ∧ ‖f n‖ = 1 ∧
      (f (n+1))^2 = f n ∧ 0 < (f (n+1)).re := by
  let f : ℕ → ℍ := fun n => bisect^[n] u
  have next (n : ℕ) : f (n+1) = bisect (f n) := Function.iterate_succ_apply' _ _ _
  have all (n : ℕ) : Allowed (f n) ∧ ‖f n‖ = 1 ∧ f n ≠ -1 := by
    induction n with
    | zero => exact ⟨ok,hu,hn⟩
    | succ n ih =>
      obtain ⟨a,b,c⟩ := ih
      obtain ⟨unit,_,pos⟩ := bisect_spec b c
      rw [next]
      refine ⟨closed _ a b c,unit,?_⟩
      intro he
      rw [he, Quaternion.re_neg, Quaternion.re_one] at pos
      linarith
  refine ⟨f,rfl,fun n => ?_⟩
  obtain ⟨a,b,c⟩ := all n
  rw [next]
  exact ⟨a,b,(bisect_spec b c).2⟩

end
end Obelisk.Bisection
#print axioms Obelisk.Bisection.bisect_spec
#print axioms Obelisk.Bisection.bisect_of_square
#print axioms Obelisk.Bisection.bisect_tower
