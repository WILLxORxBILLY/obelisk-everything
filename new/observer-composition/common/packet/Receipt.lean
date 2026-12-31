import Std

set_option autoImplicit false
namespace Packet
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000

abbrev Input := BitVec 6
abbrev Tag := BitVec 4
abbrev Pay := BitVec 5

def pair (x y : Tag) : Bool :=
  (x[0] && y[1]) ^^ (x[1] && y[0]) ^^ (x[2] && y[3]) ^^ (x[3] && y[2])
def tag (x : Input) : Tag :=
  BitVec.ofBool (x[4] ^^ x[5]) ++ BitVec.ofBool x[3] ++
    BitVec.ofBool x[2] ++ BitVec.ofBool (x[0] ^^ x[1])
def S (v : Tag) : Tag :=
  BitVec.ofBool (v[0] ^^ v[1] ^^ v[3]) ++ BitVec.ofBool (v[1] ^^ v[3]) ++
    BitVec.ofBool (v[0] ^^ v[2] ^^ v[3]) ++ BitVec.ofBool v[3]
def back (v : Tag) : Tag :=
  BitVec.ofBool v[0] ++ BitVec.ofBool (v[1] ^^ v[0] ^^ v[3] ^^ v[2]) ++
    BitVec.ofBool (v[2] ^^ v[0]) ++ BitVec.ofBool (v[3] ^^ v[2])
theorem preserve : ∀ x y : Tag, pair (S x) (S y) = pair x y := by decide
theorem undo : ∀ x : Tag, back (S x) = x := by decide

def recover (v : Tag) (one forty : Bool) : Input :=
  let h := forty ^^ v[2]
  BitVec.ofBool h ++ BitVec.ofBool (v[3] ^^ h) ++ BitVec.ofBool v[2] ++
    BitVec.ofBool v[1] ++ BitVec.ofBool (one ^^ v[0]) ++ BitVec.ofBool one
def gated (x : Input) := x[3] ^^ x[5]
theorem clean : ∀ x : Input, recover (tag x) x[0] (gated x) = x := by decide
theorem crossing : ∀ x : Input,
    ((tag x)[0] ^^ (tag x)[3]) = (x[0] ^^ x[1] ^^ x[4] ^^ x[5]) := by decide
theorem allLost : ∀ x : Input, tag x = 0 ↔ x = 0 ∨ x = 3 ∨ x = 48 ∨ x = 51 := by decide
theorem lostCollision : tag 1 = tag 2 ∧ tag 1 ≠ 0 ∧ (1 : Input) ≠ 2 := by decide

def pad (h : Bool) : Tag := if h then 15 else 0
def hold (x : Input) : Pay :=
  (S (tag x) ^^^ pad x[0]) ++ BitVec.ofBool (gated x)
def decode (u : Pay) (h : Bool) :=
  recover (back ((u.extractLsb' 1 4) ^^^ pad h)) h u[0]

theorem pass : ∀ x : Input, decode (hold x) x[0] = x := by decide
theorem refused : ∀ (x : Input) (j : Fin 4),
    (S (tag x))[j.val] = true → decode (hold x) (!(hold x)[j.val+1]) = x := by decide

-- Any four nonzero two-bit endpoint signatures have two equal words.
def repeats (a b c d : BitVec 2) : Bool :=
  a == b || a == c || a == d || b == c || b == d || c == d
theorem four : ∀ a b c d : BitVec 2, a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 →
    repeats a b c d = true := by decide

#print axioms preserve
#print axioms undo
#print axioms clean
#print axioms crossing
#print axioms allLost
#print axioms lostCollision
#print axioms pass
#print axioms refused
#print axioms four
end Packet
