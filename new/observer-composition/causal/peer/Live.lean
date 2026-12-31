import OnlyThoseTwo
namespace Live
open OnlyThoseTwo
-- On a positive plane write x,y,z for the three meanings, z=x+y.
-- Law on two directed contacts x -> y -> p. q is the actual output port.
variable {V : Type}
structure Port (V : Type) where
  x : V
  y : V
  p : V
  q : V
  deriving DecidableEq

def contact (F : Frame V) (s : Port V) : V × V :=
  if F.B s.x s.q then (s.y,s.p) else (s.x,s.y)
def next (F : Frame V) (s : Port V) : Port V :=
  if F.B s.x s.q then
    let r := turn F s.y s.p
    ⟨s.x,s.y,r,r⟩
  else
    let r := turn F s.x s.y
    ⟨s.x,r,s.p,r⟩
def prev (F : Frame V) (s : Port V) : Port V :=
  if F.B s.y s.q then
    let p := F.add s.q s.y
    ⟨s.x,s.y,p,if F.B s.x p then p else s.y⟩
  else ⟨s.x,F.add s.y s.x,s.p,s.x⟩

-- Three possible relative positions, each on both orientations.
def inside (x y : V) : Port V := ⟨x,y,x,x⟩
def cross (x y : V) : Port V := ⟨x,y,x,y⟩
def endAt (F : Frame V) (x y : V) : Port V := ⟨x,y,F.add x y,F.add x y⟩
def Valid (F : Frame V) (s : Port V) :=
  F.B s.x s.y = true ∧ (s = inside s.x s.y ∨ s = cross s.x s.y ∨ s = endAt F s.x s.y)

variable (F : Frame V) (x y : V) (h : F.B x y = true)
include h in
theorem hits : F.B x (F.add x y) = true ∧ F.B y (F.add x y) = true := by
  rw [F.B_add,F.B_add,F.self,F.self,F.symm y x,h]
  exact ⟨rfl,rfl⟩

include h in
theorem table :
    next F (inside x y) = cross x (F.add x y) ∧
    next F (cross x y) = endAt F x y ∧
    next F (endAt F x y) = inside x y := by
  have k := hits F x y h
  simp [next, inside, cross, endAt, turn, F.self, h, k.1,k.2,
    F.symm y x, F.comm y x, F.back]

include h in
theorem restore :
    prev F (cross x (F.add x y)) = inside x y ∧
    prev F (endAt F x y) = cross x y ∧
    prev F (inside x y) = endAt F x y := by
  have k := hits F x y h
  have d : F.add (F.add x y) x = y := by rw [F.comm x y,F.back]
  simp [prev,inside,cross,endAt,F.self,h,k.1,k.2,F.symm y x,d,F.back,F.comm y x]

theorem inverse {s : Port V} (ok : Valid F s) : prev F (next F s) = s := by
  obtain ⟨g,w⟩ := ok
  have t := table F s.x s.y g
  have r := restore F s.x s.y g
  rcases w with e|e|e
  · exact (congrArg (prev F) ((congrArg (next F) e).trans t.1)).trans (r.1.trans e.symm)
  · exact (congrArg (prev F) ((congrArg (next F) e).trans t.2.1)).trans (r.2.1.trans e.symm)
  · exact (congrArg (prev F) ((congrArg (next F) e).trans t.2.2)).trans (r.2.2.trans e.symm)

-- Six real ordered hits, using the upstream turn on each step.
def go (s : Port V) : Nat → Port V
  | 0 => s
  | n+1 => next F (go s n)
include h in
theorem orbit :
    let s := inside x y
    let z := F.add x y
    go F s 6 = s ∧
    [contact F (go F s 0),contact F (go F s 1),contact F (go F s 2),
     contact F (go F s 3),contact F (go F s 4),contact F (go F s 5)] =
    [(x,y),(z,x),(z,y),(x,z),(y,x),(y,z)] := by
  have k := (hits F x y h).1
  obtain ⟨a,b,c⟩ := table F x y h
  obtain ⟨u,v,w⟩ := table F x (F.add x y) k
  have d : F.add x (F.add x y) = y := by
    rw [F.comm x (F.add x y),F.comm x y,F.back]
  rw [d] at u
  simp only [go,a,v,w,u,b,c]
  simp [contact, inside, cross, endAt,F.self,h,k,d]

-- At the two interior orientations the same payload needs opposite
-- moves. The last result supplies exactly the needed distinction.
include h in
theorem collision : contact F (inside x y) ≠ contact F (cross x y) := by
  have ne : x ≠ y := by
    intro e
    rw [e,F.self] at h
    contradiction
  simp [contact,inside,cross,F.self,h,ne]

#print axioms hits
#print axioms table
#print axioms restore
#print axioms inverse
#print axioms orbit
#print axioms collision
end Live
