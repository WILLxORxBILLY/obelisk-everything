import Std
set_option autoImplicit false
namespace Price
structure Entry where
  c : Int
  w : Int
  x : Int

def fee (r : Entry) := r.w * (r.x.natAbs : Int)
def value (r : Entry) := r.c * r.x
def bounded (D : Int) (r : Entry) := -(D*r.w) ≤ r.c ∧ r.c ≤ D*r.w
theorem dual (D : Int) (L : List Entry) (b : ∀ r ∈ L, bounded D r) :
    (L.map value).sum ≤ D * (L.map fee).sum := by
  induction L with
  | nil => simp
  | cons r L ih =>
    obtain ⟨lo,hi⟩ := b r (by simp)
    simp only [List.map_cons,List.sum_cons,Int.mul_add]
    apply Int.add_le_add _ (ih (fun s h => b s (by simp [h])))
    unfold value fee
    rw [← Int.mul_assoc]
    by_cases h : 0 ≤ r.x
    · rw [show (r.x.natAbs : Int) = r.x by omega]
      exact Int.mul_le_mul_of_nonneg_right hi h
    · rw [show (r.x.natAbs : Int) = -r.x by omega, Int.mul_neg, ← Int.neg_mul]
      exact Int.mul_le_mul_of_nonpos_right lo (show r.x ≤ 0 by omega)

theorem positive (L : List Entry) (h : ∀ r ∈ L, 0 < r.c ∧ 0 ≤ r.x)
    (off : (L.map value).sum = 0) : ∀ r ∈ L, r.x = 0 := by
  have nn (S : List Entry) (a : ∀ r ∈ S, 0 < r.c ∧ 0 ≤ r.x) :
      0 ≤ (S.map value).sum := by
    induction S with
    | nil => simp
    | cons r S ih =>
      obtain ⟨pos,z⟩ := a r (by simp)
      simp only [List.map_cons, List.sum_cons]
      exact Int.add_nonneg (Int.mul_nonneg (by omega) z) (ih (fun s k => a s (by simp [k])))
  induction L with
  | nil => simp
  | cons r L ih =>
    have a := fun s (k : s ∈ L) => h s (by simp [k])
    obtain ⟨pos,z⟩ := h r (by simp)
    have m := nn L a
    simp only [List.map_cons,List.sum_cons,value] at off
    have eq : r.x = 0 := by
      apply Classical.byContradiction
      intro ne
      have hp := Int.mul_pos pos (show 0 < r.x by omega)
      omega
    rw [eq, Int.mul_zero, Int.zero_add] at off
    intro s k
    rcases List.mem_cons.mp k with rfl|k
    · exact eq
    exact ih a off s k
#print axioms dual
#print axioms positive
end Price

namespace Price
-- Energies in 1/64 units with the common factor of 2^30 removed.
theorem rigid (a b d : Int)
    (u : 8*a^2 = 8*b^2 + (b-a)^2)
    (v : (8*d)^2 = (8*d-(b-a))^2)
    (balanced : a^2 = (16*d)^2) :
    a = b ∧ (a = 16*d ∨ a = -(16*d)) := by
  have h₁ : (b-a)*(7*a+9*b) = 0 := by grind
  have h₂ : (b-a)*(16*d-(b-a)) = 0 := by grind
  have h₃ : (a-16*d)*(a+16*d) = 0 := by grind
  rcases Int.mul_eq_zero.mp h₁ with h|h <;>
    rcases Int.mul_eq_zero.mp h₂ with k|k <;>
    rcases Int.mul_eq_zero.mp h₃ with l|l <;> omega
#print axioms rigid
end Price
