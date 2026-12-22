import FeedSignal

/-! The full classification on the original chart. Every strict handoff exposes the middle transport to the arm's own depth triple. The local replacement event resolves the last step. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}
variable {m : Return.Machine} {pt : Point} {c e : Kit} {A : Dec}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def access (o : Bool) (f : Depth) :=
  Recovers (trace f) (fun z => output o (middle z)) ∧
  ∀ (s : Key) (side start : Bool),
    Recovers (localView s f side start) (fun z => output o (extended start z)) ∧
    Recovers (readLocal (s := s) f side start) (fun z => output o (extended start z))

theorem recapture (c : form o f i a b) : access o f :=
  ⟨interior c,fun _ _ _ => ⟨at_end c _ _ _,no_color_input c _ _ _⟩⟩

theorem from_point (p : ∀ u v, f u = f v ↔ output o u = output o v) :
    access o f ∧ ∀ l, localOnly f l := by
  refine ⟨⟨(closed_window p).1,fun s side start => ⟨?_,?_⟩⟩,fun l => ?_⟩
  · apply criterion.mpr
    intro u v e
    have d : f (finish (stepSpan start u.2 u.1)) = f (finish (stepSpan start v.2 v.1)) :=
      congrArg (fun t => t.1.2.2) e
    rw [there,there] at d
    exact (p _ _).mp d
  · apply criterion.mpr
    intro u v e
    have l : localLog f (extended start u) = localLog f (extended start v) := congrArg Prod.fst e
    exact (p _ _).mp (List.cons.inj l).1
  · exact criterion.mpr fun u v eq => (p _ _).mpr
      (by rw [apply_letter,apply_letter,(p u v).mp eq])

theorem continuation {X : Type} {r : X → Y} {finishAt : X → Path}
    (h : Reads o f) (read : Recovers r (fun x => output o (finishAt x))) :
    Recovers r (fun x => visibleAt (finishAt x)) ∧
    (∀ j t, Recovers r (fun x => part j (axis t) (finishAt x))) ∧
    ∀ t : Path, Recovers r (fun x => f (t ++ finishAt x)) := by
  refine ⟨criterion.mpr fun u v e => vis_of_output (criterion.mp read u v e),
    fun j t => criterion.mpr fun u v e => congrArg (foldTo _ _) (vis_of_output
      (criterion.mp read u v e)),?_⟩
  exact fun t => criterion.mpr fun u v e =>
    (context_exact h _ _).mpr (criterion.mp read u v e) t

def gridResult (P : Chart) (k : Bool) (j : Key) :=
  ∃ i t, i ≠ t ∧ i ≠ j ∧ t ≠ j ∧ limited (left P) j i ∧ limited (right P) j t ∧
  coupling P j i t ∧
  (∀ w, sideBit j w = decide (part j (axis i) w ≠ part j (axis t) w)) ∧
  access k (left P) ∧ access (!k) (right P) ∧
  (∀ s (m : Key → Bool),
    determines s k (left P) m ∧ determines s (!k) (right P) m ↔
      m = marker j ∨ m = fun x => !(marker j x)) ∧
  ∀ s slot start (Y : Type) (m : Bool → Y),
    (Recovers (fun u : Hist s × Bool =>
      (localLog (left P) (extended start u),m (slotChange slot start u.1 u.2)))
      (fun u => output k (extended start u)) ↔ m false ≠ m true) ∧
    (Recovers (fun u : Hist s × Bool =>
      (localLog (right P) (extended start u),m (slotChange slot start u.1 u.2)))
      (fun u => output (!k) (extended start u)) ↔ m false ≠ m true)

theorem off_axis (h : limited f j i) : i ≠ j := by
  rintro rfl
  exact h.2.2.2.1 ((by decide : ∀ i, part i (axis i) [] = part i (axis i) [i]) _)

theorem grid (D : Data P k) (feet : Feet P) (B : Band P j b) (rect : Rectangle P) :
    gridResult P k j := by
  obtain ⟨_,_,h⟩ := selections feet
  obtain ⟨i,t,n,x,y,l,r,d⟩ := reciprocal D h B rect
  have p := off_axis x
  have q := off_axis y
  obtain ⟨_,_,L⟩ := compress D.first x p
  obtain ⟨_,_,R⟩ := compress D.second y q
  have act := combine (interact D.first L x y l) (interact D.second R y x r)
  exact ⟨i,t,n,p,q,x,y,act,d,recapture L,recapture R,common_mark n p q L R,
    fun _ _ _ _ _ => ⟨slot_exact L _ _ _ _,slot_exact R _ _ _ _⟩⟩

theorem result (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (reuse : Reuse m pt) (J : Join m pt A P c e)
    (p : FaithfulPoint m pt P) (l : OrderTest (left P)) (y : OrderTest (right P))
    (d : Feet P) (cl : FlatProduct P) :
    ∃ k, Quotients c e k ∧ Data P k ∧ access k (left P) ∧ access (!k) (right P) ∧
      ((Rectangle P ∧ ∃ j b, Band P j b ∧ gridResult P k j) ∨
       (¬Rectangle P ∧ Coordinates P k ∧ ∀ l, localOnly (left P) l ∧ localOnly (right P) l)) := by
  obtain ⟨reg,_,T,k,q⟩ := responsive_data hf hz a ha reuse J p l y
  by_cases rect : Rectangle P
  · obtain ⟨j,b,B⟩ := full_band reg reuse J T p d cl rect
    have D := observed reg J q p
    have u := grid D d B rect
    obtain ⟨_,_,_,_,_,_,_,_,_,g,t,_⟩ := u
    exact ⟨k,q,D,g,t,.inl ⟨rect,j,b,B,grid D d B rect⟩⟩
  · obtain ⟨o,Q,C⟩ := exact_gap reuse J T p d cl rect
    have L := from_point (o := o) C.1
    have R := from_point (o := !o) C.2
    exact ⟨o,Q,observed reg J Q p,L.1,R.1,.inr ⟨rect,C,fun i => ⟨L.2 i,R.2 i⟩⟩⟩

#print axioms recapture
#print axioms from_point
#print axioms continuation
#print axioms off_axis
#print axioms grid
#print axioms result
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
