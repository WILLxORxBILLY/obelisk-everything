import Std
namespace Control
def arm (s t : Bool) := (s ^^ t) && t
theorem oriented (s t : Bool) : arm s t = (!s && t) := by
  cases s <;> cases t <;> decide
theorem crossChoice (bit : Bool) :
    ((bit == false) ^^ (bit == true)) = true := by cases bit <;> decide
theorem notBack (bit : Bool) : ((!bit) == bit) = false := by
  cases bit <;> decide
theorem phase (a b c : Bool) (h : a = b) (i : b ≠ c) :
    a ≠ !b ∧ (!b) = c := by
  cases a <;> cases b <;> cases c <;> simp_all
theorem toggle (x u v : Bool) :
    ((x ^^ (u && v)) ^^ (u && v)) = x := by
  cases x <;> cases u <;> cases v <;> decide

-- A hit of a fixed involution can be used again with no other change.
theorem retrace {α : Type} (T : α → α) (inv : ∀ z, T (T z) = z)
    (x : α) (h : T x ≠ x) : T (T x) ≠ T x := by
  rw [inv x]
  exact Ne.symm h

-- A clean extension cannot erase two inputs at a common environmental output.
theorem record {α β γ : Type} (f : α → β) (g : α → γ)
    (inj : Function.Injective (fun x => (f x,g x)))
    {x y : α} (h : x ≠ y) (e : f x = f y) : g x ≠ g y := by
  intro a
  exact h (inj (Prod.ext e a))

def gate : List Nat := [5,0,2,7,6,4,1,3]
def exec (x : Nat) (bits : List Bool) :=
  bits.foldl (fun y b => if b then gate[y]! else y ^^^ 1) x
def op (x : Nat) : Nat := if x % 4 == 3 then x ^^^ 4 else x
theorem five : ((List.range 8).all (fun i => exec i (List.replicate 5 true) == op i)) = true := by
  decide +kernel
def perm (x : Nat) (j : Nat) :=
  if (x.testBit 0) == (x.testBit j) then x else x ^^^ (1 + 2^j)
def check (s : String) (f : Nat → Nat) :=
  (List.range 8).all (fun i => exec i (s.toList.map (fun c => c == '1')) == f i)
theorem words : (check "011010111110101011" (fun i => perm i 1) &&
    check "101111111101" (fun i => perm i 2) &&
    check "010101011101111101110101" (fun i => if i%2 == 1 then i ^^^ 2 else i)) = true := by
  decide +kernel

def logic (k d q : Nat) : Nat × Nat :=
  let y := if q < 2 then (d+4*(q%2)) ^^^ 1 else gate[d+4*(q%2)]!
  match k with
  | 0 => (y%4, 2*(q/2)+y/4)
  | 1 => (2*(d/2)+q%2, d%2+2*(q/2))
  | 2 => (2*(d/2)+q/2, q%2+2*(d%2))
  | _ => (d,q ^^^ (2*(d%2)*(q%2)))
theorem uniqueOld : ((List.range 4).all (fun k =>
    let images := (List.range 16).map (fun i => logic k (i/4) (i%4))
    images.eraseDups.length == 16)) = true := by decide +kernel

#print axioms oriented
#print axioms crossChoice
#print axioms notBack
#print axioms phase
#print axioms toggle
#print axioms retrace
#print axioms record
#print axioms five
#print axioms words
#print axioms uniqueOld
end Control

namespace Link
-- Coordinates are sender, receiver, first acknowledgement, second acknowledgement.
-- + and - on an acknowledgement are represented by 1 and 3.
abbrev State := Bool × Nat × Nat × Nat
def init : State := (true, 0, 0, 0)
def next (s : State) : List State :=
  let (m,r,b,a) := s
  let offer (p : Bool) (x : State) : List State := if p then [x] else []
  offer (m && r == 0) (m,1,b,a) ++
  offer (r == 1) (m,2,b,a) ++
  offer (r == 2 && b == 0) (m,r,1,a) ++
  offer (b == 1) (m,r,2,a) ++
  offer (b == 2 && a == 0) (m,r,b,1) ++
  offer (a == 1) (m,r,b,2) ++
  offer (m && a == 2) (false,r,b,a) ++
  offer (r == 2 && !m) (m,3,b,a) ++
  offer (b == 2 && r == 3) (m,r,3,a) ++
  offer (b == 3) (m,r,0,a) ++
  offer (b == 0 && a == 2) (m,r,b,3) ++
  offer (a == 3) (m,r,b,0) ++
  offer (r == 3 && a == 0) (m,4,b,a) ++
  offer (r == 4) (m,5,b,a)
def uniqueRun : Nat → State → Bool
  | 0, s => s == (false,5,0,0) && (next s).isEmpty
  | t+1, s => match next s with
    | [z] => uniqueRun t z
    | _ => false
theorem completes : uniqueRun 14 init = true := by decide +kernel
#print axioms completes
end Link
