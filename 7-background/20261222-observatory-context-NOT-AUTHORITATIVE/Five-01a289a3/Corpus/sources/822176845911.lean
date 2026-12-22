import RegisterLimit
import ReferenceCost

/-! A closed line on each end, with opposite orientation. Use the
same cell equations as Cross.Same with the central action on both
coordinates. The tensor comparison is available even if a single
line has no equivariant trivialization. -/
namespace Halfway
open Junction Cross
def balanced (p u : Arrow) :=
  Stable u ∧ ∀ x y z w, (u z w - u x y + p x z - p y w) % 16 = 0
def based (u : Arrow) := u 0 0 % 16 = 0

variable {F : Obj} {p u : Arrow}

theorem canonical (e : Hom F F p) : balanced p p ∧ based p := by
  refine ⟨⟨e.2,?_⟩,?_⟩
  · intro x y z w
    have a := e.1 x y w
    have b := e.1 x z w
    omega
  · have a := e.1 0 0 0
    unfold based
    omega

theorem determined (e : Hom F F p) (q : balanced p u) (x y : I) :
    (u x y - u 0 0 - p x y) % 16 = 0 := by
  have a := q.2 0 0 x y
  have b := e.1 0 x y
  omega

theorem relativeLaw (e : Hom F F p) (q : balanced p u) (x : I) :
    (u x (halfTurn x) - u x x) % 16 = Cross.measure p := by
  have a := determined e q x (halfTurn x)
  have b := determined e q x x
  have c := central e x
  have d := e.1 x x x
  unfold Cross.Zero at c
  unfold Cross.measure
  omega

def normalize (u : Arrow) : Arrow := fun x y => u x y - u 0 0

theorem sameResponse (e : Hom F F p) (q : balanced p u) :
    fringe (normalize u) = fringe p := by
  funext v x y
  have a := determined e q x y
  have b : normalize u x y % 16 = p x y % 16 := by unfold normalize; omega
  simp only [fringe,b]

theorem parityResponse (e : Hom F F p) (q : balanced p u) :
    (∀ x y, (u x (halfTurn y) - u x y) % 16 = Cross.measure p) ∧
    (∀ x y, (u (halfTurn x) y - u x y) % 16 = Cross.measure p) := by
  have h := binary e
  constructor
  · intro x y
    have a := q.2 x y x (halfTurn y)
    have b := e.1 x x x
    have c := central e y
    unfold Cross.Zero at c
    unfold Cross.measure
    omega
  · intro x y
    have a := q.2 x y (halfTurn x) y
    have b := e.1 y y y
    have c := central e x
    unfold Cross.Zero at c
    unfold Cross.measure at h ⊢
    omega

def descends (u : Arrow) := ∀ x y,
    (u (halfTurn x) y - u x y) % 16 = 0 ∧ (u x (halfTurn y) - u x y) % 16 = 0

theorem descent (e : Hom F F p) (q : balanced p u) :
    descends u ↔ Same p nil := by
  rw [erase e]
  obtain ⟨a,b⟩ := parityResponse e q
  exact ⟨fun h => (a 0 0).symm.trans (h 0 0).2,
    fun z x y => ⟨(b x y).trans z,(a x y).trans z⟩⟩

theorem obstruction (e : Hom F F p) (q : balanced p u) :
    allRelative p ↔ ¬ descends u := by
  rw [descent e q,erase e,criterion e]
  have h := binary e
  unfold odd
  omega

theorem trueClass (e : Hom F F p) :
    (∃ c, balanced p c ∧ based c) ∧
    (∀ c, balanced p c → fringe (normalize c) = fringe p) ∧
    (Same p nil ↔ ∃ c, balanced p c ∧ descends c) :=
  ⟨⟨p,canonical e⟩,fun _ => sameResponse e,
    ⟨fun h => ⟨p,(canonical e).1,(descent e (canonical e).1).mpr h⟩,
      fun ⟨_,q,h⟩ => (descent e q).mp h⟩⟩
end Halfway
#print axioms Halfway.canonical
#print axioms Halfway.determined
#print axioms Halfway.relativeLaw
#print axioms Halfway.sameResponse
#print axioms Halfway.parityResponse
#print axioms Halfway.descent
#print axioms Halfway.obstruction
#print axioms Halfway.trueClass
