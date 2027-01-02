/- Agent-written, 2027-01-01, revised 2027-01-02. Real turns decide the signs (DERIVATION step 37; contact/REALTURNS.md).
In a real charge algebra there is no i. A real turn is a map that keeps products, fixes 1 and -1, and moves a word x other to
the actor g to a real multiple of g x (supplied). .obl's signed turn keeps products too, but its multiple is i or -i, so it
is not a real turn.
0. In any ring: a real turn forces c c = -1 for its multiple c when g g = 1 (any_turn_needs_odd); on the actual charts the form
   is nondegenerate (square_checks.py line 1), so only real scalars commute with every word (the ledger's K2;
   realturn_checks.py line 4 checks that the axis words separate every grade), and no real c has c c = -1. A map that does not keep
   products can copy the turn on grades with an even actor (left_copy): the premise is needed.
1. In any ring, for the form conjugation by 1 + g: if g g = 1, then (1 + g)(1 - g) = 0, so 1 + g is a zero divisor and the "turn" is no operation
   (turn_dead); if g g = -1, then (1 + g)(1 - g) = (1 - g)(1 + g) = 2, so it is invertible when 2 is (turn_alive); it sends a
   word x that is other to g to g x, twice (turn_acts), and keeps its square (square_kept).
2. For a signed structure q (a quadratic refinement of the comparison: q(x + a) = q(x) + q(a) + B(x, a)): a hit by an odd
   actor keeps the parity of what it acts on; by an even actor it flips it (hit_parity; the ledger's K1).
3. On the actual rank-eight chart J8 of Origin Report 57, over all 256 signed structures, by `decide`: exactly 32 make the
   three turning charges odd (the square's actors 32 and 64, and 35, by which R's own turn acts) (turning_count); in each
   of them R's other charge 3 is odd too, so all three of R's charges are odd, and (103, 39), (7, 71) have equal parities
   (forced_parities); the receipts' own parity stays free, 16 structures each way (receipts_free); the residents-even
   structure, one of the ledger's K5 cases, has the actors even (even_dead).
4. For a pair (a, b) with B(a, b) = 1: a live real own turn that leaves an invertible real lift needs all three charges a, b,
   a + b odd (own_turn_real). Of the 64 structures that make the square's actors 32 and 64 odd, R's own turn is live in 32
   (square_real_count), and there R's charges 3, 35, 32 are all odd. Report 20's silent pair (36, 96) never is: with the
   square's actors odd and silent, 96 = 32 + 64 is even (silent_pair_needs_i); at rank six, (10, 48) the same, with 48 = 32 +
   16 (silent_pair_needs_i6). That route needs the phase i. It is a fact about the silent pair's plane: Report 20's all-one
   choice (4, 64), from the same construction, has equal parities in 32 of the 64 (all_one_choice).
So if the square's turns and R's own turn are real turns, R's lift and the receipt's lift are invertible; the silent pair's
route is not. -/
set_option autoImplicit false
open Lean.Grind
namespace RealTurns

section Ring
variable {R : Type} [Ring R]
/-- **Any turn that keeps products needs an odd actor.** Let φ keep products and fix the square e = x x (e = 1 or -1). If φ
sends x to c (g x), with c commuting with everything, g g = 1 and g other to x, then c c = -1: c is not real. -/
theorem any_turn_needs_odd (φ : R → R) (hmul : ∀ a b, φ (a * b) = φ a * φ b) (g x c e : R)
    (hg : g * g = 1) (a : x * g = -(g * x)) (hx : x * x = e) (he : e * e = 1)
    (fe : φ e = e) (cc : ∀ y : R, c * y = y * c) (h : φ x = c * (g * x)) : c * c = -1 := by
  have gx : (g * x) * (g * x) = -e := by
    have : (g * x) * (g * x) = g * ((x * g) * x) := by simp only [Semiring.mul_assoc]
    rw [this, a, show g * (-(g * x) * x) = -((g * g) * (x * x)) by grind, hg, hx]; grind
  have sq : φ x * φ x = e := by rw [← hmul, hx, fe]
  rw [h] at sq
  have : c * (g * x) * (c * (g * x)) = (c * c) * ((g * x) * (g * x)) := by
    rw [Semiring.mul_assoc, ← Semiring.mul_assoc (g * x) c, ← cc (g * x), Semiring.mul_assoc, ← Semiring.mul_assoc c c]
  rw [this, gx] at sq
  -- sq : c c (-e) = e ; multiply by e on the right
  have : (c * c) * (-e) * e = e * e := by rw [sq]
  rw [he, Semiring.mul_assoc, show -e * e = -(e * e) by grind, he] at this
  have : c * c = -(c * c * -1) := by grind
  rw [this, ‹c * c * -1 = 1›]
/-- **A map that does not keep products can copy the turn with an even actor**: w ↦ g w is its own inverse when g g = 1. -/
theorem left_copy (g w : R) (hg : g * g = 1) : g * (g * w) = w := by rw [← Semiring.mul_assoc, hg, Semiring.one_mul]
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

/-- **A live real own turn with an invertible real lift needs all three charges odd.** For a pair with B(a, b) = 1 the law
gives q(a + b) = q a + q b + 1. Turning a by b is live when b is odd; the new pair (b, a + b) has a real invertible lift
when its parities are equal. Both hold exactly when a, b and a + b are all odd. -/
theorem own_turn_real (qa qb qab : Bool) (law : qab = (qa ^^ qb ^^ true)) :
    (qb = true ∧ qab = qb) ↔ (qa = true ∧ qb = true ∧ qab = true) := by
  subst law; cases qa <;> cases qb <;> decide

/-! ## The actual chart -/
def J8 : List Nat := [22, 41, 73, 134, 97, 146, 148, 104]
/-- the refinement q_c(p) = sum of c_i over the axes of p, plus the number of comparisons among p's axes, mod 2 -/
def q (c : List Bool) (p : Nat) : Bool :=
  let axes := (List.range 8).filter p.testBit
  let lin := axes.foldl (fun b i => b ^^ c.getD i false) false
  let edges := axes.foldl (fun b i => axes.foldl (fun b' j => if j < i ∧ (J8.getD j 0).testBit i then !b' else b') b) false
  lin ^^ edges
def J6 : List Nat := [36, 20, 11, 4, 2, 1]
def q6 (c : List Bool) (p : Nat) : Bool :=
  let axes := (List.range 6).filter p.testBit
  let lin := axes.foldl (fun b i => b ^^ c.getD i false) false
  let edges := axes.foldl (fun b i => axes.foldl (fun b' j => if j < i ∧ (J6.getD j 0).testBit i then !b' else b') b) false
  lin ^^ edges
def allC6 : List (List Bool) := (List.range 64).map fun n => (List.range 6).map fun i => n.testBit i
def allC : List (List Bool) :=
  (List.range 256).map fun n => (List.range 8).map fun i => n.testBit i
def turningOdd (c : List Bool) : Bool := q c 32 && q c 64 && q c 35
/-- **Exactly 32 of the 256 signed structures make the three turning charges odd.** -/
theorem turning_count : (allC.filter turningOdd).length = 32 := by decide
set_option maxRecDepth 100000 in
/-- **In each of them**: 35 and 32 are odd by assumption; R's other charge 3 is odd too (derived), so all three of R's charges
are odd and either own turn of R is live with an invertible lift (own_turn_real); and (103, 39), (7, 71) have equal parities
(derived), so the receipts' lifts are invertible. -/
theorem forced_parities : ∀ c ∈ allC, turningOdd c = true →
    q c 35 = true ∧ q c 32 = true ∧ q c 3 = true ∧ q c 103 = q c 39 ∧ q c 7 = q c 71 := by decide
set_option maxRecDepth 100000 in
/-- **The receipts' own parity stays free**: of the 32, 16 make the start 7 odd and 16 make it even. -/
theorem receipts_free : ((allC.filter turningOdd).filter fun c => q c 7).length = 16 := by decide
set_option maxRecDepth 100000 in
/-- **Report 20's silent pair needs the phase i** at rank eight: whenever the square's actors 32 and 64 are odd, 96 is
even, so (36, 96) never has all three charges odd (own_turn_real). -/
theorem silent_pair_needs_i : ∀ c ∈ allC, q c 32 = true → q c 64 = true → q c 96 = false := by decide
/-- **The same at rank six**: whenever 32 and 16 are odd, 48 is even, so (10, 48) never has all three charges odd. -/
theorem silent_pair_needs_i6 : ∀ c ∈ allC6, q6 c 32 = true → q6 c 16 = true → q6 c 48 = false := by decide
def squareReal (c : List Bool) : Bool := q c 32 && q c 64
set_option maxRecDepth 100000 in
/-- **64 structures make the square's actors odd; R's own turn is live in 32 of them**, and there R's charges are all odd. -/
theorem square_real_count : (allC.filter squareReal).length = 64 ∧ ((allC.filter squareReal).filter fun c => q c 35).length = 32 ∧
    ∀ c ∈ allC, squareReal c = true → q c 35 = true → q c 3 = true := by decide
set_option maxRecDepth 100000 in
/-- **Report 20's all-one choice (4, 64)**, from the same construction, has equal parities in 32 of the 64. -/
theorem all_one_choice : ((allC.filter squareReal).filter fun c => q c 4 == q c 64).length = 32 := by decide
/-- **Residents even (one of the ledger's K5 cases) makes the actors even**, so their real turns are dead (turn_dead). -/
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
#print axioms RealTurns.any_turn_needs_odd
#print axioms RealTurns.left_copy
#print axioms RealTurns.own_turn_real
#print axioms RealTurns.receipts_free
#print axioms RealTurns.silent_pair_needs_i
#print axioms RealTurns.silent_pair_needs_i6
#print axioms RealTurns.square_real_count
#print axioms RealTurns.all_one_choice
