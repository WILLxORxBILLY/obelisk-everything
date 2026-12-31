import OnlyThoseTwo
/- A state stores two ordered inputs, their determined sum, and which
input is incident to the previous output. No list of payments is used. -/
namespace Panel
open OnlyThoseTwo
variable {A : Type}
structure Cell (A : Type) where
  x : A
  y : A
  z : A
  side : Bool

def prior (s : Cell A) := if s.side then s.x else s.y
def paid (s : Cell A) := (s.x,s.y)
def put (s : Cell A) (left : Bool) : Cell A :=
  if left then ⟨s.z,s.y,s.x,true⟩ else ⟨s.x,s.z,s.y,false⟩
def step (s : Cell A) := put s (!s.side)
def back (s : Cell A) := put s s.side
def valid (F : Frame A) (s : Cell A) :=
  F.B s.x s.y = true ∧ s.z = F.add s.x s.y

theorem positive (F : Frame A) (s : Cell A) (ok : valid F s) (l : Bool) :
    valid F (put s l) := by
  rcases s with ⟨x,y,z,b⟩
  change F.B x y = true ∧ z = F.add x y at ok
  rcases ok with ⟨h,rfl⟩
  cases l
  · change F.B x (F.add x y) = true ∧ y = F.add x (F.add x y)
    rw [F.B_add,F.self,h,F.comm x (F.add x y),F.comm x y,F.back]
    exact ⟨rfl,rfl⟩
  · change F.B (F.add x y) y = true ∧ x = F.add (F.add x y) y
    rw [F.symm,F.B_add,F.symm y x,F.self,h,F.back]
    exact ⟨rfl,rfl⟩

theorem distinct (F : Frame A) (s : Cell A) (ok : valid F s) :
    s.x ≠ s.y ∧ s.x ≠ s.z ∧ s.y ≠ s.z := by
  have n : ∀ x y, F.B x y = true → x ≠ y := by
    intro x y h e
    rw [e,F.self] at h
    contradiction
  exact ⟨n _ _ ok.1,n _ _ (positive F s ok false).1,
    Ne.symm (n _ _ (positive F s ok true).1)⟩

-- Successive output lines (p,z),(z,z') must both exist and compose.
def joins (s t : Cell A) := prior s ≠ s.z ∧ s.z ≠ t.z ∧ prior s ≠ t.z
theorem onlyChoice (F : Frame A) (s : Cell A) (ok : valid F s) (l : Bool) :
    joins s (put s l) ↔ l ≠ s.side := by
  obtain ⟨a,b,c⟩ := distinct F s ok
  rcases s with ⟨x,y,z,side⟩
  change x ≠ y at a
  change x ≠ z at b
  change y ≠ z at c
  cases side <;> cases l <;>
    simp [joins,prior,put,a,b,c,Ne.symm a,Ne.symm b,Ne.symm c]

theorem incidence (s : Cell A) (l : Bool) :
    prior (put s l) = s.z ∧ (put s l).side = l := by
  cases l <;> exact ⟨rfl,rfl⟩

theorem six (s : Cell A) : step (step (step (step (step (step s))))) = s := by
  rcases s with ⟨x,y,z,b⟩
  cases b <;> rfl

def prev (s : Cell A) : Cell A :=
  if s.side then ⟨s.z,s.y,s.x,false⟩ else ⟨s.x,s.z,s.y,true⟩
theorem inverse (s : Cell A) : prev (step s) = s ∧ step (prev s) = s := by
  rcases s with ⟨x,y,z,b⟩
  cases b <;> exact ⟨rfl,rfl⟩

def triangle (s : Cell A) :=
  [(s.x,s.y),(s.y,s.x),(s.x,s.z),(s.z,s.x),(s.y,s.z),(s.z,s.y)]
def tour (s : Cell A) :=
  [paid s,paid (step s),paid (step (step s)),paid (step (step (step s))),
   paid (step (step (step (step s)))),paid (step (step (step (step (step s)))))]
theorem covers (s : Cell A) (p : A × A) :
    p ∈ tour s ↔ p ∈ triangle s := by
  rcases s with ⟨x,y,z,b⟩
  cases b <;> simp [tour,paid,step,put,triangle,or_comm,or_left_comm,or_assoc]

-- A name-invariant stationary rule sees the old side and proposed side.
def Legal (R : Bool → Bool → Prop) (s t : Cell A) :=
  ∃ l, R s.side l ∧ put s l = t
def OpenRule (R : Bool → Bool → Prop) := ∀ b, ∃ l, R b l
def Returns (R : Bool → Bool → Prop) := ∃ b, R b b
theorem unique (R : Bool → Bool → Prop) (op : OpenRule R) (no : ¬ Returns R)
    (s t : Cell A) : Legal R s t ↔ step s = t := by
  constructor
  · rintro ⟨l,h,rfl⟩
    have d : l ≠ s.side := fun e => no ⟨_, e ▸ h⟩
    have k : l = !s.side := by cases hb : s.side <;> cases l <;> simp_all
    rw [k]; rfl
  · rintro rfl
    obtain ⟨l,h⟩ := op s.side
    have d : l ≠ s.side := fun e => no ⟨_, e ▸ h⟩
    have k : l = !s.side := by cases hb : s.side <;> cases l <;> simp_all
    exact ⟨l,h,by rw [k]; rfl⟩

-- Two legal steps close forever. Both miss the reversed initial order.
theorem evasion (F : Frame A) (R : Bool → Bool → Prop)
    (s : Cell A) (ok : valid F s) (h : R s.side s.side) :
    Legal R s (back s) ∧ Legal R (back s) s ∧
    paid s ≠ (s.y,s.x) ∧ paid (back s) ≠ (s.y,s.x) := by
  have b : (back s).side = s.side := (incidence s s.side).2
  have k : put (back s) s.side = s := by
    rcases s with ⟨x,y,z,c⟩
    cases c <;> rfl
  have d := (distinct F s ok).1
  refine ⟨⟨_,h,rfl⟩,⟨_,by rw [b]; exact h,k⟩,?_,?_⟩
  · exact fun e => d (congrArg Prod.fst e)
  · rcases s with ⟨x,y,z,c⟩
    cases c
    · exact fun e => d (congrArg Prod.fst e)
    · exact fun e => d (congrArg Prod.snd e).symm

#print axioms positive
#print axioms onlyChoice
#print axioms six
#print axioms inverse
#print axioms covers
#print axioms unique
#print axioms evasion
end Panel
