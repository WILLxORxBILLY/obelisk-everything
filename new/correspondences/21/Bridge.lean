import Std
namespace Bridge

-- One more site downstream of any strongly connected reposition.
inductive Local {X Y : Type} (f : X → Y → Y) (y : Y) : Y → Prop
  | init : Local f y y
  | fire {z} (x : X) : Local f y z → Local f y (f x z)

inductive Joint {X Y : Type} (f : X → Y → Y) (x : X) (y : Y) : X → Y → Prop
  | init : Joint f x y x y
  | reposition {u z} (v : X) : Joint f x y u z → Joint f x y v z
  | fire {u z} : Joint f x y u z → Joint f x y u (f u z)

theorem product {X Y : Type} (f : X → Y → Y) (x u : X) (y z : Y) :
    Joint f x y u z ↔ Local f y z := by
  constructor
  · intro h
    induction h with
    | init => exact .init
    | reposition _ _ ih => exact ih
    | fire _ ih => exact .fire _ ih
  · intro h
    induction h generalizing u with
    | init => exact .reposition u .init
    | fire v _ ih => exact .reposition u (.fire (ih v))

-- A reversible suffix cannot identify different earlier states.
theorem cancel {X A : Type} (f : X → A → X)
    (h : ∀ a x y, f x a = f y a → x = y) (w : List A) (x y : X)
    (e : w.foldl f x = w.foldl f y) : x = y := by
  induction w generalizing x y with
  | nil => exact e
  | cons a w ih => exact h a x y (ih _ _ e)

-- A coordinate of a reader has Boolean source and Boolean accumulated bit.
-- some b is a reader attempt with membership b. none is a source.
def action (s : Bool × Bool) : Option Bool → Bool × Bool
  | none => (!s.1,s.2)
  | some b => (s.1,s.2 ^^ (s.1 && b))
def count (p : Bool) : Option Bool → Bool
  | none => p
  | some b => p ^^ b
theorem derivative (w : List (Option Bool)) (a b c : Bool) :
    let t := w.foldl action (a,b)
    let u := w.foldl action (!a,c)
    u.1 = !t.1 ∧ (u.2 ^^ t.2) = w.foldl count (c ^^ b) := by
  induction w generalizing a b c with
  | nil => simp
  | cons h w ih =>
    cases h with
    | none => simpa [action,count] using ih (!a) b c
    | some x =>
      have eq : ((c ^^ (!a && x)) ^^ (b ^^ (a && x))) = ((c ^^ b) ^^ x) := by
        cases a <;> cases b <;> cases c <;> cases x <;> decide
      simpa [action,count,eq] using ih a (b ^^ (a && x)) (c ^^ (!a && x))

def E := [22,41,73,134,97,146,148,104]
def U := [230,217,185,118,110,157,155,103]
def lo := [0,1,4,0,32,2,0,32,4]
def hi := [4,64,0,4,1,0,64]
def parity (a : Nat) := ((a ^^^ (a >>> 1) ^^^ (a >>> 2) ^^^ (a >>> 3) ^^^
   (a >>> 4) ^^^ (a >>> 5) ^^^ (a >>> 6) ^^^ (a >>> 7)) &&& 1)
def mult (x : Nat) (r : List Nat) : Nat :=
  ((x%2)*r[0]!) ^^^ ((x/2%2)*r[1]!) ^^^ ((x/4%2)*r[2]!) ^^^ ((x/8%2)*r[3]!) ^^^
  ((x/16%2)*r[4]!) ^^^ ((x/32%2)*r[5]!) ^^^ ((x/64%2)*r[6]!) ^^^ ((x/128%2)*r[7]!)
def turn (g : List Nat) (x a : Nat) := x ^^^ (a * parity (mult a g &&& x))
def ok (g w : List Nat) :=
  [1,2].all fun c => [1,2].all fun y =>
    let f := fun x a => turn g x (if a == 0 then c else a)
    let out := w.foldl f y
    out == (if c == 1 then y else 3-y) && w.reverse.foldl f out == y && turn g y 3 == 3-y
set_option maxHeartbeats 2000000
def both := [4,16,32,16,0,4,1,0,16,32,16]
theorem actual : (ok E lo && ok U hi && ok E both && ok U both) = true := by decide +kernel

def masks (w : List Nat) := w.foldr (fun a z =>
  if a == 0 then (z.1,z.1 :: z.2) else (z.1 ^^^ a,z.2)) (0,([] : List Nat))
theorem twins : (masks [0,0,2,0,2,1]).2 = [1,1,3] ∧
    (masks [0,1,0,2,0,2]).2 = [1,0,2] := by decide +kernel

#print axioms product
#print axioms cancel
#print axioms derivative
#print axioms actual
#print axioms twins
end Bridge
