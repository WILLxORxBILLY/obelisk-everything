/- Agent-written, 2027-01-01. Real turns decide the signs (DERIVATION step 37; contact/SQUARE.md, "Real turns").
In a real charge algebra there is no i. The turn by a charge g is conjugation by 1 + g (scaled).
1. In any ring: if g g = 1, then (1 + g)(1 - g) = 0, so 1 + g is a zero divisor and the "turn" is no operation
   (turn_dead); if g g = -1, then (1 + g)(1 - g) = (1 - g)(1 + g) = 2, so it is invertible when 2 is (turn_alive); it sends a
   word x that is other to g to g x, twice (turn_acts), and keeps its square (square_kept).
2. For a signed structure q (a quadratic refinement of the comparison: q(x + a) = q(x) + q(a) + B(x, a)): a hit by an odd
   actor keeps the parity of what it acts on; by an even actor it flips it (hit_parity; the ledger's K1).
3. On the actual rank-eight chart J8 of Origin Report 57, over all 256 signed structures, by `decide`: exactly 32 make the
   three turning charges odd (the square's actors 32 and 64, and 35, by which R's own turn acts) (turning_count); in each
   of them R's other turning charge 3 is odd too, the re-parented R = (35, 32) or (3, 32) has both parents odd, and (103, 39),
   (7, 71) have equal parities, so every lift is
   invertible (forced_parities); the residents-even structure, the ledger's K5 case, has the actors even (even_dead).
So if the square's turns and R's own turn are real invertible turns, the signs are forced where they matter, and the
double-cover bit of step 36 follows (the quaternion case for R). -/
set_option autoImplicit false
open Lean.Grind
namespace RealTurns

section Ring
variable {R : Type} [Ring R]
theorem turn_dead (g : R) (h : g * g = 1) : (1 + g) * (1 - g) = 0 := by
  have : (1 + g) * (1 - g) = 1 - g * g := by grind
  rw [this, h]; grind
theorem turn_alive (g : R) (h : g * g = -1) : (1 + g) * (1 - g) = 2 ∧ (1 - g) * (1 + g) = 2 := by
  constructor
  · have : (1 + g) * (1 - g) = 1 - g * g := by grind
    rw [this, h]; grind
  · have : (1 - g) * (1 + g) = 1 - g * g := by grind
    rw [this, h]; grind
theorem turn_acts (g x : R) (h : g * g = -1) (a : x * g = -(g * x)) : (1 + g) * x * (1 - g) = 2 * (g * x) := by
  have e : g * x * g = x := by
    rw [Semiring.mul_assoc, a, show g * -(g * x) = -(g * (g * x)) by grind, ← Semiring.mul_assoc, h]; grind
  have : (1 + g) * x * (1 - g) = x + g * x - x * g - g * x * g := by grind
  rw [this, a, e]; grind
theorem square_kept (g x : R) (h : g * g = -1) (a : x * g = -(g * x)) : (g * x) * (g * x) = x * x := by
  have : (g * x) * (g * x) = g * ((x * g) * x) := by simp only [Semiring.mul_assoc]
  rw [this, a, show g * (-(g * x) * x) = -((g * g) * (x * x)) by grind, h]; grind
end Ring

/-- **A hit by an odd actor keeps the parity; by an even one it flips it.** For a refinement q: q(x + a) = q x + q a + B. -/
theorem hit_parity (qx qa qxa b : Bool) (law : qxa = (qx ^^ qa ^^ b)) (hit : b = true) :
    (qa = true → qxa = qx) ∧ (qa = false → qxa = !qx) := by
  subst hit; subst law; cases qx <;> cases qa <;> decide

/-! ## The actual chart -/
def J8 : List Nat := [22, 41, 73, 134, 97, 146, 148, 104]
/-- the refinement q_c(p) = sum of c_i over the axes of p, plus the number of comparisons among p's axes, mod 2 -/
def q (c : List Bool) (p : Nat) : Bool :=
  let axes := (List.range 8).filter p.testBit
  let lin := axes.foldl (fun b i => b ^^ c.getD i false) false
  let edges := axes.foldl (fun b i => axes.foldl (fun b' j => if j < i ∧ (J8.getD j 0).testBit i then !b' else b') b) false
  lin ^^ edges
def allC : List (List Bool) :=
  (List.range 256).map fun n => (List.range 8).map fun i => n.testBit i
def turningOdd (c : List Bool) : Bool := q c 32 && q c 64 && q c 35
/-- **Exactly 32 of the 256 signed structures make the three turning charges odd.** -/
theorem turning_count : (allC.filter turningOdd).length = 32 := by decide
set_option maxRecDepth 100000 in
/-- **In each of them the parities are forced where they matter**: R's turning charges 35 and 3 are both odd (so either own
turn of R is a real invertible turn), the re-parented R = (35, 32) or (3, 32) has both parents odd, and (103, 39) and (7, 71)
have equal parities, so every lift is invertible. -/
theorem forced_parities : ∀ c ∈ allC, turningOdd c = true →
    q c 35 = true ∧ q c 32 = true ∧ q c 3 = true ∧ q c 103 = q c 39 ∧ q c 7 = q c 71 := by decide
/-- **Residents even (the ledger's K5 case) makes the actors even**, so their real turns are dead (turn_dead). -/
theorem even_dead : q (List.replicate 8 false) 32 = false ∧ q (List.replicate 8 false) 64 = false := by decide
/-- The declared charge of Blueprint 16 (every axis odd) is one of the 32. -/
theorem declared_alive : turningOdd (List.replicate 8 true) = true := by decide
end RealTurns
#print axioms RealTurns.turn_dead
#print axioms RealTurns.turn_alive
#print axioms RealTurns.turn_acts
#print axioms RealTurns.square_kept
#print axioms RealTurns.hit_parity
#print axioms RealTurns.turning_count
#print axioms RealTurns.forced_parities
#print axioms RealTurns.even_dead
#print axioms RealTurns.declared_alive
