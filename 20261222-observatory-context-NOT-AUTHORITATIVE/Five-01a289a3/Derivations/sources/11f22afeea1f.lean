import Obelisk
open ObeliskSearch
namespace Beginning
variable {Y : Type}
theorem concealed (read : Bool → Y) (eq : read true = read false) :
    ¬ ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro h
  have a : true = false := h true false eq
  cases a

theorem repair (read : Bool → Y) (sep : read true ≠ read false) :
    ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro a b same
  cases a <;> cases b <;> simp_all

theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (agree : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff irr s t).mpr agree

-- In a common direct-sum decomposition, real display ranks add at least
-- the largest block. For D=4 the four possible nontrivial partitions fail.
theorem split (a b c d r : Nat) (dpos : 1 ≤ b) (order : a ≥ b ∧ b ≥ c ∧ c ≥ d)
    (sum : a+b+c+d = 4) (rank : a ≤ r) :
    a*a+b*b+c*c+d*d + 1 < 9 + r := by
  have bound : a ≤ 3 := by omega
  have bound2 : b ≤ 2 := by omega
  have bound3 : c ≤ 1 := by omega
  have bound4 : d ≤ 1 := by omega
  have lin : a*a+b*b+c*c+d*d ≤ 7 + a := by
    have aa : a=1 ∨ a=2 ∨ a=3 := by omega
    have bb : b=1 ∨ b=2 := by omega
    have cc : c=0 ∨ c=1 := by omega
    have dd : d=0 ∨ d=1 := by omega
    rcases aa with h|h|h <;> rcases bb with i|i <;> rcases cc with j|j <;>
      rcases dd with k|k <;> subst a b c d <;> omega
  omega
end Beginning
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Beginning.concealed
#print axioms Beginning.repair
#print axioms Beginning.future
#print axioms Beginning.split
