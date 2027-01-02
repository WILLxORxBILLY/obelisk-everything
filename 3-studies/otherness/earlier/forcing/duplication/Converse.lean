import Stability

/-! Verify that the extra extension condition is satisfiable. A nonconstant
single-output event in the control-free model can exclude at most one of
the four marks. Each such pattern extends to an actual fixed-label test. -/
namespace Obelisk.Duplication
namespace Names

def possible (j : Fin 4) (x : Bag) := x j ≠ 0 ∨ H x j ≠ 0

theorem possible_valid (j : Fin 4) {z : Bag} (blank : ¬possible j z) :
    Valid z (possible j) := by
  have add (x y : Bag) : H (x+y) j = H x j + H y j := by
    fin_cases j <;> simp [H] <;> omega
  have sub (x y : Bag) : H (x-y) j = H x j - H y j := by
    fin_cases j <;> simp [H] <;> omega
  have twice (x : Bag) : H (H x) j = -(x j + x j) := by
    fin_cases j <;> simp [H] <;> omega
  intro x y
  simp only [possible,add,sub,twice,Pi.add_apply,Pi.sub_apply] at blank ⊢
  omega

theorem extend {P : Type} {o i e d : P}
    (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (di : d ≠ i) (do' : d ≠ o) (de : d ≠ e)
    (t : P → Prop) (pair : ∀ a b, a ≠ b → ¬t a → ¬t b → ∀ u, ¬t u) :
    ∃ z Q, Valid z Q ∧ (Q isMark ↔ t o) ∧ (Q isntMark ↔ t i) ∧
      (Q bothMark ↔ t e) ∧ (Q neitherMark ↔ t d) := by
  classical
  by_cases h : ∃ a, t a
  · obtain ⟨u,hu⟩ := h
    have rest {a b} (n : ¬t a) (ne : a ≠ b) : t b := by
      by_contra nb
      exact pair a b ne n nb u hu
    by_cases ho : t o
    · by_cases hi : t i
      · by_cases he : t e
        · by_cases hd : t d
          · exact ⟨isMark,fun _ => True,fun _ _ => Iff.rfl,by simp [ho,hi,he,hd]⟩
          · refine ⟨neitherMark,possible 2,possible_valid _ (by simp [possible,H,neitherMark]),?_⟩
            simp [possible,H,isMark,isntMark,bothMark,neitherMark,ho,hi,he,hd]
        · refine ⟨bothMark,possible 3,possible_valid _ (by simp [possible,H,bothMark]),?_⟩
          simp [possible,H,isMark,isntMark,bothMark,neitherMark,ho,hi,he,rest he de.symm]
      · refine ⟨isntMark,possible 0,possible_valid _ (by simp [possible,H,isntMark]),?_⟩
        simp [possible,H,isMark,isntMark,bothMark,neitherMark,ho,hi,rest hi ie,rest hi di.symm]
    · refine ⟨isMark,possible 1,possible_valid _ (by simp [possible,H,isMark]),?_⟩
      simp [possible,H,isMark,isntMark,bothMark,neitherMark,ho,rest ho io.symm,rest ho oe,rest ho do'.symm]
  · push Not at h
    exact ⟨isMark,fun _ => False,fun _ _ => Iff.rfl,by simp [h]⟩
end Names

namespace Machine
open Obelisk.One

theorem extension_iff {P : Type} {H : Op P} {A : P → Prop} {i o e : P}
    (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Extends H A i o e ↔ ¬Copies H A i o e := by
  refine ⟨fun ext => (stable_iff h io ie oe).mp (stable_of_extension ext),?_⟩
  intro no f hf
  obtain ⟨di,do',de,_⟩ := h.fourth i o e io ie oe
  exact Names.extend io ie oe di do' de (trial f i o e)
    (fun _ _ ne x y _ => no_leak h io ie oe no hf ne x y)

end Machine
end Obelisk.Duplication
#print axioms Obelisk.Duplication.Names.possible_valid
#print axioms Obelisk.Duplication.Names.extend
#print axioms Obelisk.Duplication.Machine.extension_iff
