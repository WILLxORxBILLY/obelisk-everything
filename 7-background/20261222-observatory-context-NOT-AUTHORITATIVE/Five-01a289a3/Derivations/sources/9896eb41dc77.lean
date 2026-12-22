import Obelisk
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Six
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

-- The leading response admits one scalar probe if all 2x2 minors vanish.
theorem scalarProbe {K : Type} [Field K] {A B : Type} (v : A → B → K)
    (a : A) (b : B) (nz : v a b ≠ 0)
    (minors : ∀ x y, v x y * v a b = v x b * v a y) :
    ∀ x y, v x y = v x b * v a y / v a b := by
  intro x y
  exact (eq_div_iff nz).mpr (minors x y)
theorem squeeze (a b c d e h : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d) (he : 1 ≤ e)
    (budget : 3 + a+b+c+d+e+h ≤ 11) :
    a ≤ 4 ∧ h ≤ 3 ∧
    (if a=1 then 1 else 0) + (if b=1 then 1 else 0) +
    (if c=1 then 1 else 0) + (if d=1 then 1 else 0) +
    (if e=1 then 1 else 0) ≥ 2+h := by
  split_ifs <;> omega

theorem splitRanks (a b c d e : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hc : 1 ≤ c) (hd : 1 ≤ d) (he : 1 ≤ e) (budget : a+b+c+d+e ≤ 8) :
    (a=1 ∧ b=1) ∨ (b=1 ∧ c=1) ∨ (c=1 ∧ d=1) ∨ (d=1 ∧ e=1) ∨
    (a=1 ∧ c=1 ∧ e=1) ∨ (a=1 ∧ d=1) ∨ (a=1 ∧ e=1) ∨
    (b=1 ∧ d=1) ∨ (b=1 ∧ e=1) ∨ (a=1 ∧ c=1) ∨ (c=1 ∧ e=1) := by omega
end Six
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Six.concealed
#print axioms Six.repair
#print axioms Six.future
#print axioms Six.scalarProbe
#print axioms Six.squeeze
#print axioms Six.splitRanks

namespace Six
theorem sevenNecessary {Y : Type} {n : Nat}
    (read : Fin 7 → Y) (same : ∀ i j, read i = read j)
    (code : Fin 7 → Fin n)
    (repair : ∀ i j, (read i, code i) = (read j, code j) → i = j) :
    7 ≤ n := by
  have inj : Function.Injective code := fun i j eq => repair i j (Prod.ext (same i j) eq)
  simpa using Fintype.card_le_of_injective code inj
theorem sevenSufficient {Y : Type} (read : Fin 7 → Y) :
    ∃ d : {y // ∃ i, (read i, i) = y} → Fin 7, ∀ i, d ⟨(read i,i),i,rfl⟩ = id i := by
  let r : Fin 7 → Y × Fin 7 := fun i => (read i,i)
  exact (Obelisk.recovery_iff_constant_on_fibres r id).mpr
    (fun _ _ eq => congrArg Prod.snd eq)
end Six
#print axioms Six.sevenNecessary
#print axioms Six.sevenSufficient
