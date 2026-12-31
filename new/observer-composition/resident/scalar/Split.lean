import Std

/- A local calculation for odd cuts. Bool xor is addition, and is multiplication.
   Let s,t be parities of x,y. Let a,b,c be parities on the selected side
   of x,y,xy. Let d be the unrestricted parity of xy. At a fixed coordinate
   i is side membership, u and v are the two input bits. -/
set_option autoImplicit false
namespace Split

def cell (s t a b c i u v : Bool) : Bool :=
  (u && v) ^^ (s && i && (v ^^ b)) ^^ (t && i && (u ^^ a)) ^^ c ^^ (a && b)

def repeatBit (s t a b c d i u v : Bool) : Bool :=
  let w := cell s t a b c i u v
  let postA := a && b
  let postAX := c ^^ ((s ^^ a) && (c ^^ (a && b)))
  cell s d a postA postAX i u w ^^ w

def defect (s t a b c d i u : Bool) : Bool :=
  ((c ^^ (a && b)) && !i && (u ^^ s ^^ a)) ^^
  ((d ^^ c ^^ ((s ^^ a) && (t ^^ b))) && i && (u ^^ a))

set_option maxRecDepth 5000
set_option maxHeartbeats 2000000
theorem projection : ∀ s t a b c d i u v : Bool,
    repeatBit s t a b c d i u v = defect s t a b c d i u := by decide

abbrev P := BitVec 6
def par (x : P) : Bool := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5]
def proj (a x : P) : P :=
  let w := x &&& a
  if par w then w ^^^ a else w
def K (a x y : P) : Bool := par (proj a x &&& y)
def reading (a x y z : P) : Bool :=
  (K a x y && K (~~~a) x z) ^^ (K (~~~a) x y && K a x z)
def triple (a : P) : Prop := a[0].toNat+a[1].toNat+a[2].toNat+a[3].toNat+a[4].toNat+a[5].toNat = 3

instance (a : P) : Decidable (triple a) := by unfold triple; infer_instance

theorem two : ∀ a, triple a →
    (reading a 3 4 8 ^^ reading a 21 3 12) = true := by decide

theorem symmetry (a x y z : P) : reading (~~~a) x y z = reading a x y z := by
  unfold reading
  simp [Bool.and_comm, Bool.xor_comm]

theorem one_escapes : ∀ x, ∃ a, triple a ∧ proj a x = 0 := by decide

theorem no_single (x y z : P) : ∃ a, triple a ∧ reading a x y z = false := by
  obtain ⟨a,ha,he⟩ := one_escapes x
  refine ⟨a,ha,?_⟩
  have q (w : P) : K a x w = false := by
    unfold K
    rw [he]
    have h0 : ∀ b : P, (0 : P) &&& b = (0 : P) := by decide
    rw [h0 w]
    rfl
  simp only [reading,q,Bool.false_and,Bool.and_false]
  rfl

#print axioms projection
#print axioms two
#print axioms symmetry
#print axioms no_single
end Split

namespace Joint
open Split
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000
def sRead (a x y z : P) : Bool :=
  (par x && K a y z) ^^ (par y && K a x z) ^^ (par z && K a x y)
def fRead (a x y z : P) : Bool :=
  let u := par (a &&& x)
  let v := par (a &&& y)
  let w := par (a &&& z)
  (u && par (a &&& y &&& z)) ^^ (v && par (a &&& x &&& z)) ^^
  (w && par (a &&& x &&& y)) ^^ (u && v && w)
def gate (f : P → P → P → Bool) :=
  let r := f 1 2 4
  let s := f 3 5 8
  let t := f 3 9 16
  (r == s) && (s == t)
def code (f : P → P → P → Bool) : Nat :=
  (f 1 2 4).toNat + 2 * (f 3 5 8).toNat + 4 * (f 3 9 16).toNat +
  8 * (f 5 9 17).toNat + 16 * (if gate f then f 21 3 12 else f 3 12 17).toNat
theorem reject : ∀ a, triple a →
    (if gate (sRead a) then reading a 21 3 12 else reading a 3 12 17) = true := by decide

theorem rejectFixed : ∀ a, triple a →
    (reading a 3 4 9 || reading a 5 3 16 || reading a 10 6 18) = true := by decide

def faces : List P := [0,15,23,27,29,30,39,43,45,46,51,53,54,57,58,60]
def switches : List (P → P → P → Bool) :=
  faces.flatMap fun a => [fRead a, fun x y z => fRead a x y z ^^ fRead 63 x y z]
def fixed (f : P → P → P → Bool) : Nat :=
  (f 3 4 9).toNat + 2 * (f 5 3 16).toNat + 4 * (f 10 6 18).toNat +
  8 * (f 1 2 8).toNat + 16 * (f 3 12 17).toNat
theorem labels : (switches.map code).Nodup := by decide
theorem labelsFixed : (switches.map fixed).Nodup := by decide
#print axioms reject
#print axioms rejectFixed
#print axioms labels
#print axioms labelsFixed
end Joint

namespace Joint
open Split
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000
def stable (f : P → P → P → Bool) : Nat :=
  (f 3 5 9).toNat + 2 * (f 3 5 17).toNat + 4 * (f 3 9 17).toNat +
  8 * (f 5 9 17).toNat + 16 * (f 1 2 4).toNat

theorem stableLabels : (switches.map stable).Nodup := by decide
theorem silentFour : ∀ a, triple a →
  (sRead a 3 5 9 || sRead a 3 5 17 || sRead a 3 9 17 || sRead a 5 9 17) = false := by decide
theorem finalOne : ∀ a, triple a →
  (sRead a 21 3 12 ^^ reading a 21 3 12) = true := by decide
theorem finalZero : switches.all (fun f =>
   (stable f % 16 != 0) || !(f 21 3 12)) = true := by decide
#print axioms stableLabels
#print axioms silentFour
#print axioms finalOne
#print axioms finalZero
end Joint
