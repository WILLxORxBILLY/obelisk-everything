import Std

/-!
  Two native obstruction certificates. Signs are arbitrary functions, one bit
  per (actor, input). No assumption on any product outside the charged bank.
  All concrete checks reduce in the kernel. See SIGNED-DESCENT.md.
-/
namespace SignedDescent

abbrev V := BitVec 8
abbrev Signs := V → V → Bool

def rows : List V := [22,41,73,134,97,146,148,104]

def parity (x : V) : Bool :=
  (List.range 8).foldl (fun z i => z ^^ x.getLsbD i) false

def eta (x y : V) : Bool :=
  (List.range 8).foldl (fun z i =>
    let m : V := 1 <<< i
    let lower := ((rows[i]?.getD 0) &&& (m - 1)) ||| m
    z ^^ (x.getLsbD i && parity (lower &&& y))) false

def B (x y : V) : Bool := eta x y ^^ eta y x
def charged (x : V) : Bool := eta x x
def turn (a x : V) : V := if B a x then x ^^^ a else x

-- Each check returns true precisely on a sign mismatch.
def product (f : Signs) (a b x : V) : Bool :=
  f a b ^^ f a x ^^ f a (b ^^^ x) ^^ (eta b x ^^ eta (turn a b) (turn a x))

def reorder (f : Signs) (a b x : V) : Bool :=
  f a x ^^ f b (turn a x) ^^ f b x ^^ f a (turn b x)

def square (f : Signs) (a x : V) : Bool := f a x ^^ f a (turn a x)

structure Fork where
  a : V
  b : V
  c : V
  d : V
  x : V
  r : V
  s : V
  t : V

def positive (u v : V) := charged u && charged v && B u v && charged (u ^^^ v)

def valid (w : Fork) : Bool :=
  let ⟨a,b,c,d,x,r,s,t⟩ := w
  positive a x && positive b x && positive c x && positive d x &&
  !(B a b || B a c || B a d || B b c || B b d || B c d) &&
  d == (a ^^^ b ^^^ c) &&
  turn x (turn c (turn b (turn a x))) == d &&
  positive c (b ^^^ x) && positive d (c ^^^ b ^^^ x) &&
  positive b r && positive c s && positive d t &&
  !(B a r || B a s || B a t)

def defects (f : Signs) (w : Fork) : Bool :=
  let ⟨a,b,c,d,x,r,s,t⟩ := w
  product f a b x ^^ product f a c (b ^^^ x) ^^ product f a d (c ^^^ b ^^^ x) ^^
  product f a b r ^^ product f a c s ^^ product f a d t ^^
  reorder f a b r ^^ reorder f a c s ^^ reorder f a d t ^^ square f a x

def original : Fork := ⟨1,8,32,41,2,19,7,7⟩
def acquisition : Fork := ⟨167,136,13,34,128,2,1,1⟩

set_option maxRecDepth 8192
set_option maxHeartbeats 2500000

theorem native_checks : valid original = true ∧ valid acquisition = true := by decide

private theorem parity_identity (B C D X Y Z W R R' S S' T T' U V L i j k : Bool)
    (odd : (i ^^ j ^^ k) = true) :
    ((B ^^ X ^^ Y ^^ i) ^^ (C ^^ Y ^^ Z ^^ j) ^^ (D ^^ Z ^^ W ^^ k) ^^
     (B ^^ R ^^ R' ^^ false) ^^ (C ^^ S ^^ S' ^^ false) ^^ (D ^^ T ^^ T' ^^ false) ^^
     (R ^^ U ^^ U ^^ R') ^^ (S ^^ V ^^ V ^^ S') ^^ (T ^^ L ^^ L ^^ T') ^^ (X ^^ W))
    = true := by
  rw [← odd]
  simp [Bool.xor_comm, Bool.xor_left_comm]

theorem original_obstruction (f : Signs) : defects f original = true := by
  exact parity_identity (f 1 8) (f 1 32) (f 1 41)
    (f 1 2) (f 1 10) (f 1 42) (f 1 3)
    (f 1 19) (f 1 27) (f 1 7) (f 1 39) (f 1 7) (f 1 46)
    (f 8 19) (f 32 7) (f 41 7) false false true rfl

theorem acquisition_obstruction (f : Signs) : defects f acquisition = true := by
  exact parity_identity (f 167 136) (f 167 13) (f 167 34)
    (f 167 128) (f 167 8) (f 167 5) (f 167 39)
    (f 167 2) (f 167 138) (f 167 1) (f 167 12) (f 167 1) (f 167 35)
    (f 136 2) (f 13 1) (f 34 1) false true false rfl

#print axioms native_checks
#print axioms original_obstruction
#print axioms acquisition_obstruction

end SignedDescent
