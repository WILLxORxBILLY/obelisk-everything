import Transvection

/- One retrospective question, with no pre-existing copy of its answer. -/
set_option autoImplicit false
noncomputable section
namespace Privilege
open Otherness.Return

def recover {S : Type} (C : S → Prop) (f : S → S) : Prop :=
  ∃ read : S → Prop, ∀ s, read (f s) ↔ C s

theorem retrospective {S : Type} {C : S → Prop} {f : S → S}
    (quiet : ∀ s, ¬ C s → f s = s) :
    recover C f ↔ ∀ s, C (f s) ↔ C s := by
  constructor
  · rintro ⟨read, spec⟩ s
    constructor
    · intro now
      by_contra h
      rw [quiet s h] at now
      exact h now
    · intro before
      by_contra h
      have eq := spec (f s)
      rw [quiet (f s) h] at eq
      exact h (eq.mp ((spec s).mpr before))
  · exact fun h => ⟨C, h⟩

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def live (B : LinearMap.BilinForm F V) (s : V × V) := B s.1 s.2 = 1

/-- All internally generated questions and test charges are binary combinations. -/
theorem internal (a : B.IsAlt) (x y : V) :
    live B (x,y) ↔ ∃ i j k l : F, B (i • x + j • y) (k • x + l • y) = 1 := by
  constructor
  · intro h
    exact ⟨1,0,0,1, by simpa only [one_smul,zero_smul,zero_add,add_zero] using
      (show B x y = 1 from h)⟩
  · rintro ⟨i,j,k,l,h⟩
    rcases binary (B x y) with u|u
    · have v := (Otherness.Return.symm a y x).trans u
      simp [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
        a.self_eq_zero,u,v] at h
    · exact u

def together (B : LinearMap.BilinForm F V) (s : V × V) :=
  (turn B s.2 s.1, turn B s.1 s.2)

def fresh (B : LinearMap.BilinForm F V) (s : V × V) :=
  let u := turn B s.2 s.1
  (u, turn B u s.2)

theorem merge (a : B.IsAlt) {x y : V} (h : B x y = 1) :
    together B (x,y) = (x+y,x+y) ∧ x+y ≠ 0 := by
  have k := (Otherness.Return.symm a y x).trans h
  refine ⟨?_, fun e => (edge_nonzero a h).2.2 (sum_zero.mp e)⟩
  change (turn B y x, turn B x y) = _
  rw [hit h,hit k,add_comm y x]

theorem freshStep (a : B.IsAlt) {x y : V} (h : B x y = 1) :
    fresh B (x,y) = (x+y,x) ∧ B (x+y) x = 1 := by
  have k := (Otherness.Return.symm a y x).trans h
  have e : B y (x+y) = 1 := by rw [map_add,k,a.self_eq_zero,add_zero]
  have u : y+(x+y) = x := by rw [add_comm x y,←add_assoc,double,zero_add]
  constructor
  · change (turn B y x,turn B (turn B y x) y) = _
    rw [hit h,hit e,u]
  · rw [map_add,LinearMap.add_apply,a.self_eq_zero,zero_add,k]

theorem cycle (a : B.IsAlt) {x y : V} (h : B x y = 1) :
    fresh B (fresh B (fresh B (x,y))) = (x,y) := by
  obtain ⟨e,j⟩ := freshStep a h
  obtain ⟨f,k⟩ := freshStep a j
  have u : x+y+x = y := by rw [add_comm x y,add_assoc,double,add_zero]
  rw [e,f,(freshStep a k).1,u,add_comm x y,←add_assoc,double,zero_add]

def evolve (B : LinearMap.BilinForm F V) (policy : V × V → Bool) (s : V × V) :=
  if policy s then fresh B s else together B s

theorem still (a : B.IsAlt) (policy : V × V → Bool) (s : V × V)
    (h : ¬ live B s) : evolve B policy s = s := by
  obtain ⟨x,y⟩ := s
  rcases binary (B x y) with u|u
  · have v := (Otherness.Return.symm a y x).trans u
    simp [evolve,fresh,together,miss u,miss v]
  · exact (h u).elim

theorem forecast (a : B.IsAlt) (policy : V × V → Bool) (s : V × V) :
    live B (evolve B policy s) ↔ live B s ∧ policy s = true := by
  by_cases h : live B s
  · obtain ⟨x,y⟩ := s
    have e : B x y = 1 := h
    cases p : policy (x,y)
    · unfold evolve
      rw [p,ite_eq_right (by decide : ¬ false = true),(merge a e).1]
      exact ⟨fun hl => (zero_ne_one ((a.self_eq_zero (x+y)).symm.trans hl)).elim,
        fun k => (Bool.false_ne_true k.2).elim⟩
    · unfold evolve
      rw [p,ite_eq_left rfl,(freshStep a e).1]
      exact ⟨fun _ => ⟨h,rfl⟩,fun _ => (freshStep a e).2⟩
  · rw [still a policy s h]
    simp [h]

theorem characterization (a : B.IsAlt) (policy : V × V → Bool) :
    recover (live B) (evolve B policy) ↔ ∀ s, live B s → policy s = true := by
  rw [retrospective (still a policy)]
  constructor
  · intro h s hs
    exact ((forecast a policy s).mp ((h s).mpr hs)).2
  · intro h s
    rw [forecast a policy s]
    exact ⟨And.left,fun hs => ⟨hs,h s hs⟩⟩

#print axioms retrospective
#print axioms internal
#print axioms merge
#print axioms cycle
#print axioms forecast
#print axioms characterization
end Privilege
