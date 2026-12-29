import Phase
/-! A class touching two visible names already absorbs every manual turn.
    Only existence of a crossing out of a pair and idle behaviour are needed. -/
set_option autoImplicit false
namespace Moving
variable {X A I L : Type}
theorem absorb (act : A → X → X) (v : X → I) (q : X → L)
    (pred : Phase.Predict act q)
    (third : ∀ a x y z, v x ≠ v y → v z ≠ v x → v z ≠ v y →
      act a x = x ∨ act a y = y ∨ act a z = z)
    (escape : ∀ x y, v x ≠ v y →
      ∃ a w, (w = x ∨ w = y) ∧ v (act a w) ≠ v x ∧ v (act a w) ≠ v y ∧
        (act a x = x ∨ act a y = y))
    (x y : X) (e : q x = q y) (dif : v x ≠ v y) :
    ∀ a t, q t = q x → q (act a t) = q t := by
  have idle (a : A) (w t : X) (ew : q w = q x) (et : q t = q x) (h : act a w = w) :
      q (act a t) = q t := by rw [pred a t w (et.trans ew.symm),h,ew,et]
  obtain ⟨b,w,hw,hx,hy,hb⟩ := escape x y dif
  have ew : q w = q x := by rcases hw with rfl|rfl <;> first | rfl | exact e.symm
  have ez : q (act b w) = q x := by
    rcases hb with h|h
    · exact (idle b x w rfl ew h).trans ew
    · exact (idle b y w e.symm ew h).trans ew
  intro a t et
  rcases third a x y (act b w) dif hx hy with h | h | h
  · exact idle a x t rfl et h
  · exact idle a y t e.symm et h
  · exact idle a (act b w) t ez et h

#print axioms absorb
end Moving
