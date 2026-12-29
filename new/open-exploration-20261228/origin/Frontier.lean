import Std
/- Count only the two parent comparisons certified at each positive
   birth. 'pending' records those not yet directly performed.
   The growth step uses only the fact that one event tests at most one pair. -/
namespace Frontier

abbrev Pair := Nat × Nat

structure Event where
  birth : Nat
  left : Nat
  right : Nat
  lt : left < right
  earlier : right < birth
  informative : Bool

def used (e : Event) : Pair := (e.left,e.right)
def push (e : Event) (old : List Pair) : List Pair :=
  (e.left,e.birth) :: (e.right,e.birth) :: old.erase (used e)

def Valid (old : List Pair) (e : Event) : Prop :=
  (∀ p ∈ old, p.2 < e.birth) ∧
  (e.informative = true → used e ∉ old)

theorem unique (e : Event) (old : List Pair) (n : old.Nodup) (ok : Valid old e) :
    (push e old).Nodup := by
  have fresh (i : Nat) : (i,e.birth) ∉ old.erase (used e) := by
    intro h
    exact Nat.lt_irrefl _ (ok.1 _ (List.mem_of_mem_erase h))
  have ne : e.left ≠ e.right := Nat.ne_of_lt e.lt
  simp [push,ne,fresh,n.erase]

theorem grows (e : Event) (old : List Pair) (ok : Valid old e) :
    old.length + 1 + e.informative.toNat ≤ (push e old).length := by
  by_cases h : used e ∈ old
  · have f : e.informative = false := by
      cases g : e.informative with
      | false => rfl
      | true => exact (ok.2 g h).elim
    simp only [push,List.length_cons,List.length_erase_of_mem h,f,Bool.toNat_false]
    omega
  · simp only [push,List.length_cons,List.erase_of_not_mem h]
    cases e.informative <;> simp

-- First witness gives two distinct new pairs. Each further positive act is a step.
inductive Reached : Nat → Nat → List Pair → Prop where
  | first (e : Event) : Reached 1 0 (push e [])
  | step {p j : Nat} {old : List Pair} (e : Event) :
      Reached p j old → Valid old e →
      Reached (p+1) (j+e.informative.toNat) (push e old)

theorem bound {p j : Nat} {old : List Pair} (h : Reached p j old) :
    old.Nodup ∧ p + 1 + j ≤ old.length := by
  induction h with
  | first e =>
    exact ⟨unique e [] (by simp) (by simp [Valid]), by simp [push]⟩
  | @step p j old e _ ok ih =>
    have k := grows e old ok
    exact ⟨unique e old ih.1 ok,by omega⟩

#print axioms bound
end Frontier
