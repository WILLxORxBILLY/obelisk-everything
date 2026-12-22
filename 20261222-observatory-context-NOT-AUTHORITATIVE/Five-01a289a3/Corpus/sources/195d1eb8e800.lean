import AxisProbe

/-! Three handoffs when feedback is allowed, four for a fixed schedule. Even with feedback the identity graph requires five for all three directions. Each bound counts handoffs after the initial write. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def atMove (s : Label) (b : Bool) (ds : List Bool) (n : Nat) :=
  (travel s b (ds.take n)).path

def Hit (P : Chart) (s : Label) (b : Bool) (ds : List Bool) (j : Key) :=
  ∃ t, t ≤ ds.length ∧ EqualFeet P (atMove s b ds t) ∧
    visibleAt (atMove s b ds t) = Context.visible (mark j)

def feedback (a : Bool) := [false,a,true]

theorem feedback_two (h : Shape P i) (s : Label) (b a : Bool)
    (read : a = true ↔ EqualFeet P [s]) :
    ∃ j l, j ≠ l ∧ Hit P s b (feedback a) j ∧ Hit P s b (feedback a) l := by
  let g (s : Label) (b a : Bool) (t : Fin 4) := home (atMove s b (feedback a) t.val)
  have good : ∀ i s b a, (a = true ↔ Graph i (home [s])) →
      ∃ t u : Fin 4, Graph i (g s b a t) ∧ Graph i (g s b a u) ∧
        ∃ j l : Key, j ≠ l ∧ Context.visible (g s b a t) = Context.visible (mark j) ∧
          Context.visible (g s b a u) = Context.visible (mark l) := by
    unfold Graph g; decide +kernel
  obtain ⟨t,u,x,y,j,l,n,e,f⟩ := good i s b a
    (read.trans ((together _ _).trans (h _)))
  have pick (r : Fin 4) (d : Key) (z : Graph i (g s b a r))
      (v : Context.visible (g s b a r) = Context.visible (mark d)) :
      Hit P s b (feedback a) d :=
    ⟨r.val,show r.val ≤ 3 by omega,(together _ _).mpr ((h _).mpr z),v⟩
  exact ⟨j,l,n,pick t j x e,pick u l y f⟩

theorem shorter_fixed (d e f : Bool) :
    ∃ i : Fin 4, ∀ j l, Hit (model i) 0 false [d,e,f] j →
      Hit (model i) 0 false [d,e,f] l → j = l := by
  let g d e f (t : Fin 4) := home (atMove 0 false [d,e,f] t.val)
  have bad : ∀ d e f, ∃ i j, ∀ t, Graph i (g d e f t) →
      Context.visible (g d e f t) = 0 ∨
      Context.visible (g d e f t) = Context.visible (mark j) := by
    unfold Graph g; decide +kernel
  obtain ⟨i,j,p⟩ := bad d e f
  have only (l) (h : Hit (model i) 0 false [d,e,f] l) : l = j := by
    obtain ⟨t,n,u,v⟩ := h
    change t ≤ 3 at n
    have a := p ⟨t,by omega⟩ ((model_shape i _).mp ((together _ _).mp u))
    exact (by decide : ∀ g l j, Context.visible g = Context.visible (mark l) →
      Context.visible g = 0 ∨ Context.visible g = Context.visible (mark j) → l = j) _ _ _ v a
  exact ⟨i,fun l r u v => (only l u).trans (only r v).symm⟩

theorem shorter_any (a b c d : Bool) :
    (∀ j l, Hit (model 0) 0 false [a,b] j → Hit (model 0) 0 false [a,b] l → j = l) ∧
    ∃ j, ¬Hit (model 0) 0 false [a,b,c,d] j := by
  have one : ∀ a b (t : Fin 3), Graph 0 (home (atMove 0 false [a,b] t.val)) →
      t.val = 1 := by unfold Graph; decide +kernel
  have miss : ∀ a b c d, ∃ j, ∀ t : Fin 5,
      Graph 0 (home (atMove 0 false [a,b,c,d] t.val)) →
      visibleAt (atMove 0 false [a,b,c,d] t.val) ≠ Context.visible (mark j) := by
    unfold Graph; decide +kernel
  have at_one (j) (h : Hit (model 0) 0 false [a,b] j) :
      visibleAt (atMove 0 false [a,b] 1) = Context.visible (mark j) := by
    obtain ⟨t,n,u,v⟩ := h
    change t ≤ 2 at n
    have e : t = 1 := one a b ⟨t,by omega⟩ ((model_shape 0 _).mp ((together _ _).mp u))
    rwa [e] at v
  obtain ⟨j,p⟩ := miss a b c d
  refine ⟨fun l r u v => ?_,j,?_⟩
  · exact (by decide : ∀ l r, Context.visible (mark l) = Context.visible (mark r) → l = r)
      _ _ ((at_one l u).symm.trans (at_one r v))
  · rintro ⟨t,n,u,v⟩
    change t ≤ 4 at n
    exact p ⟨t,by omega⟩ ((model_shape 0 _).mp ((together _ _).mp u)) v

#print axioms feedback_two
#print axioms shorter_fixed
#print axioms shorter_any
end TwistStudy.Memory.React.Formation.Handoff.Meridian
