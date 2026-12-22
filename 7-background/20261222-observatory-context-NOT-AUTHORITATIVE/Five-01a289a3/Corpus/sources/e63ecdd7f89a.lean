import RefFibres

/-! Run the recovery criterion on the future responses of an individual depth. Every present ambiguity is exposed by one of the three next writes. On a band a single order bit restores the whole transport on either arm. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
variable {o : Bool} {s : Fin 4}

def nextRecord (f : Depth) (w : Path) := (f w,fun j : Key => f (j::w))

theorem step_equiv (h : Reads k f) (u v : Path) :
    nextRecord f u = nextRecord f v ↔ output k u = output k v := by
  have shift : ∀ k g l, project k g = project k l → ∀ j,
      project k (gmul (mark j) g) = project k (gmul (mark j) l) := by
    intro k g l e j; rw [section_law.2.2.2.2.2,section_law.2.2.2.2.2,e]
  constructor
  · intro e
    have eq : f u = f v := congrArg Prod.fst e
    have sep (u v : Path) (ne : visibleAt u ≠ visibleAt v) (b : f u = f v)
        (y : nextRecord f u = nextRecord f v) : False := by
      have table : ∀ k g l, Context.visible g ≠ Context.visible l →
          ∃ j, project k (gmul (mark j) g) = project k l ∧
            Context.visible (gmul (mark j) l) = Context.visible g ∧
            project k (gmul (mark j) l) ≠ project k g ∨
            project k (gmul (mark j) l) = project k g ∧
            Context.visible (gmul (mark j) g) = Context.visible l ∧
            project k (gmul (mark j) g) ≠ project k l := by decide +kernel
      obtain ⟨j,d⟩ := table k (home u) (home v) ne
      have z : f (j::u) = f (j::v) := congrFun (congrArg Prod.snd y) j
      rcases d with ⟨m,n,r⟩|⟨m,n,r⟩
      · exact r (h.sign (j::v) u n (z.symm.trans ((h.via (j::u) v m).trans b.symm)))
      · exact r (h.sign (j::u) v n (z.trans ((h.via (j::v) u m).trans b)))
    exact h.sign _ _ (Classical.byContradiction (fun n => sep _ _ n eq e)) eq
  · intro e
    exact Prod.ext (h.via _ _ e) (funext fun j => h.via (j::u) (j::v) (shift _ _ _ e j))

theorem context_exact (h : Reads k f) (u v : Path) :
    (∀ t : Path, f (t++u) = f (t++v)) ↔ output k u = output k v := by
  constructor
  · intro e
    exact (step_equiv h u v).mp (Prod.ext (e []) (funext fun j => e [j]))
  · intro z t
    apply h.via
    unfold output at *
    rw [(Joint.append true (wired false) _ _).1,(Joint.append true (wired false) _ _).1,
      section_law.2.2.2.2.2,section_law.2.2.2.2.2,z]

def addBit (f : Depth) (B : Path → Bool) (w : Path) := (f w,B w)

theorem restore (D : Data P k) (a : Leg P f L) (h : Reads o f)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    (u v : Path) : addBit f (sideBit j) u = addBit f (sideBit j) v ↔ output o u = output o v := by
  constructor
  · intro e
    have y : f u = f v := congrArg Prod.fst e
    have z := congrArg Context.visible ((leg_iff D a u v).mp y)
    change visibleAt (L u) = visibleAt (L v) at z
    rw [fold,fold] at z
    apply h.sign _ _ _ y
    exact (by unfold onLine; decide +kernel : ∀ j s x y, ¬onLine j s →
      foldTo j s x = foldTo j s y → Two.chi x (axis j) = Two.chi y (axis j) → x = y)
      _ _ _ _ n z (congrArg Prod.snd e)
  · intro e
    exact Prod.ext (h.via _ _ e) (congrArg (fun t => Two.chi t (axis j)) (vis_of_output e))

theorem everywhere (D : Data P k) (a : Leg P f L) (h : Reads o f) (B : Band P j b)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    (u : Path) : ∃ v, f v = f u ∧ sideBit j v ≠ sideBit j u ∧ nextRecord f v ≠ nextRecord f u := by
  obtain ⟨v,t,y⟩ := twin_sign D a B fold h u (Circuit.xor (visibleAt u) s)
    ((by unfold onLine; decide +kernel : ∀ j s x, ¬onLine j s →
      foldTo j s x = foldTo j s (Circuit.xor x s)) _ _ _ n)
  have diff : sideBit j v ≠ sideBit j u := by
    unfold sideBit; rw [t]
    exact (by unfold onLine; decide +kernel : ∀ j s x, ¬onLine j s →
      Two.chi (Circuit.xor x s) (axis j) ≠ Two.chi x (axis j)) _ _ _ n
  exact ⟨v,y,diff,fun m => diff (congrArg Prod.snd
    ((restore D a h n fold v u).mpr ((step_equiv h v u).mp m)))⟩

#print axioms step_equiv
#print axioms context_exact
#print axioms restore
#print axioms everywhere
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
