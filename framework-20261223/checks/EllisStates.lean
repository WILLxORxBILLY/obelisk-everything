/-! # The 32 places of `ELLIS-route.md` are states of the four places. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Asked for by the framework session. A route by edge turns from the place 0 = where it ends, and the set n of edges it used an odd number of times (6 bits: 01 02 03 12 23 31). -/
namespace States
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def place (v : Nat) : Nat := [7, 41, 26, 52].getD v 0
def edge (e : Nat) : Nat := 2 ^ (6 + e)
def par6 (t : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (t.testBit i)) false
def B (u v : Nat) : Bool := par6 (Nat.xor (Nat.land (u % 64) (v / 64)) (Nat.land (u / 64) (v % 64)))
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
/-- the four places after the turns by the edges in n; the same as `Four.netOf` -/
def netOf (n : Nat) : List Nat := [0,1,2,3].map fun v => place v + 64 * Nat.land n (place v)
/-- **1. A route takes the four places to netOf n.** -/
theorem route_is_net : ((List.range 64).all fun n => ([0,1,2,3].map fun v => (List.range 6).foldl (fun x e => if n.testBit e then turn (edge e) x else x) (place v)) == netOf n) = true := by decide +kernel
/-- the places that n touches an odd number of times, as 4 bits -/
def boundary (n : Nat) : Nat := (List.range 6).foldl (fun s e => if n.testBit e then Nat.xor s (2 ^ (ends.getD e (9,9)).1 + 2 ^ (ends.getD e (9,9)).2) else s) 0
/-- the end w and the set n that fit together: n touches just 0 and w, or nothing if w = 0 -/
def states : List (Nat × Nat) := [0,1,2,3].flatMap fun w => ((List.range 64).filter fun n => boundary n == (if w == 0 then 0 else 1 + 2 ^ w)).map fun n => (w, n)
def next (s : Nat × Nat) : List (Nat × Nat) := (List.range 6).filterMap fun e => let p := ends.getD e (9,9); let n := Nat.xor s.2 (2 ^ e); if p.1 == s.1 then some (p.2, n) else if p.2 == s.1 then some (p.1, n) else none
def grow (l : List (Nat × Nat)) : List (Nat × Nat) := (l ++ l.flatMap next).eraseDups
/-- **2. The routes from the place 0 end in exactly these 32 states,** eight for each end -/
theorem thirty_two : states.length = 32 ∧ ([0,1,2,3].all fun w => (states.filter fun s => s.1 == w).length == 8) = true ∧ (states.all fun s => (next s).all states.contains) = true ∧
    (states.all (grow (grow (grow (grow (grow [(0,0)]))))).contains) = true := by decide +kernel
/-- **3. They are 32 different nets of the 64** -/
theorem all_different : (states.map fun s => netOf s.2).eraseDups.length = 32 ∧ (states.map (·.2)).eraseDups.length = 32 := by decide +kernel
end States
#print axioms States.route_is_net
#print axioms States.thirty_two
#print axioms States.all_different
