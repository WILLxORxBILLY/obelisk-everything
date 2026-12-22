import Core
namespace Distributed
open Actual
set_option maxHeartbeats 5000000
set_option synthInstance.maxSize 4096

def turn (x : V) : V := if x = 0 then 1 else if x = 1 then 0 else x
theorem positive : Keeps turn := by unfold Keeps; decide +kernel
theorem twice : ∀ x, turn (turn x) = x := by decide
theorem moved (x : V) : turn x ≠ x ↔ marked x := by
  rw [exact_mark]
  exact (by decide : ∀ y, turn y ≠ y ↔ hub y = true) x

def rim (x : V) := ∃ a b, marked a ∧ marked b ∧ edge a b = true ∧
  edge a x = true ∧ edge b x = true

theorem action (x y : V) : turn x = y ↔
    (marked x ∧ marked y ∧ edge x y = true) ∨ (rim x ∧ x = y) := by
  simp only [rim,exact_mark]
  revert x y
  decide +kernel

theorem canonical (f : V → V) (k : Keeps f) (x : V) : f (turn x) = turn (f x) := by
  apply Eq.symm
  apply (action _ _).mpr
  rcases (action x (turn x)).mp rfl with ⟨a,b,c⟩|⟨⟨a,b,u,v,r,s,t⟩,e⟩
  · exact .inl ⟨transport f k _ a,transport f k _ b,k _ _ c⟩
  · exact .inr ⟨⟨f a,f b,transport f k _ u,transport f k _ v,k _ _ r,k _ _ s,k _ _ t⟩,congrArg f e⟩

def bit (x : V) : Nat := 2^x.val
def charge (a b : V) := bit a ^^^ bit b
def sees (a b i : V) := edge a i ^^ edge b i
def applyT (a b i : V) := if sees a b i then bit i ^^^ charge a b else bit i

theorem acts : ∀ i, applyT 0 1 i = bit (turn i) := by decide +kernel
theorem only_pair : ∀ a b, a ≠ b → (∀ i, ∃ j, applyT a b i = bit j) →
    (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) := by decide +kernel

theorem operation_recovery : Recover (fun x => (turn x,x)) (fun x => hub x) := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg hub (congrArg Prod.snd e)

theorem forced_third (x : V) (h : marked x) :
    marked (turn x) ∧ edge x (turn x) = true ∧ bit x ^^^ charge 0 1 = bit (turn x) := by
  rw [exact_mark] at h ⊢
  exact (by decide +kernel : ∀ a, hub a = true → hub (turn a) = true ∧
    edge a (turn a) = true ∧ bit a ^^^ charge 0 1 = bit (turn a)) x h
#print axioms positive
#print axioms twice
#print axioms moved
#print axioms action
#print axioms canonical
#print axioms acts
#print axioms only_pair
#print axioms operation_recovery
#print axioms forced_third
end Distributed
