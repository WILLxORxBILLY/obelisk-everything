import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Cuts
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

theorem passage (i j b c n : Nat)
    (order : i < j) (steps : j-i ≤ n) (space : n ≤ c-b)
    (growth : i ≤ b) (budget : c+(5-j) ≤ 8) (early : j ≤ 4) :
    1 ≤ n ∧ n ≤ j-i+3 ∧ n ≤ 7 := by omega

theorem cone (h h' l l' : ℝ)
    (hp : 0 < h) (angle : l ≤ 2/100*h)
    (head : 18/1000*h - 36/100*l ≤ h' ∨ 37/1000*h - 54/100*l ≤ h')
    (tail : l' ≤ 12/100000*(h+l)) :
    h/100 ≤ h' ∧ l' ≤ 2/100*h' := by
  rcases head with a | a <;> constructor <;> linarith

theorem leak (m r : ℝ) (hm : 0 ≤ m) (lower : 15/1000*m ≤ r)
    (upper : r ≤ 12/1000*m) : m = 0 := by linarith

theorem bridge {F : Type} [Field F] {B C : Type}
    (u : B → F) (v : C → F) (b b' : B) (c c' : C) :
    (u b * v c)*(u b' * v c') = (u b * v c')*(u b' * v c) := by
  ac_rfl
end Cuts
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Cuts.concealed
#print axioms Cuts.repair
#print axioms Cuts.future
#print axioms Cuts.passage
#print axioms Cuts.cone
#print axioms Cuts.leak
#print axioms Cuts.bridge
