import Relative
namespace Directions
variable {I V : Type} [DecidableEq I] {s : Space V} (f : Frame s I)

def generatorSet (x : V) := ∃ i, f.e i = x
def respectsBasis (P : V → Prop) :=
  ∀ u : Placement s, (∀ y, generatorSet f (u.run y) ↔ generatorSet f y) →
  ∀ y, P (u.run y) ↔ P y

def displacement (g h : Placement s) : Placement s where
  run x := h.run (g.back x)
  back x := g.run (h.back x)
  left x := by simp [h.left,g.right]
  right x := by simp [g.left,h.right]
  iso x y := by rw [h.iso,← g.iso (g.back x),g.right,g.right]

theorem stabilizer_iff (P : V → Prop) (g h : Placement s) :
    anonymous f P g = anonymous f P h ↔
      ∀ y, P ((displacement g h).run y) ↔ P y := by
  rw [anonymous_iff]
  constructor
  · intro e y
    simpa [displacement,g.right] using (e (g.back y)).symm
  · intro e y
    simpa [displacement,g.left] using (e (g.run y)).symm

theorem finest (P : V → Prop) (inv : respectsBasis f P) (g h : Placement s) :
    anonymous f (generatorSet f) g = anonymous f (generatorSet f) h →
    anonymous f P g = anonymous f P h := by
  rw [stabilizer_iff,stabilizer_iff]
  exact inv _

theorem best_anonymous {X Y : Type} (r : X → Placement s) (t : X → Y) :
    (∃ P, respectsBasis f P ∧ Recover (fun x => anonymous f P (r x)) t) ↔
    Recover (fun x => anonymous f (generatorSet f) (r x)) t := by
  simp only [fibre]
  constructor
  · rintro ⟨P,inv,d⟩ a b e
    exact d a b (finest f P inv _ _ e)
  · exact fun d => ⟨generatorSet f,fun _ h => h,d⟩

theorem fixed_survivor (g h : Placement s) (i : I)
    (hg : g.run (f.e i) = f.e i) (hh : h.run (f.e i) = f.e i) :
    (displacement g h).run (f.e i) = f.e i := by
  change h.run (g.back (f.e i)) = f.e i
  have b := g.left (f.e i)
  rw [hg] at b
  rw [b,hh]

theorem equal_copy (g h : Placement s) :
    cross f g g = cross f h h := by
  rw [cross_iff]
  funext x
  simp [rel,g.left,h.left]

theorem no_absolute_from_cross {X : Type} (r : X → Placement s) (a b : X)
    (ne : (r a).run ≠ (r b).run) :
    ¬ Recover (fun w : X × X => cross f (r w.1) (r w.2)) (fun w => (r w.1).run) := by
  rw [fibre]
  exact fun d => ne (d (a,a) (b,b) (equal_copy f _ _))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms stabilizer_iff
#print axioms finest
#print axioms best_anonymous
#print axioms fixed_survivor
#print axioms equal_copy
#print axioms no_absolute_from_cross
end Directions
