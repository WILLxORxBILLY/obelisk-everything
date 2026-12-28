import Depth
import Undo

/-! What if the identical distinguishing test has to work after a prefix? -/
namespace Single
open Future Turns Depth
set_option autoImplicit false
variable {O : Type} (c : Table) (v : X → O)

def Unchanged := ∀ p t x y, row (R c) v x t ≠ row (R c) v y t →
    row (R c) v (run (R c) p x) t ≠ row (R c) v (run (R c) p y) t

def Adequate := ∀ x y, v x = v y → Same (R c) v x y

theorem iff_now : Unchanged c v ↔ Adequate c v := by
  constructor
  · intro h x y eq w
    apply Classical.byContradiction
    intro e
    have n := h (Undo.back w) [] (run (R c) w x) (run (R c) w y) e
    rw [Undo.left,Undo.left] at n
    exact n eq
  · intro h p t x y old same
    have r := h (run (R c) t (run (R c) p x)) (run (R c) t (run (R c) p y)) same
    have e := r (Undo.back t ++ Undo.back p ++ t)
    simp only [row,run_append,Undo.left] at e
    exact old e

theorem alternatives : Unchanged c v ↔
    Constant v ∨ (Blind v ∧ ∀ x y, v x = v y → x.2 = y.2) ∨ Function.Injective v := by
  rw [iff_now]
  constructor
  · intro h
    by_cases k : Constant v
    · exact .inl k
    right
    by_cases b : Blind v
    · refine .inl ⟨b,?_⟩
      intro x y eq
      rcases trichotomy.mp (h _ _ eq) with e|⟨e,_⟩|e
      · exact congrArg Prod.snd e
      · exact e
      · exact (k e).elim
    right
    intro x y eq
    rcases trichotomy.mp (h _ _ eq) with e|⟨_,e⟩|e
    · exact e
    · exact (b e).elim
    · exact (k e).elim
  · rintro (k | ⟨b,h⟩ | inj) x y eq
    · exact fun _ => k _ _
    · exact full c (.inr (.inl ⟨h x y eq,b⟩))
    · exact full c (.inl (inj eq))

#print axioms iff_now
#print axioms alternatives
end Single
