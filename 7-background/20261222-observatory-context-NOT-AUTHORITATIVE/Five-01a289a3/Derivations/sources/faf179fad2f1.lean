import Obelisk
open ObeliskSearch
namespace Coherent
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

-- Four tested directions cannot each be supported by one of two lines.
theorem lineBudget (line : Fin 3 → Bool)
    (different : ∀ i j, i ≠ j → line i ≠ line j) : False := by
  have a := different 0 1 (by decide)
  have b := different 1 2 (by decide)
  have c := different 0 2 (by decide)
  cases h : line 0 <;> cases k : line 1 <;> cases l : line 2 <;> simp_all

theorem spanBudget (f d s : Nat) (visible : 3 ≤ f) (newdir : 1 ≤ d)
    (chain : f+d+4 ≤ s) (rows : s ≤ 11) :
    f+d ≤ 7 ∧ f ≤ 6 ∧ d ≤ 4 := by omega
end Coherent
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Coherent.concealed
#print axioms Coherent.repair
#print axioms Coherent.future
#print axioms Coherent.lineBudget
#print axioms Coherent.spanBudget
