import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel

namespace Obelisk.SelfReference
variable {V : Type} [AddCommGroup V]

structure Form (V : Type) [AddCommGroup V] where
  B : V → V → Bool
  twice : ∀ x : V, x + x = 0
  sym : ∀ x y, B x y = B y x
  diag : ∀ x, B x x = false
  left : ∀ x y z, B (x+y) z = (B x z ^^ B y z)

namespace Form
variable (F : Form V)
theorem right (x y z : V) : F.B x (y+z) = (F.B x y ^^ F.B x z) := by
  rw [F.sym,F.left,F.sym y,F.sym z]

def flip (v x : V) := if F.B x v then x+v else x

theorem additive (v x y : V) : F.flip v (x+y) = F.flip v x + F.flip v y := by
  unfold flip
  rw [F.left]
  cases F.B x v <;> cases F.B y v <;> simp
  · abel
  · abel
  · rw [add_add_add_comm,F.twice,add_zero]

theorem invol (v x : V) : F.flip v (F.flip v x) = x := by
  unfold flip
  cases h : F.B x v <;> simp [h,F.left,F.diag,add_assoc,F.twice]

theorem preserves (v x y : V) : F.B (F.flip v x) (F.flip v y) = F.B x y := by
  unfold flip
  cases h : F.B x v <;> cases k : F.B y v <;>
    simp [F.left,F.right,F.sym v y,h,k,F.diag]

/-- Any index type, including infinite systems. Inputs may name any nodes. -/
theorem rewire {I : Type} (l r : I → I) (state : I → V)
    (sol : ∀ i, state i = state (l i) + state (r i)) (v : V) :
    (∀ i, F.flip v (state i) = F.flip v (state (l i)) + F.flip v (state (r i))) ∧
    (∀ i j, F.B (F.flip v (state i)) (F.flip v (state j)) = F.B (state i) (state j)) := by
  exact ⟨fun i => (congrArg (F.flip v) (sol i)).trans (F.additive _ _ _),
    fun i j => F.preserves _ _ _⟩

theorem exchange (a b : V) (h : F.B a b = true) :
    F.flip (a+b) (a+b) = a+b ∧ F.flip (a+b) a = b ∧ F.flip (a+b) b = a := by
  simp [flip,F.right a a b,F.right b a b,F.diag,h,F.sym b a,← add_assoc,F.twice]
  rw [add_comm b a,add_assoc,F.twice,add_zero]

theorem no_first (read : V → V) (natural : ∀ v x, read (F.flip v x) = F.flip v (read x))
    (a b : V) (h : F.B a b = true) : read (a+b) ≠ a := by
  intro found
  obtain ⟨fix,swap,_⟩ := F.exchange a b h
  have e := natural (a+b) (a+b)
  rw [fix,found,swap] at e
  rw [e,F.diag] at h
  contradiction

theorem no_pair (read : V → V → Prop)
    (natural : ∀ v x y, read (F.flip v x) (F.flip v y) ↔ read x y)
    (a b u : V) (h : F.B a b = true) (ha : F.B a u = false)
    (hb : F.B b u = false) (nz : u ≠ 0) :
    ¬ ∀ y, read (a+b) y ↔ y = a ∨ y = b := by
  intro found
  let v := a+b+u
  have fix : F.flip v (a+b) = a+b := by
    simp [flip,v,F.right (a+b) (a+b) u,F.diag,F.left a b u,ha,hb]
  have move : F.flip v a = b+u := by
    simp [flip,v,F.right,F.diag,h,ha,← add_assoc,F.twice]
  have hit := (natural v (a+b) a).mpr ((found a).mpr (.inl rfl))
  rw [fix,move,found] at hit
  rcases hit with e|e
  · have d := congrArg (F.B a) e
    simp [F.right,h,ha,F.diag] at d
  · exact nz (add_left_cancel (e.trans (add_zero b).symm))
end Form
end Obelisk.SelfReference
#print axioms Obelisk.SelfReference.Form.rewire
#print axioms Obelisk.SelfReference.Form.no_first
#print axioms Obelisk.SelfReference.Form.no_pair
