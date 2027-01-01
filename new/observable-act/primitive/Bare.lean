import Std
namespace Bare
-- No transition assumption is needed for the negative theorem.
-- If occurrence and nonoccurrence are both possible over one record, no decoder.
theorem stopped {S A : Type} (s : S) (a : A) (obs : S → List A → S)
    (same : obs s [] = obs s [a]) :
    ¬ ∃ d : S → Bool, ∀ h, d (obs s h) = !(List.isEmpty h) := by
  rintro ⟨d,h⟩
  have e := h []
  rw [same,h] at e
  contradiction

abbrev V := BitVec 4
def dot (x y : V) :=
  let t := x &&& y
  (t.getLsbD 0 ^^ t.getLsbD 1) ^^ (t.getLsbD 2 ^^ t.getLsbD 3)
def hot (a x : V) := dot (if dot a 15 then a ^^^ 15 else a) x
def turn (a x : V) := if hot a x then x ^^^ a else x
def q (x : V) :=
  let a := x.getLsbD 0
  let b := x.getLsbD 1
  let c := x.getLsbD 2
  let d := x.getLsbD 3
  (((a ^^ b) && (a ^^ c)) ^^ (d && (a ^^ b ^^ c))) ^^ (b ^^ c ^^ d)
def readOdd (x : V) : BitVec 5 :=
  BitVec.ofNat 5 (x ^^^ 5).toNat ^^^ (if q x then 0 else 31)
def hit (a x : V) : BitVec 5 :=
  if hot a x then (if a == 15 then 16 else BitVec.ofNat 5 a.toNat) else 0
set_option maxHeartbeats 8000000
theorem localStep (x a : V) (h : a ∈ ([1,2,4,8,15] : List V)) :
    readOdd (turn a x) = readOdd x ^^^ hit a x := by decide +revert
inductive Reached : V → BitVec 5 → Prop where
 | initial : Reached 5 0
 | more {x u a} : Reached x u → a ∈ ([1,2,4,8,15] : List V) →
     Reached (turn a x) (u ^^^ hit a x)
theorem everyLength {x u} (r : Reached x u) : readOdd x = u := by
  induction r with
  | initial => decide
  | more _ h ih => rw [localStep _ _ h, ih]
#print axioms stopped
#print axioms localStep
#print axioms everyLength
end Bare
