import Pair
import Oct
namespace Directions
variable {I V : Type} [DecidableEq I] {s : Space V} (f : Frame s I)
structure Placement (s : Space V) where
  run : V → V
  back : V → V
  left : ∀ x, back (run x) = x
  right : ∀ x, run (back x) = x
  iso : ∀ x y, s.B (run x) (run y) = s.B x y

def profileAt (x : V) := fun j => s.B x (f.e j)
def rel (g h : Placement s) := fun x => g.back (h.run x)
def cross (g h : Placement s) := fun i => profileAt f (rel g h (f.e i))

theorem physical_cross (g h : Placement s) (i j : I) :
    cross f g h i j = s.B (h.run (f.e i)) (g.run (f.e j)) := by
  unfold cross profileAt
  rw [← g.iso (rel g h (f.e i)) (f.e j)]
  simp [rel,g.right]

theorem rel_iso (g h : Placement s) (x y : V) :
    s.B (rel g h x) (rel g h y) = s.B x y := by
  rw [← g.iso]
  simp [rel,g.right,h.iso]

theorem cross_iff (g h u v : Placement s) :
    cross f g h = cross f u v ↔ rel g h = rel u v := by
  constructor
  · intro e
    have t (i : I) : rel g h (f.e i) = rel u v (f.e i) :=
      f.sep _ _ (fun j => congrFun (congrFun e i) j)
    funext x
    obtain ⟨z,hz⟩ : ∃ z, rel g h z = rel u v x :=
      ⟨h.back (g.run (rel u v x)), by simp [rel,h.right,g.left]⟩
    rw [← hz]
    suffices x = z by rw [this]
    apply f.sep
    intro j
    rw [← rel_iso u v x (f.e j),← rel_iso g h z (f.e j),t,hz]
  · intro e
    unfold cross
    rw [e]

theorem relative_recovery :
    Recover (fun w : Placement s × Placement s => cross f w.1 w.2)
            (fun w => rel w.1 w.2) := by
  rw [fibre]
  exact fun _ _ => (cross_iff f _ _ _ _).mp

def anonymous (P : V → Prop) (g : Placement s) :=
  fun p : I → Bool => ∃ x, P x ∧ (fun j => s.B x (g.run (f.e j))) = p

theorem image_profile (P : V → Prop) (g : Placement s) (y : V) :
    anonymous f P g (profileAt f y) ↔ P (g.run y) := by
  constructor
  · rintro ⟨x,hx,eq⟩
    have a : g.back x = y := by
      apply f.sep
      intro j
      rw [← g.iso,g.right]
      exact congrFun eq j
    rwa [← a,g.right]
  · intro z
    exact ⟨_,z,funext fun j => g.iso y (f.e j)⟩

theorem anonymous_iff (P : V → Prop) (g h : Placement s) :
    anonymous f P g = anonymous f P h ↔ ∀ y, P (g.run y) ↔ P (h.run y) := by
  constructor
  · intro eq y
    rw [← image_profile f P g,← image_profile f P h,eq]
  · intro e
    have inc (u v : Placement s) (d : ∀ y, P (u.run y) → P (v.run y)) (p : I → Bool) :
        anonymous f P u p → anonymous f P v p := by
      rintro ⟨x,hx,rfl⟩
      refine ⟨v.run (u.back x),d _ (by rwa [u.right]),?_⟩
      funext j
      rw [v.iso,← u.iso (u.back x),u.right]
    exact funext fun p => propext ⟨inc g h (fun y => (e y).mp) p,inc h g (fun y => (e y).mpr) p⟩

theorem anonymous_repair {X : Type} (r : X → Placement s) (P : V → Prop) :
    Recover (fun x => anonymous f P (r x)) (fun x => (r x).run) ↔
    ∀ a b, (∀ y, P ((r a).run y) ↔ P ((r b).run y)) → (r a).run = (r b).run := by
  rw [fibre]
  simp only [anonymous_iff]

theorem invariant_collision {X : Type} (r : X → Placement s) (P : V → Prop)
    (a b : X) (inv : ∀ y, P ((r a).run y) ↔ P ((r b).run y))
    (ne : (r a).run ≠ (r b).run) :
    ¬ Recover (fun x => anonymous f P (r x)) (fun x => (r x).run) := by
  rw [anonymous_repair]
  exact fun h => ne (h a b inv)

theorem oct_transition (i j : Fin 8) (ne : i ≠ j) :
    Recover (read oct i) Subtype.val ∧ Recover (read oct j) Subtype.val ∧
    ¬ Recover (retained oct i j) Subtype.val ∧
    Recover (fun w : Two oct i j => (make octQ).B (w.val i) (oct.e j)) Subtype.val :=
  ⟨oct_all i,oct_all j,minimum_safe_pair oct i j ne (oct_norms i) (oct_norms j)⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms physical_cross
#print axioms rel_iso
#print axioms cross_iff
#print axioms relative_recovery
#print axioms image_profile
#print axioms anonymous_iff
#print axioms anonymous_repair
#print axioms invariant_collision
#print axioms oct_transition
end Directions
