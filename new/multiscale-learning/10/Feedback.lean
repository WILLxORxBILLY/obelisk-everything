import Std
namespace Feedback
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

-- All actors here are original ports, including live controls restored to p0 or p1.
def rows : List Nat := [22,41,73,134,97,146,148,104]
def bit (x : Bool) : Nat := if x then 1 else 0
def act (i v : Nat) :=
  let m := v &&& rows[i]!
  if m.testBit 0 ^^ m.testBit 1 ^^ m.testBit 2 ^^ m.testBit 3 ^^
     m.testBit 4 ^^ m.testBit 5 ^^ m.testBit 6 ^^ m.testBit 7
  then v ^^^ (1 <<< i) else v

def run (w : List Nat) (x y z : Bool) (v : Nat) : Nat :=
  w.foldl (fun a k => act (match k with | 8 => bit x | 9 => bit y | 10 => bit z | j => j) a) v
def letters := [1,2,10,17,63]
def swap (q : Bool) (i : Fin 5) :=
  if q then [2,1,10,17,63][i.val]! else letters[i.val]!
def single := [0,2,5,8,1,5,8,2,0]
def double := [0,2,8,1,5,9,5,8,5,1,9,2,0]
theorem notWord (i : Fin 5) :
    run [0,1,0] false false false letters[i.val]! = swap true i := by decide +revert
theorem oneControl (x : Bool) (i : Fin 5) :
    run single x false false letters[i.val]! = swap x i := by decide +revert
theorem twoControls (x y : Bool) (i : Fin 5) :
    run double x y false letters[i.val]! = swap (x && y) i := by decide +revert

def longWord : List Nat := [0,2,5,8,1,5,8,2,0,3,0,2,9,1,5,10,5,9,5,1,10,2,0,3,4,0,2,9,1,5,10,5,9,5,1,10,2,0,4,0,2,8,5,1,8,5,2,0,4,0,2,10,1,5,9,5,10,5,1,9,2,0,4,3,0,2,10,1,5,9,5,10,5,1,9,2,0,3]
theorem threeControls (x y z : Bool) (i : Fin 5) :
    run longWord x y z letters[i.val]! =
      (if x && y && z then [2,1,17,10,63] else letters)[i.val]! := by decide +revert

def num (a b c d : Bool) : Nat := bit a + 2*bit b + 4*bit c + 8*bit d
theorem lap (a b c d : Bool) :
    num (!a) (b ^^ a) (c ^^ (a && b)) (d ^^ (a && b && c)) =
    (num a b c d + 1) % 16 := by decide +revert

theorem wheels (i j : Fin 4) :
    (i.val + 1)%4 + 4*((j.val + (if i.val=3 then 1 else 0))%4)
     = (i.val + 4*j.val + 1)%16 := by decide +revert

theorem afterTurns (n k x : Nat) (h : 0 < n) (a : x < n) :
    (x + k) % n = x ↔ k % n = 0 := by
  rw [Nat.add_mod, Nat.mod_eq_of_lt a]
  have b := Nat.mod_lt k h
  by_cases g : x + k % n < n
  · rw [Nat.mod_eq_of_lt g]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : n ≤ x+k%n), Nat.mod_eq_of_lt (by omega)]
    omega

def tour (b : Bool) (word : List Bool) : Bool := word.foldl (fun p q => p ^^ q) b
theorem twice (b : Bool) (l : List Bool) : tour (tour b l) l = b := by
  have commute : ∀ (u v : Bool) (t : List Bool), tour (u ^^ v) t = (u ^^ tour v t) := by
    intro u v t
    induction t generalizing v with
    | nil => rfl
    | cons c t ih =>
      change tour ((u ^^ v) ^^ c) t = (u ^^ tour (v ^^ c) t)
      rw [show ((u ^^ v) ^^ c) = (u ^^ (v ^^ c)) by cases u <;> cases v <;> cases c <;> rfl, ih]
  have aux (u : Bool) : tour u l = (u ^^ tour false l) := by
    simpa using commute u false l
  rw [aux (tour b l),aux b]
  cases b <;> cases tour false l <;> rfl

#print axioms notWord
#print axioms oneControl
#print axioms twoControls
#print axioms threeControls
#print axioms lap
#print axioms wheels
#print axioms afterTurns
#print axioms twice
end Feedback

namespace Triangle
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
-- Coefficients in the formal initial basis. Gram edges 01 and 12.
abbrev G := Nat × Nat × Nat
def t (a b : Nat) :=
  if ((a.testBit 0 ^^ a.testBit 2) && b.testBit 1) ^^
     ((b.testBit 0 ^^ b.testBit 2) && a.testBit 1) then a ^^^ b else b
def rotor (g : G) : G := (t g.1 g.2.1, g.2.2, g.1)
def fly (g : G) : G := rotor (rotor (rotor g))
def states : List G := [(1,2,4),(6,3,7),(2,3,4),(6,1,4),
 (6,7,3),(4,1,2),(7,1,3),(4,6,3),(4,2,1),(3,6,7),(2,6,1),(3,4,1),
 (3,7,6),(1,4,2),(7,4,6),(1,3,6)]
theorem different : states.Nodup := by decide
theorem port (i : Fin 16) : rotor states[i.val]! = states[(i.val+11)%16]! := by decide +revert
theorem advance (i : Fin 16) : fly states[i.val]! = states[(i.val+1)%16]! := by decide +revert
def ask (m v : Nat) :=
  let x := m &&& v
  x.testBit 0 ^^ x.testBit 1 ^^ x.testBit 2
def windows (n m : Nat) :=
  (List.range 16).map fun j => (List.range n).map fun k => ask m (states[(j+k)%16]!).1
theorem six : (windows 6 1).Nodup := by decide
theorem five : ¬ (windows 5 1).Nodup := by decide
#print axioms different
#print axioms port
#print axioms advance
#print axioms six
#print axioms five
end Triangle
