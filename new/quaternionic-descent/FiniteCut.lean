import Std

namespace FiniteCut

-- In the joint distribution of message and square-root guess, total
-- off-diagonal mass x, disagreement mass d summed over all 270 questions.
-- All masses have common scale n. b/n bounds the squared average bias.
theorem bound (x d n b : Int)
    (code : 64*x ≤ d) (bias : 270*b ≤ 270*n-2*d) :
    128*x ≤ 270*(n-b) := by omega

theorem cut (k x n b : Int)
    (nonneg : 0 < n) (capacity : 65536*(n-x) ≤ k*k*n)
    (distance : 128*x ≤ 270*(n-b))
    (strict : 65536*270*(n-b) < 128*511*n)
    (hk : 0 ≤ k) : 256 ≤ k := by
  by_cases h : k ≤ 255
  · have hh := Int.mul_le_mul_of_nonneg_right
      (Int.mul_le_mul_of_nonneg_left h hk) (Int.le_of_lt nonneg)
    have hi := Int.mul_le_mul_of_nonneg_right
      (Int.mul_le_mul_of_nonneg_right h (by decide : (0:Int) ≤ 255)) (Int.le_of_lt nonneg)
    grind
  · omega

-- A positive integral count for every message forces exact ranks.
theorem noSlack (rs : List Nat) (pos : ∀ r ∈ rs, 1 ≤ r)
    (budget : rs.sum ≤ rs.length) : ∀ r ∈ rs, r=1 := by
  have minSum : ∀ xs : List Nat, (∀ a ∈ xs, 1 ≤ a) → xs.length ≤ xs.sum := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.forall_mem_cons,List.length_cons,List.sum_cons]
      intro h
      have := ih h.2
      omega
  induction rs with
  | nil => simp
  | cons a rs ih =>
    simp only [List.forall_mem_cons,List.length_cons,List.sum_cons] at *
    have h := minSum rs pos.2
    exact ⟨by omega, ih pos.2 (by omega)⟩

#print axioms bound
#print axioms cut
#print axioms noSlack
end FiniteCut
