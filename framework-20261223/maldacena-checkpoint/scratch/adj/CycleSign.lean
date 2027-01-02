/-
CycleSign.lean -- a cycle of contacts: the relative sign of two words needs one more bit than the order and the comparisons. Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Jan 1, 2027 (Maldacena session). Step 236, the open item of the framework session's primitive-closure audit (83ac3960c, section 3): "mixed matrices and adjacent contacts".
Three parents x, y, z, all other to each other: three anticommuting involutions, the charge algebra of 8 ordered monomials. Elements are lists of 8 integer coefficients (masks 0 to 7).
Three contacts in a triangle: e0 = a0 x + b0 y, e1 = a1 y + b1 z, e2 = a2 x + b2 z (the factor 1/sqrt 2 is left out: every word below has the same length, so it cancels).
The holonomy is the product of -a b over the three contacts. W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0 use the same calls.
1. `twisted`: all coefficients +1 (holonomy -1). W1 and W2 have the same signed action on x, y, z, and W1 = -W2.
2. `untwisted`: the coefficient of z in e2 is -1 (holonomy +1). The same signed action again, and W1 = +W2.
   Same parents, same comparisons (all other), same order of calls: the relative sign is the holonomy. So the order record and the comparisons do not fix it on a cycle.
3. `loop_reads_holonomy`: the loop word e0 e1 e2 done twice acts as nothing on the parents in the untwisted case, and not in the twisted case. So an ordinary signed readout sees the extra bit; no comparison does.
-/
namespace CycleSign
set_option maxRecDepth 200000
/-- the sign of moving the generators of t past those of s (three anticommuting involutions) -/
def sgn (s t : Nat) : Bool := (List.range 3).foldl (fun acc i => (List.range 3).foldl (fun acc j => xor acc (t.testBit i && s.testBit j && i < j)) acc) false
abbrev E := List Int
def mulE (a b : E) : E := (List.range 8).map fun k => (List.range 8).foldl (fun acc s => acc + a.getD s 0 * b.getD (s ^^^ k) 0 * (if sgn s (s ^^^ k) then -1 else 1)) 0
def one : E := [1, 0, 0, 0, 0, 0, 0, 0]
def prodW (w : List E) : E := w.foldl mulE one
/-- the lift of a contact on parents i, j with coefficients a, b -/
def lift (i j : Nat) (a b : Int) : E := (List.range 8).map fun k => if k = 2 ^ i then a else if k = 2 ^ j then b else 0
def gens : List E := [lift 0 0 1 0, lift 1 1 1 0, lift 2 2 1 0]
/-- W g W-reversed, for each parent g -/
def action (w : List E) : List E := gens.map fun g => mulE (mulE (prodW w) g) (prodW w.reverse)
def neg (a : E) : E := a.map (- ·)
def hol (a0 b0 a1 b1 a2 b2 : Int) : Int := (-a0 * b0) * (-a1 * b1) * (-a2 * b2)
section twisted
def e0 := lift 0 1 1 1
def e1 := lift 1 2 1 1
def e2 := lift 0 2 1 1
/-- **Holonomy −1: same signed action, opposite sign.** -/
theorem twisted : hol 1 1 1 1 1 1 = -1 ∧ action [e0, e1, e0, e2] = action [e2, e0, e1, e0] ∧ prodW [e0, e1, e0, e2] = neg (prodW [e2, e0, e1, e0]) := by decide
end twisted
def f2 := lift 0 2 1 (-1)
/-- **Holonomy +1: same signed action, same sign.** -/
theorem untwisted : hol 1 1 1 1 1 (-1) = 1 ∧ action [e0, e1, e0, f2] = action [f2, e0, e1, e0] ∧ prodW [e0, e1, e0, f2] = prodW [f2, e0, e1, e0] := by decide
/-- each lift squares to 2 (so to 1 after the factor 1/sqrt 2), in both cases -/
theorem unit : mulE e0 e0 = [2, 0, 0, 0, 0, 0, 0, 0] ∧ mulE e2 e2 = [2, 0, 0, 0, 0, 0, 0, 0] ∧ mulE f2 f2 = [2, 0, 0, 0, 0, 0, 0, 0] := by decide
/-- acts as nothing: W g W-reversed is a positive multiple of g, for every parent g -/
def trivialAct (w : List E) : Bool := (List.zip (action w) gens).all fun (a, g) => (List.zip a g).all fun (c, d) => (d == 0 && c == 0) || (d == 1 && c > 0)
/-- **The loop e0 e1 e2, twice, reads the holonomy.** -/
theorem loop_reads_holonomy : trivialAct [e0, e1, f2, e0, e1, f2] = true ∧ trivialAct [e0, e1, e2, e0, e1, e2] = false := by decide
#print axioms twisted
#print axioms untwisted
#print axioms unit
#print axioms loop_reads_holonomy
end CycleSign
