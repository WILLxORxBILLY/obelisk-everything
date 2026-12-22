import Obelisk.Pairs
import Obelisk.Recovery

/-! Single meridian, rational depths. The three sites are an actual cell
and its feet. A local offer can be partial, multivalued and specific to
the chosen experiment. Compatibility of simultaneous offers is a separate
requirement. No topological object occurs here. -/
namespace Contact
open Obelisk

structure Window where
  a : Rat
  b : Rat
  pos : 0 < a
  gap : a < b
  last : b ≤ 1

def sample : Window := ⟨1/2, 3/4, by grind, by grind, by grind⟩

def fromCell (p : Pt Rat Unit) (h : IsCell p)
    (ne : radialSetpoint p ≠ verticalSetpoint p) : Window :=
  let m := (isCell_ofPair_iff (pairX p) (pairY p) p.θ).mp (by rwa [ofPair_pair])
  ⟨pairX p,pairY p,m.1,by have eq := setpoints_coincide_iff p; grind,m.2.2⟩

inductive Leg where | lower | upper | direct
  deriving DecidableEq, Repr
open Leg
abbrev Input := Rat × Rat
abbrev Offer := Input → Rat → Prop

variable (w : Window)

def cell := ofPair w.a w.b ()
def low := ofPair w.a w.a ()
def high := ofPair w.b w.b ()
def src : Leg → Pt Rat Unit
  | lower | direct => low w
  | upper => cell w
def dst : Leg → Pt Rat Unit
  | lower => cell w
  | upper | direct => high w

def X (e : Leg) : Input := (pairX (src w e),pairX (dst w e))
def Y (e : Leg) : Input := (pairY (src w e),pairY (dst w e))

theorem sites :
    IsCell (cell w) ∧ IsCell (low w) ∧ IsCell (high w) ∧
    radialSetpoint (cell w) = low w ∧ verticalSetpoint (cell w) = high w ∧
    InStrictInterior (ofPair w.b w.a ()) ∧ ¬ IsCell (ofPair w.b w.a ()) := by
  have := w.gap
  have := w.pos
  have := w.last
  refine ⟨?_,?_,?_,(setpoints_ofPair ..).1,(setpoints_ofPair ..).2,?_,?_⟩
  all_goals simp only [cell,low,high,isCell_ofPair_iff,InStrictInterior] <;> (try simp only [ofPair]) <;> grind

theorem read :
    X w lower = (w.a,w.a) ∧ Y w lower = (w.a,w.b) ∧
    X w upper = (w.a,w.b) ∧ Y w upper = (w.b,w.b) ∧
    X w direct = X w upper ∧ Y w direct = Y w lower := by
  simp only [X,Y,src,dst,low,high,cell, pairX,pairY,ofPair,Prod.mk.injEq]
  grind

/-- Even if the agents are allowed arbitrary output sets, having both
projection outcomes available separately suffices for the crossed offer. -/
def HasFeet (L R : Offer) :=
  (L (X w lower) w.a ∧ R (Y w lower) w.a) ∧
  (L (X w upper) w.b ∧ R (Y w upper) w.b)

def Safe (allowed : Leg → Prop) (L R : Offer) :=
  ∀ e, allowed e → ∀ u v, L (X w e) u → R (Y w e) v → IsCell (ofPair u v ())

theorem splice {L R : Offer} (f : HasFeet w L R) :
    L (X w direct) w.b ∧ R (Y w direct) w.a := by
  obtain ⟨_,_,_,_,x,y⟩ := read w
  rw [x,y]
  exact ⟨f.2.1,f.1.2⟩

def ends : Offer := fun d u => u = d.1 ∨ u = d.2

theorem available : HasFeet w ends ends := by
  obtain ⟨x,y,z,v,_⟩ := read w
  simp [HasFeet,x,y,z,v,ends]

theorem corners (e : Leg) (u v : Rat) (l : ends (X w e) u) (r : ends (Y w e) v) :
    IsCell (ofPair u v ()) ↔ ¬ (e = direct ∧ u = w.b ∧ v = w.a) := by
  obtain ⟨x,y,z,g,s,t⟩ := read w
  have h := w.gap
  have h' := w.pos
  have h'' := w.last
  rw [isCell_ofPair_iff]
  cases e <;> simp only [s,t,x,y,z,g,ends] at l r <;> grind

theorem criterion (allowed : Leg → Prop) :
    (∃ L R, HasFeet w L R ∧ Safe w allowed L R) ↔ ¬ allowed direct := by
  constructor
  · rintro ⟨L,R,f,h⟩ a
    have m := splice w f
    exact (sites w).2.2.2.2.2.2 (h direct a _ _ m.1 m.2)
  · exact fun h => ⟨ends,ends,available w,fun e _ u v l r =>
      (corners w e u v l r).mpr (by grind)⟩

/-- A joined observer can always check admissibility. These two filters
implement exactly that relation with a shared choice of rectangle. -/
def first (m : Bool) : Offer := fun d u => ends d u ∧ (m = true ∨ u = d.1)
def second (m : Bool) : Offer := fun d v => ends d v ∧ (m = false ∨ v = d.2)

theorem two (e : Leg) (u v : Rat) :
    (∃ m, first m (X w e) u ∧ second m (Y w e) v) ↔
    ends (X w e) u ∧ ends (Y w e) v ∧ IsCell (ofPair u v ()) := by
  obtain ⟨x,y,z,g,s,t⟩ := read w
  have h := w.gap
  have h' := w.pos
  have h'' := w.last
  cases e <;> simp only [s,t,x,y,z,g,first,second,ends,isCell_ofPair_iff,Bool.exists_bool] <;> grind

end Contact
#print axioms Contact.sites
#print axioms Contact.read
#print axioms Contact.splice
#print axioms Contact.available
#print axioms Contact.corners
#print axioms Contact.criterion
#print axioms Contact.two
