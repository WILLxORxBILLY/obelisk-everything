import Detector

/-! Feedback permits loss but does not require it. An exchange expression
at each register can be sensitive to the other and still be its own
simultaneous inverse. The program uses no branch on input equality. -/
namespace Obelisk.Reversibility.SafeLoop
open Obelisk.One Obelisk.Composition Function
noncomputable section
variable {P : Type} {H : Op P} {i o e : P}

def move (H : Op P) (i o e y : P) :=
  s H e (reply H i o e (s H o (s H i e o) y))

def together (H : Op P) (i o e : P) (v : P × P) :=
  (move H i o e v.2 v.1,move H i o e v.1 v.2)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem active : move H i o e e = s H e (s H i o e) := by
  have swap := (h.fourth i e o ie io oe.symm).2.2.2.2.2.1
  unfold move
  rw [swap,(two_values h io ie oe).1]

theorem quiet {y : P} (ne : y ≠ e) (x : P) : move H i o e y x = x := by
  have swap := (h.fourth i e o ie io oe.symm).2.2.2.2.2.1
  have undo : Involutive (s H o (s H i e o)) := ((axiom_iff H).mp h).twice _ _
  have nz : s H o (s H i e o) y ≠ i := fun eq => ne (undo.injective (eq.trans swap.symm))
  unfold move
  rw [(two_values h io ie oe).2 _ nz]
  simp

theorem invariant (x y : P) : move H i o e y x = e ↔ x = e := by
  have fixed : move H i o e y e = e := by
    by_cases ye : y = e
    · rw [ye,active h io ie oe]
      exact ((axiom_iff H).mp h).anchor (of_triple io ie oe) _ _
        (h.fourth i o e io ie oe).2.2.1.symm
    exact quiet h io ie oe ye _
  have rev : Involutive (move H i o e y) := ((axiom_iff H).mp h).twice _ _
  exact ⟨fun eq => rev.injective (eq.trans fixed.symm),fun eq => eq.symm ▸ fixed⟩

theorem undo (x y : P) :
    move H i o e (move H i o e x y) (move H i o e y x) = x := by
  have eq : move H i o e (move H i o e x y) = move H i o e y := by
    by_cases ne : y = e
    · rw [(invariant h io ie oe y x).mpr ne,ne]
    funext p
    rw [quiet h io ie oe (mt (invariant h io ie oe y x).mp ne),quiet h io ie oe ne]
  rw [eq]
  exact ((axiom_iff H).mp h).twice _ _ _

theorem safe_and_coupled :
    Involutive (together H i o e) ∧
    together H i o e (i,i) = (i,i) ∧
    together H i o e (i,e) = (o,e) ∧
    together H i o e (e,i) = (e,o) := by
  have left : move H i o e e i = o := by
    rw [active h io ie oe]
    exact (h.fourth i o e io ie oe).2.2.2.2.1
  refine ⟨fun v => Prod.ext (undo h io ie oe v.1 v.2) (undo h io ie oe v.2 v.1),?_⟩
  simp [together,quiet h io ie oe ie,left]

end
end Obelisk.Reversibility.SafeLoop
#print axioms Obelisk.Reversibility.SafeLoop.invariant
#print axioms Obelisk.Reversibility.SafeLoop.safe_and_coupled
