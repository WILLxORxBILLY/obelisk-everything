import Gate

namespace Gate.Sparse
open Axis
set_option maxHeartbeats 3500000
set_option maxRecDepth 5000

-- A is the low bit. A refused request leaves all fields fixed.
abbrev R := BitVec 5
def live (r : R) := (r != 0) && !(r[0] ^^ r[1] ^^ r[2] ^^ r[3] ^^ r[4])
def read (r : R) (i : Axis) := r.getLsbD (position i)
def one (i : Axis) : R := 1 <<< position i
def after (r : R) (i : Axis) := if read r i then (r ^^^ 31 ^^^ one i) else r
def tap (r : R) : Axis → Bool
  | a | b => false
  | c => r[0] ^^ r[3]
  | d => r[0] ^^ r[4]
  | e => r[0] ^^ r[2]

def lift (r : R) : R :=
  if r == 15 || r == 23 || r == 27 || r == 29 || r == 30 then r ^^^ 5 ^^^ 31 else r ^^^ 5
def F (r : R) := r == 20 || r == 30
def upper (p : R) : Axis → Bool
  | a => p[1] ^^ p[2] ^^ p[3] ^^ p[4]
  | b => p[2] ^^ p[3] ^^ p[4]
  | c => p[3] ^^ p[4]
  | d => p[4]
  | e => false

theorem edge (i : Axis) : ∀ r : R, live r → read r i →
    live (after r i) ∧ lift (after r i) = (lift r ^^^ one i) ∧
    tap r i = (upper (lift r) i ^^ F r ^^ F (after r i)) := by
  cases i <;> decide +kernel

theorem swap (i j : Axis) :
    upper (one i) j = decide (position j < position i) := by
  cases i <;> cases j <;> decide

theorem add (i : Axis) (p q : R) :
    upper (p ^^^ q) i = (upper p i ^^ upper q i) := by
  cases i <;> simp only [upper, BitVec.getElem_xor]
  all_goals
    have step (a b c d e : Bool) (h : a = (b ^^ c)) :
        (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
    repeat apply step
    rfl

-- XOR cost against a prefix parity mask held fixed on the entire suffix.
def fee (p : R) : List Axis → Bool
  | [] => false
  | i :: w => upper p i ^^ fee p w

theorem feeAdd (p q : R) (w : List Axis) :
    fee (p ^^^ q) w = (fee p w ^^ fee q w) := by
  induction w with
  | nil => rfl
  | cons i w ih => rw [fee, add, ih, shuffle, fee, fee]

theorem inversions (i : Axis) (w : List Axis) :
    fee (one i) w = odd (w.filter (fun j => position j < position i)).length := by
  induction w with
  | nil => rfl
  | cons j w ih =>
    rw [fee, swap, ih]
    by_cases h : position j < position i
    · simp [h,next]
    · simp [h]

def endRow (r : R) : List Axis → R
  | [] => r
  | i :: w => endRow (after r i) w

def successful (r : R) : List Axis → List Axis
  | [] => []
  | i :: w => if read r i then i :: successful (after r i) w else successful r w

def sparse (r : R) : List Axis → Bool
  | [] => false
  | i :: w => if read r i then tap r i ^^ sparse (after r i) w else sparse r w

theorem path (r : R) (w : List Axis) (ok : live r) :
    sparse r w = (phase (successful r w) ^^ fee (lift r) (successful r w) ^^ F r ^^ F (endRow r w)) := by
  induction w generalizing r with
  | nil => simp [sparse, successful, phase, fee, endRow]
  | cons i w ih =>
    cases h : read r i with
    | false => simp [sparse, successful, endRow, after, h, ih _ ok]
    | true =>
      obtain ⟨hs,hp,ht⟩ := edge i r ok h
      simp only [sparse, successful, h, ↓reduceIte, endRow, ih _ hs, ht, hp, feeAdd,
        phase, ← inversions, fee]
      generalize upper (lift r) i = x
      generalize F r = y
      generalize F (after r i) = z
      generalize phase (successful (after r i) w) = v
      generalize fee (lift r) (successful (after r i) w) = u
      generalize fee (one i) (successful (after r i) w) = t
      generalize F (endRow (after r i) w) = s
      revert x y z v u t s
      decide


def charge (p r : R) :=
  (r[0] && upper p a) ^^ (r[1] && upper p b) ^^ (r[2] && upper p c) ^^
  (r[3] && upper p d) ^^ (r[4] && upper p e)

theorem chargeAdd (p r s : R) :
    charge p (r ^^^ s) = (charge p r ^^ charge p s) := by
  simp only [charge, BitVec.getElem_xor, Bool.and_xor_distrib_right]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem chargeOne (i : Axis) : ∀ p, charge p (one i) = upper p i := by
  cases i <;> decide +kernel

theorem telescope (p r : R) (w : List Axis) (ok : live r) :
    fee p (successful r w) = (charge p (lift r) ^^ charge p (lift (endRow r w))) := by
  induction w generalizing r with
  | nil => simp [fee, successful, endRow]
  | cons i w ih =>
    cases h : read r i with
    | false => simp [successful, endRow, after, h, ih _ ok]
    | true =>
      obtain ⟨hs,hp,_⟩ := edge i r ok h
      simp only [successful, h, ↓reduceIte, endRow, fee, ih _ hs, hp, chargeAdd, chargeOne]
      generalize upper p i = x
      generalize charge p (lift r) = y
      generalize charge p (lift (endRow (after r i) w)) = z
      revert x y z
      decide

theorem loop (r : R) (w : List Axis) (ok : live r) (done : endRow r w = r) :
    sparse r w = phase (successful r w) := by
  rw [path r w ok, telescope _ r w ok, done]
  simp

theorem paired (n : Bool) : endRow 5 (ask n) = 5 ∧ successful 5 (ask n) = paid n ∧
    sparse 5 (ask n) = n := by cases n <;> decide

def triangle (i j k : Axis) := [j,i,k,j,i,k]
def vertex (i : Axis) : R := 31 ^^^ one i

theorem triangles (i j k : Axis) (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    endRow (vertex i) (triangle i j k) = vertex i ∧
    successful (vertex i) (triangle i j k) = triangle i j k ∧
    sparse (vertex i) (triangle i j k) = true := by
  cases i <;> cases j <;> cases k <;> first | contradiction | decide

end Gate.Sparse
#print axioms Gate.Sparse.edge
#print axioms Gate.Sparse.path
#print axioms Gate.Sparse.telescope
#print axioms Gate.Sparse.loop
#print axioms Gate.Sparse.paired
#print axioms Gate.Sparse.triangles
