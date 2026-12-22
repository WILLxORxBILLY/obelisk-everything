import AxisSharp

/-! A test entirely in the two kits. Append and prepend the same even reference. Ask for an even representative of both resulting readings. No identification of output names is required. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def SharedEven (c e : Kit) (r w : Path) :=
  ∃ v, parity v = false ∧ Equivalent c (w++r) v ∧ Equivalent e (r++w) v

def OneReference (P : Chart) (c e : Kit) :=
  ∃ r, parity r = false ∧ ∀ w, SharedEven c e r w → EqualFeet P w

theorem even_agree {v : Path} (d : parity v = false) (k : Bool) :
    project k (home v) = project (!k) (home v) := by
  rw [parity_home] at d
  exact (by decide : ∀ k g, decide (aa g = 1) = false →
    project k g = project (!k) g) _ _ d

theorem even_sec (x : E) : parity (spell (Joint.sec x)) = false := by
  rw [parity_home,reach]
  revert x; decide

theorem common_test (q : Quotients c e k) {r : Path} (h : parity r = false) (w : Path) :
    SharedEven c e r w ↔ signal k (slideE (project k (home r))) (home w) = 0 := by
  rw [slide_eq]
  have law := section_law.2.2.2.2.2
  have left (v : Path) := q.1 (w++r) v
  have right (v : Path) := q.2 (r++w) v
  simp only [(Joint.append true (wired false) _ _).1,law,← even_agree h k] at left right
  constructor
  · rintro ⟨v,d,f,g⟩
    exact ((left v).mp f).trans ((even_agree d k).trans ((right v).mp g).symm)
  · intro a
    let u := H (project k (home w)) (project k (home r))
    refine ⟨_,even_sec u,(left _).mpr ?_,(right _).mpr ?_⟩
    · rw [reach,section_law.2.1]
    · rw [reach,section_law.2.1,← a]

theorem shared_all (q : Quotients c e k) {r : Path} (h : parity r = false)
    (s : Label) (b : Bool) (j : Key) : ∃ n, n ≤ 5 ∧ SharedEven c e r (atStep s b n) ∧
      visibleAt (atStep s b n) = Context.visible (mark j) := by
  obtain ⟨n,l,y,v⟩ := raw_transport (project k (home r)) k s b j
  exact ⟨n,l,(common_test q h _).mpr ((slide_eq _ _ _).mpr y),v⟩

theorem reference_sound (q : Quotients c e k) (h : OneReference P c e) :
    Certificate P k := by
  obtain ⟨r,d,p⟩ := h
  obtain ⟨_,_,x,_⟩ := shared_all q d 0 false 0
  exact ⟨_,fun w y => p w ((common_test q d w).mpr y),_,(common_test q d _).mp x⟩

theorem shape_reference (q : Quotients c e k) (g : Shape P i) : OneReference P c e := by
  refine ⟨_,even_sec (probeAt i),fun w h => (detects_probe g k w).mpr ?_⟩
  have z := (common_test q (even_sec _) w).mp h
  rwa [reach,section_law.2.1] at z

#print axioms even_agree
#print axioms even_sec
#print axioms common_test
#print axioms shared_all
#print axioms reference_sound
#print axioms shape_reference
end TwistStudy.Memory.React.Formation.Handoff.Meridian
