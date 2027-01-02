import Pairing
import Mathlib.Tactic.FinCases

set_option autoImplicit false
namespace Otherness.Turns
open Function Finset
def compareBit (x y : Fin 4) : Bool := decide (x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y)
def exchange (q x : Fin 4) : Fin 4 := if compareBit x q then x ^^^ q else x
def forward := exchange 1 ∘ exchange 2
def backward := exchange 2 ∘ exchange 1

theorem orientations {T : Fin 4 → Fin 4} (h : Visible 2 T) (hz : T 0 = 0) :
    T = forward ∨ T = backward := by
  have N : Fintype.card (Fin 4) = 2*2 := by decide
  have inj := reversible N (by decide) h
  have moved (x : Fin 4) (nx : x ≠ 0) : T x ≠ x := by
    intro e
    obtain ⟨s,hs,a,b⟩ := together N (by decide) x 0
    apply nx
    apply h s hs
    intro i
    rw [show T^[i] x = x from IsFixedPt.iterate e i,
        show T^[i] 0 = 0 from IsFixedPt.iterate hz i]
    exact iff_of_true a b
  have nz (x : Fin 4) (nx : x ≠ 0) : T x ≠ 0 := fun e => nx (inj (e.trans hz.symm))
  have table : ∀ a b c : Fin 4, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ 1 → b ≠ 2 → c ≠ 3 →
      a ≠ b → b ≠ c → a ≠ c → (a=2 ∧ b=3 ∧ c=1) ∨ (a=3 ∧ b=1 ∧ c=2) := by decide +kernel
  rcases table (T 1) (T 2) (T 3) (nz 1 (by decide)) (nz 2 (by decide)) (nz 3 (by decide))
      (moved 1 (by decide)) (moved 2 (by decide)) (moved 3 (by decide))
      (inj.ne (by decide)) (inj.ne (by decide)) (inj.ne (by decide)) with ⟨a,b,c⟩ | ⟨a,b,c⟩
  · left; funext x; fin_cases x
    · exact hz
    · exact a
    · exact b
    · exact c
  · right; funext x; fin_cases x
    · exact hz
    · exact a
    · exact b
    · exact c

theorem examples : ∀ x y : Fin 4, compareBit (forward x) (forward y) = compareBit x y ∧
    compareBit (backward x) (backward y) = compareBit x y ∧
    forward (forward x) = (forward x ^^^ x) ∧ backward (backward x) = (backward x ^^^ x) ∧
    backward (forward x) = x ∧ forward (backward x) = x := by decide +kernel

theorem twoAnswers : Enough 2 2 forward ∧ Enough 2 2 backward := by
  have test : ∀ s : Finset (Fin 4), s.card = 2 → ∀ x y : Fin 4, (x ∈ s ↔ y ∈ s) →
      ((forward x ∈ s ↔ forward y ∈ s) → x = y) ∧
      ((backward x ∈ s ↔ backward y ∈ s) → x = y) := by decide +kernel
  exact ⟨fun s hs x y e => (test s hs x y (e 0 (by decide))).1 (e 1 (by decide)),
         fun s hs x y e => (test s hs x y (e 0 (by decide))).2 (e 1 (by decide))⟩
end Otherness.Turns
