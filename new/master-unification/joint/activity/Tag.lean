import Std
namespace Occurrence
-- The integer dimensions after the two rank inequalities.
theorem rankPrice (k r t n : Nat) (rank : k-1+t ≤ n) (rows : n = r*t)
    : k-1 ≤ (r-1)*t := by
  rw [Nat.sub_mul]
  simp
  omega
theorem differencePrice (k r t : Nat) (rhi : 2 ≤ r)
    (design : k-1 = (r-1)*r) (cost : k-1 ≤ (r-1)*t) : r ≤ t := by
  rw [design] at cost
  exact Nat.le_of_mul_le_mul_left cost (by omega)
def supported (n : Fin 7) : Prop := n=1 ∨ n=2 ∨ n=4
instance decSupported (n : Fin 7) : Decidable (supported n) := by
  unfold supported
  infer_instance
theorem missesZero : ∀ a b : Fin 7, supported a → supported b → a+b ≠ 0 := by decide
theorem triples : ∀ c : Fin 7, ∃ a b d : Fin 7,
    supported a ∧ supported b ∧ supported d ∧ a+b+d = c := by decide
theorem entireMiss (e q m : Rat) (em : q ≤ e) (mu : m ≤ 1) :
    q+(1-q)*m ≤ e+(1-e)*m := by
  have := Rat.mul_nonneg (show 0 ≤ e-q by grind) (show 0 ≤ 1-m by grind)
  grind
theorem diagonal (m e p : Rat) (me : 0 ≤ m)
    (p1 : p ≤ 1) : e+(p-e)*m ≤ e+(1-e)*m := by
  have := Rat.mul_nonneg (show 0 ≤ 1-p by grind) me
  grind
theorem sevenExample : (1/10:Rat) + (1-1/10)*(2/9) = 3/10 := by decide +kernel
#print axioms rankPrice
#print axioms differencePrice
#print axioms missesZero
#print axioms triples
#print axioms entireMiss
#print axioms diagonal
#print axioms sevenExample
end Occurrence
