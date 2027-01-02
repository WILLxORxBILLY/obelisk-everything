import Optimal
namespace Directions
variable {I V J : Type} [DecidableEq I] {s : Space V} (f : Frame s I)
theorem same_displacement (g h u v : Placement s) :
    cross f g h = cross f u v ↔
      (displacement g u).run = (displacement h v).run := by
  rw [cross_iff]
  constructor
  · intro e
    funext x
    have a := congrArg u.run (congrFun e (h.back x))
    simpa [rel,h.right,u.right,displacement] using a
  · intro e
    funext x
    have a := congrArg u.back (congrFun e (h.run x))
    simpa [displacement,h.left,u.left,rel] using a

def network (edge : J → J → Prop) (P : V → Prop) (w : J → Placement s) :=
  ((fun j => anonymous f P (w j)),
   fun i j (_ : edge i j) => cross f (w i) (w j))

theorem network_fibre (edge : J → J → Prop) (P : V → Prop) (w z : J → Placement s) :
    network f edge P w = network f edge P z ↔
    (∀ i y, P ((displacement (w i) (z i)).run y) ↔ P y) ∧
    (∀ i j, edge i j →
      (displacement (w i) (z i)).run = (displacement (w j) (z j)).run) := by
  constructor
  · intro e
    have a : (fun j => anonymous f P (w j)) = (fun j => anonymous f P (z j)) :=
      congrArg Prod.fst e
    refine ⟨fun i => (stabilizer_iff f _ _ _).mp (congrFun a i),?_⟩
    intro i j d
    apply (same_displacement f _ _ _ _).mp
    exact congrArg (fun t => t.2 i j d) e
  · rintro ⟨a,b⟩
    apply Prod.ext
    · exact funext fun i => (stabilizer_iff f _ _ _).mpr (a i)
    · exact funext fun i => funext fun j => funext fun d =>
        (same_displacement f _ _ _ _).mpr (b i j d)

theorem network_optimal (edge : J → J → Prop) {X Y : Type}
    (w : X → J → Placement s) (target : X → Y) :
    (∃ P, respectsBasis f P ∧ Recover (fun x => network f edge P (w x)) target) ↔
    Recover (fun x => network f edge (generatorSet f) (w x)) target := by
  simp only [fibre]
  constructor
  · rintro ⟨P,inv,dec⟩ a b e
    obtain ⟨u,v⟩ := (network_fibre f _ _ _ _).mp e
    exact dec a b ((network_fibre f _ _ _ _).mpr ⟨fun i => inv _ (u i),v⟩)
  · exact fun d => ⟨generatorSet f,fun _ h => h,d⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms same_displacement
#print axioms network_fibre
#print axioms network_optimal
end Directions
