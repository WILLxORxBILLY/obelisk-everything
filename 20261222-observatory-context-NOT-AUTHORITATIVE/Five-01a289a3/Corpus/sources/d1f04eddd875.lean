import AxisAlign

/-! All six one-direction faces are intersections of two distinct reference tests. A one-sided automorphism can implement the same restriction in a single equality. Its visible action is the original mixed update. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem split_band (j : Key) (b : Bool) :
    ∃ i l, i ≠ l ∧ ∀ g, band j b g ↔ Graph i g ∧ Graph l g := by
  revert j b; unfold band Graph; decide +kernel

theorem distinct_probes (i l : Fin 4) (n : i ≠ l) :
    ∃ j b, ∀ g, band j b g ↔ Graph i g ∧ Graph l g := by
  revert i l; unfold band Graph; decide +kernel

theorem two_references (q : Quotients c e k) (h : Band P j b) :
    ∃ r t, parity r = false ∧ parity t = false ∧ r ≠ t ∧
      ∀ w, EqualFeet P w ↔ SharedEven c e r w ∧ SharedEven c e t w := by
  obtain ⟨i,l,n,f⟩ := split_band j b
  let ref := fun i => spell (Joint.sec (probeAt i))
  have get (i : Fin 4) : project k (home (ref i)) = probeAt i := by
    rw [show ref i = spell (Joint.sec (probeAt i)) from rfl,reach,section_law.2.1]
  have test (u : Fin 4) (w : Path) : SharedEven c e (ref u) w ↔ Graph u (home w) := by
    rw [common_test q (show parity (ref u) = false from even_sec _),get,probe_graph]
  refine ⟨ref i,ref l,even_sec _,even_sec _,?_,fun w => ?_⟩
  · intro e
    have y := get i
    rw [e,get] at y
    exact n ((by decide : ∀ i l, probeAt l = probeAt i → i = l) _ _ y)
  · rw [together,h,f,test,test]

def twistInput (j : Key) (b : Bool) (x : E) : E :=
  let rows : List (List E) :=
    [[0,1,2,3,5,6,7,4],[0,3,2,1,7,6,5,4],
     [0,5,2,7,4,3,6,1],[0,5,2,7,6,1,4,3],
     [0,4,2,6,3,5,1,7],[0,4,2,6,1,7,3,5]]
  (rows[2*j.val+b.toNat]!)[x.val]!

theorem skew (j : Key) (b : Bool) :
    Iso true (twistInput j b) ∧
    (∀ x, Two.vis (twistInput j b x) = Two.s (Context.visible (mark j)) (Two.vis x)) ∧
    ∀ k g, project k g = twistInput j b (project (!k) g) ↔ band j b g := by
  revert j b; unfold Iso band; decide +kernel

theorem native_exchange (k : Bool) (g : G) :
    project k (TwistStudy.U g) = twistInput 0 true (project (!k) g) := by
  revert k g; decide +kernel

theorem gate_band (h : Band P 0 true) (k : Bool) (w : Path) :
    EqualFeet P w ↔ project k (home w) = project k (TwistStudy.U (home w)) := by
  rw [native_exchange,(skew _ _).2.2,together,h]

theorem no_single (reg : m.Regular) (J : Join m x A P c e) (q : Quotients c e k)
    (p : FaithfulPoint m x P) (h : Band P j b) : ¬Certificate P k := by
  intro n
  obtain ⟨i,l,d,u,v⟩ := run_two (run_of_sound J reg q p n)
  exact d (((band_axis h i).mp u).trans ((band_axis h l).mp v).symm)

#print axioms split_band
#print axioms distinct_probes
#print axioms two_references
#print axioms skew
#print axioms native_exchange
#print axioms gate_band
#print axioms no_single
end TwistStudy.Memory.React.Formation.Handoff.Meridian
