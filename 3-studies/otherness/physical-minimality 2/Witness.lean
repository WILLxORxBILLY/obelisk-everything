import Relation

/-! A physical excess always has a short first arm when every state
can be distinguished from every other by some reachable comparison. -/
namespace Physical
open ChangeQuestion Return Layer
set_option autoImplicit false
variable {S : Type} (M : Machine Q S) (s : S) (R : S → S → Bool)

def twins (u v : Word) := ∀ w, paired M s R u w = paired M s R v w
def nineRows := ∀ i j, twins M s R [i,j] (rep (state [i,j]))
def accessible := ∀ u v, twins M s R u v → meet M s u v

theorem from_reach (reach : live M s) (sep : separates R) : accessible M s R := by
  intro u v h
  apply sep
  intro t
  obtain ⟨w,rfl⟩ := reach t
  exact h w

theorem rows (d : Data M s) (a : accessible M s R) :
    small M s ↔ nineRows M s R := by
  rw [test M s d]
  constructor
  · intro e i j w
    have h : go M s [i,j] = go M s (rep (state [i,j])) := (e i j).mpr (base _).symm
    unfold paired; rw [h]
  · intro e i j
    exact ⟨fun _ => (base _).symm,fun _ => a _ _ (e i j)⟩

theorem witness (d : Data M s) (a : accessible M s R) (extra : ¬ small M s) :
    ∃ i j w, paired M s R [i,j] w ≠ paired M s R (rep (state [i,j])) w := by
  apply Classical.byContradiction
  intro no
  apply extra
  apply (rows M s R d a).mpr
  intro i j w
  exact Classical.byContradiction (fun e => no ⟨i,j,w,e⟩)

/-- An exact split into two obstructions. Either a row differs,
or a pair of distinct reachable states share a row. -/
theorem boundary (d : Data M s) :
    small M s ↔ nineRows M s R ∧
      (∀ i j, twins M s R [i,j] (rep (state [i,j])) →
        meet M s [i,j] (rep (state [i,j]))) := by
  rw [test M s d]
  constructor
  · intro h
    have e (i j : Q) : go M s [i,j] = go M s (rep (state [i,j])) :=
      (h i j).mpr (base _).symm
    exact ⟨fun i j w => by unfold paired; rw [e],fun i j _ => e i j⟩
  · rintro ⟨t,h⟩ i j
    exact ⟨fun _ => (base _).symm,fun _ => h i j (t i j)⟩

end Physical
#print axioms Physical.from_reach
#print axioms Physical.rows
#print axioms Physical.witness
#print axioms Physical.boundary
