import Std
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

namespace Paired
variable {S R : Type}

-- The unchanged suffix takes the correct run back to its origin.
theorem single (s : S) (act post undoPost : S → S)
    (hinv : ∀ x, undoPost (post x) = x) :
    post s = post (act s) ↔ s = act s := by
  constructor
  · intro h
    simpa [hinv] using congrArg undoPost h
  · intro h
    exact congrArg post h

def issued (p unp : S → S) (save : S → R) (s : S) :=
  (unp (p s), save (p s))

-- Deleting an instruction in the work word and in its own rollback
-- gives another inverse pair. The rest of the tape is identical.
theorem paired_iff (s : S) (p unp q unq : S → S) (save : S → R)
    (hp : ∀ x, unp (p x) = x) (hq : ∀ x, unq (q x) = x) :
    issued p unp save s = issued q unq save s ↔ save (p s) = save (q s) := by
  simp [issued,hp,hq]

theorem same_later {A : Type} (s : S) (p unp q unq : S → S)
    (save : S → R) (suffix : S × R → A)
    (hp : ∀ x, unp (p x) = x) (hq : ∀ x, unq (q x) = x)
    (h : save (p s) = save (q s)) :
    suffix (issued p unp save s) = suffix (issued q unq save s) :=
  congrArg suffix ((paired_iff s p unp q unq save hp hq).2 h)

-- The rank-six B columns are 36,20,11,4,2,1.
abbrev V := BitVec 6
def beta (x y : V) : Bool :=
  (x[0] && (y[2] ^^ y[5])) ^^ (x[1] && (y[2] ^^ y[4])) ^^
  (x[2] && (y[0] ^^ y[1] ^^ y[3])) ^^ (x[3] && y[2]) ^^
  (x[4] && y[1]) ^^ (x[5] && y[0])
def flip (a x : V) : V := if beta a x then x ^^^ a else x
def project (a x : V) : V := (flip a x) ^^^ x ^^^ a
def panel (x : V) :=
  beta (project 1 x) (project 32 x) &&
  beta (project 2 x) (project 16 x) &&
  beta (project 4 x) (project 8 x)

def changeFrame (x : V) :=
  if x[0] ^^ x[1] ^^ x[2] ^^ x[3] then x ^^^ 15 else x

theorem project_formula (a x : V) :
    project a x = if beta a x then 0 else a := by
  unfold project flip
  split
  · rw [BitVec.xor_comm x a, BitVec.xor_assoc a x x]
    simp
  · simp

theorem exact : ∀ x, panel x = true ↔ x = 0 := by decide
theorem switched : ∀ x, changeFrame (changeFrame x) = x := by decide
theorem exactSwitched (x : V) : panel (changeFrame x) = true ↔ x = 0 := by
  rw [exact]
  constructor
  · intro h
    rw [← switched x,h]
    rfl
  · rintro rfl
    rfl

#print axioms single
#print axioms paired_iff
#print axioms same_later
#print axioms project_formula
#print axioms exact
#print axioms switched
#print axioms exactSwitched
end Paired
