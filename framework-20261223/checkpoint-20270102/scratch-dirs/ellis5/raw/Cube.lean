/-! # One net, whole: the cube. Lean 4.15.0, core only. Agent-written, Dec 26, 2026.
8 places, 12 lines, three lines at each place. A word is 24 bits: the low 12 are readings (X), the high 12 are steps (J). -/
namespace Cube
/-- line k in direction d (0, 1, 2) joins the two corners that differ in bit d; lines are numbered 0 to 11 -/
def ends : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7), (0,2),(1,3),(4,6),(5,7), (0,4),(1,5),(2,6),(3,7)]
def place (v : Nat) : Nat := (List.range 12).foldl (fun s e =&gt; let p := ends.getD e (99,99); if p.1 = v ∨ p.2 = v then s + 2 ^ e else s) 0
/-- a face as a loop of four steps -/
def loop (l : List Nat) : Nat := l.foldl (fun s e =&gt; s + 2 ^ (12 + e)) 0
def faces : List Nat := [loop [0,1,4,5], loop [2,3,6,7], loop [0,2,8,9], loop [1,3,10,11], loop [4,6,8,10], loop [5,7,9,11]]
def bit (w i : Nat) : Bool := w.testBit i
def B (u v : Nat) : Bool := (List.range 12).foldl (fun s e =&gt; xor s (xor (bit u e &amp;&amp; bit v (12 + e)) (bit u (12 + e) &amp;&amp; bit v e))) false
def q (u : Nat) : Bool := (List.range 12).foldl (fun s e =&gt; xor s (bit u (12 + e) &amp;&amp; !bit u e)) false
def facts : List Nat := (List.range 7).map place ++ faces.take 5
theorem three_lines_each : (List.range 8).all fun v =&gt; (ends.filter fun p =&gt; p.1 = v ∨ p.2 = v).length = 3 := by decide
/-- twelve facts: seven places and five faces. All read, all silent to each other. -/
theorem twelve_together : facts.length = 12 ∧ (facts.all fun u =&gt; !q u) = true ∧ (facts.all fun u =&gt; facts.all fun v =&gt; !B u v) = true := by decide +kernel
def sums : List Nat → List Nat
  | [] =&gt; [0]
  | a :: t =&gt; let r := sums t; r ++ r.map fun x =&gt; Nat.xor a x
/-- **no fact follows from the others: only the empty one of the 4096 sums is nothing.** Twelve lines hold at most twelve, so all is known. -/
theorem twelve_independent : ((sums facts).filter fun x =&gt; x == 0).length = 1 ∧ (sums facts).length = 4096 := by decide +kernel
/-- the eighth place and the sixth face do follow -/
theorem last_ones_follow : (List.range 8).foldl (fun s v =&gt; Nat.xor s (place v)) 0 = 0 ∧ faces.foldl Nat.xor 0 = 0 := by decide +kernel
end Cube
#print axioms Cube.twelve_together
#print axioms Cube.twelve_independent
