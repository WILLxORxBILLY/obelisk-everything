import Endpoint
import Inevitable

/-!
A single record at the two depths of the locked sample. The existing
Boolean extension predicate is verified again here by replacing the
triangle gadget with actual endpoint records, one per graph edge.
The palette triangle is normalized using its free color symmetry.
-/
set_option autoImplicit false
namespace OneSite
open Obelisk Endpoint Inevitable

abbrev P := Rat × Rat
def a : Rat := 1/2
def b : Rat := 3/4
def seed : P := (a,b)
def inside : P := (b,a)
def atPt (p : P) := ofPair p.1 p.2 ()
def position (i : C) : P := if i = 0 then seed else if i = 1 then (a,a) else (b,b)
def edge (i j : C) : Prop := ∃ t, fits () a b (position i) (position j) t

theorem samples :
    atPt seed = sampleCell ∧ atPt inside = sampleInteriorPt ∧
    swap sampleCell = sampleInteriorPt ∧ IsCell sampleCell ∧
    InStrictInterior sampleInteriorPt ∧ ¬ IsCell sampleInteriorPt ∧
    TwoSetpointAdmissible sampleInteriorPt := by
  simp only [IsCell,IsExteriorSite,TwoSetpointAdmissible,InCone,InStrictInterior]
  decide +kernel

theorem site_ok : ∀ i : C, ok () (position i) := by
  simp only [ok,isCell_ofPair_iff]
  decide +kernel

theorem missing (t : P) : record a b seed seed t ↔ t = inside := by
  have ne : a ≠ b := by decide +kernel
  rw [margins]
  rcases t with ⟨x,y⟩
  simp [once,seed,inside,ne,Ne.symm ne]

private theorem triangle_support (p q r : P) (h : fits () a b p q r) :
    ∃ i, p = position i := by
  rcases support () (show a < b by decide +kernel) _ _ _ h with e | e | e
  · exact ⟨1,e⟩
  · exact ⟨0,e⟩
  · exact ⟨2,e⟩

private theorem finite_test : ∀ i j k : C,
    record a b (position i) (position j) (position k) ↔ i ≠ j ∧ j ≠ k ∧ k ≠ i := by
  simp only [margins]
  unfold once
  decide +kernel

theorem edge_iff (i j : C) : edge i j ↔ i ≠ j := by
  constructor
  · rintro ⟨t,h⟩
    obtain ⟨k,rfl⟩ := triangle_support _ _ _ (rotate () _ _ _ (rotate () _ _ _ h))
    exact ((finite_test i j k).mp h.1).1
  · intro h
    have third : ∀ x y : C, x ≠ y → ∃ z : C, y ≠ z ∧ z ≠ x := by decide
    obtain ⟨k,h1,h2⟩ := third i j h
    exact ⟨position k, (finite_test i j k).mpr ⟨h,h1,h2⟩,site_ok i,site_ok j,site_ok k⟩

def cornerAt (x y z : Bool) : Prop :=
  ∃ i j k : C, edge i j ∧ edge j k ∧ edge k i ∧
    edge i (bit x) ∧ edge j (bit y) ∧ edge k (bit z)

def clauseAt (s x y z : Bool) : Prop :=
  ∃ u v : Bool, cornerAt (!s) x u ∧ cornerAt (!u) y v ∧ cornerAt (!v) z false

def base (F : List Clause) (s : Bool) : Prop :=
  ∃ x, ∀ t ∈ F, clauseAt s (readLit x t.1) (readLit x t.2.1) (readLit x t.2.2)

theorem base_iff (F : List Clause) (s : Bool) :
    base F s ↔ s = false ∨ Sat F := by
  rw [← contract]
  simp only [base,clauseAt,cornerAt,edge_iff,Extend,clauseGraph,corner]

/-- Only the last private entry is allowed to be in the other field. -/
def finalRecord (F : List Clause) (s : Bool) (t : P) : Prop :=
  base F s ∧ record a b seed (position (bit s)) t

theorem supplied_with_interior (F : List Clause) : finalRecord F false inside :=
  ⟨(base_iff F false).mpr (Or.inl rfl), (missing inside).mpr rfl⟩

theorem eliminate (F : List Clause) :
    (∃ s t, finalRecord F s t ∧ IsCell (atPt t)) ↔ Sat F := by
  constructor
  · rintro ⟨s,t,⟨h,r⟩,hc⟩
    rcases (base_iff F s).mp h with hs | sat
    · subst s
      have e : t = inside := (missing _).mp r
      rw [e,samples.2.1] at hc
      exact False.elim (samples.2.2.2.2.2.1 hc)
    · exact sat
  · intro sat
    obtain ⟨t,h⟩ := (edge_iff (bit false) (bit true)).mpr (by decide)
    exact ⟨true,t,⟨(base_iff F true).mpr (Or.inr sat),h.1⟩,h.2.2.2⟩

theorem unavoidable (F : List Clause) :
    (∀ s t, finalRecord F s t → atPt t = sampleInteriorPt) ↔ ¬Sat F := by
  constructor
  · intro all sat
    obtain ⟨s,t,h,hc⟩ := (eliminate F).mpr sat
    rw [all s t h] at hc
    exact samples.2.2.2.2.2.1 hc
  · intro no s t h
    have e := ((base_iff F s).mp h.1).resolve_right no
    subst s
    rw [(missing _).mp h.2,samples.2.1]

theorem possible_points (F : List Clause) (t : P) :
    (∃ s, finalRecord F s t) ↔ t = inside ∨ (Sat F ∧ t = (b,b)) := by
  have hn : a ≠ b := by decide +kernel
  have other : record a b seed (position (bit true)) t ↔ t = (b,b) := by
    rcases t with ⟨x,y⟩
    rw [margins]
    simp [once,position,bit,seed,hn,Ne.symm hn]
  constructor
  · rintro ⟨s,h,r⟩
    cases s
    · exact Or.inl ((missing t).mp r)
    · exact Or.inr ⟨((base_iff F true).mp h).resolve_left (by decide),other.mp r⟩
  · rintro (rfl | ⟨sat,e⟩)
    · exact ⟨false,supplied_with_interior F⟩
    · exact ⟨true,(base_iff F true).mpr (Or.inr sat),other.mpr e⟩

theorem same_admissibility (F : List Clause) (s : Bool) (t : P)
    (h : finalRecord F s t) : TwoSetpointAdmissible (atPt t) := by
  rcases (possible_points F t).mp ⟨s,h⟩ with e | ⟨_,e⟩
  · rw [e, samples.2.1]
    exact samples.2.2.2.2.2.2
  · rw [e]
    exact (site_ok 2).2

#print axioms possible_points
#print axioms same_admissibility
#print axioms samples
#print axioms edge_iff
#print axioms supplied_with_interior
#print axioms eliminate
#print axioms unavoidable
end OneSite
