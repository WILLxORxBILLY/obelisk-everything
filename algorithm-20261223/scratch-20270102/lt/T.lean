namespace ObeliskChain
structure Comparison (V : Type) where
  add : V → V → V
  zero : V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_zero : ∀ x, add x zero = x
  add_self : ∀ x, add x x = zero
  B : V → V → Bool
  B_add_left : ∀ x y z, B (add x y) z = xor (B x z) (B y z)
  B_symm : ∀ x y, B x y = B y x
  B_self : ∀ x, B x x = false
namespace Comparison
variable {V : Type} (C : Comparison V)
def T (a x : V) : V := if C.B a x then C.add x a else x
theorem B_add_right (x y z : V) : C.B z (C.add x y) = xor (C.B z x) (C.B z y) := by
  rw [C.B_symm, C.B_add_left, C.B_symm x, C.B_symm y]
theorem T_invol (a x : V) : C.T a (C.T a x) = x := by
  unfold T
  cases h : C.B a x
  · simp [h]
  · have : C.B a (C.add x a) = true := by rw [B_add_right, h, C.B_self]; rfl
    simp [this, C.add_assoc, C.add_self, C.add_zero]
end Comparison

/-! Row 99 (Jan 1 2027): the handoff's cross-comparison discriminator, as an exact finite statement. Four independent
grades x, y, z, w are bits 0..3 of F2^4; the algebra is the twisted group algebra with cocycle
eps(a,b) = sum_{i>j} om_ij a_i b_j, whose antisymmetrization is the comparison table om (x-y and z-w anticommute,
cross entries M = (xz, xw, yz, yw)). U = a x + b y and V = c z + d w are scaled by sqrt 2. -/
namespace Discriminator
abbrev Pat := Bool × Bool × Bool × Bool
def om (M : Pat) (i j : Nat) : Bool :=
  match M, i, j with
  | _, 0, 1 => true | _, 1, 0 => true | _, 2, 3 => true | _, 3, 2 => true
  | (m, _, _, _), 0, 2 => m | (m, _, _, _), 2, 0 => m
  | (_, m, _, _), 0, 3 => m | (_, m, _, _), 3, 0 => m
  | (_, _, m, _), 1, 2 => m | (_, _, m, _), 2, 1 => m
  | (_, _, _, m), 1, 3 => m | (_, _, _, m), 3, 1 => m
  | _, _, _ => false
def eps (M : Pat) (a b : Nat) : Bool :=
  [(1,0),(2,0),(2,1),(3,0),(3,1),(3,2)].foldl
    (fun acc (ij : Nat × Nat) => xor acc (om M ij.1 ij.2 && a.testBit ij.1 && b.testBit ij.2)) false
def sgn (b : Bool) : Int := if b then -1 else 1
def mul (M : Pat) (A B : List (Int × Nat)) : List (Int × Nat) :=
  A.foldr (fun p acc => B.foldr (fun q acc' => (p.1 * q.1 * sgn (eps M p.2 q.2), p.2 ^^^ q.2) :: acc') acc) []
def coeff (A : List (Int × Nat)) (g : Nat) : Int := A.foldl (fun s p => if p.2 == g then s + p.1 else s) 0
def eqv (A B : List (Int × Nat)) : Bool := (List.range 16).all (fun g => coeff A g == coeff B g)
def scal (l : Int) (A : List (Int × Nat)) : List (Int × Nat) := A.map (fun p => (l * p.1, p.2))
def U (a b : Int) : List (Int × Nat) := [(a, 1), (b, 2)]
def V (c d : Int) : List (Int × Nat) := [(c, 4), (d, 8)]
def bools : List Bool := [false, true]
def pats : List Pat := bools.foldr (fun a acc => bools.foldr (fun b acc1 => bools.foldr (fun c acc2 => bools.foldr (fun d acc3 => (a, b, c, d) :: acc3) acc2) acc1) acc) []
def signs : List Int := [1, -1]
def constant (M : Pat) : Bool := M.1 == M.2.1 && M.2.1 == M.2.2.1 && M.2.2.1 == M.2.2.2
def parity (M : Pat) : Bool := xor (xor M.1 M.2.1) (xor M.2.2.1 M.2.2.2)
def scalarOnly (A : List (Int × Nat)) : Bool := (List.range 16).all (fun g => g == 0 || coeff A g == 0)
set_option maxRecDepth 100000 in
/-- UV = lambda VU for some lambda in {+1,-1} exactly when M is constant, for all 16 endpoint sign conventions;
lambda = +1 on the all-zero pattern, -1 on the all-one pattern. -/
theorem discriminator : pats.all (fun M => signs.all (fun a => signs.all (fun b => signs.all (fun c => signs.all (fun d =>
    (signs.any (fun l => eqv (mul M (U a b) (V c d)) (scal l (mul M (V c d) (U a b))))) == constant M
    && (M != (false, false, false, false) || eqv (mul M (U a b) (V c d)) (mul M (V c d) (U a b)))
    && (M != (true, true, true, true) || eqv (mul M (U a b) (V c d)) (scal (-1) (mul M (V c d) (U a b))))))))) = true := by decide
set_option maxRecDepth 100000 in
/-- the group commutator U V U V (U, V are involutions) is a scalar exactly when M is constant -/
theorem commutator_scalar : pats.all (fun M => signs.all (fun a => signs.all (fun b => signs.all (fun c => signs.all (fun d =>
    scalarOnly (mul M (mul M (mul M (U a b) (V c d)) (U a b)) (V c d)) == constant M))))) = true := by decide
/-- native shadow: parity cannot tell commuting (all zero) from anticommuting (all one), and odd parity forces a mixed pattern -/
theorem parity_blind : parity (false, false, false, false) = parity (true, true, true, true)
    ∧ pats.all (fun M => !parity M || !constant M) = true := by decide
end Discriminator

/-- Row 100: the F18 comparison of two contact actors is the parity of the four parent comparisons (bilinearity). -/
theorem Comparison.pair_parity {V : Type} (C : Comparison V) (x y z w : V) :
    C.B (C.add x y) (C.add z w) = xor (xor (C.B x z) (C.B x w)) (xor (C.B y z) (C.B y w)) := by
  rw [C.B_add_left, C.B_add_right, C.B_add_right]

/-! Row 101: in the all-anticommuting chart (every pair of distinct marks compares 1), the F18 turn by the parent pair
e_i + e_j is the transposition of marks i and j, for 4 and 6 marks. Profiles are bitmasks; B(x,y) = sum_{i != j} x_i y_j. -/
namespace AllPositive
def B (n x y : Nat) : Bool :=
  (List.range n).foldl (fun acc i => (List.range n).foldl (fun acc' j => xor acc' (i != j && x.testBit i && y.testBit j)) acc) false
def T (n a x : Nat) : Nat := if B n a x then x ^^^ a else x
def swap (i j x : Nat) : Nat := if x.testBit i == x.testBit j then x else x ^^^ (2 ^ i + 2 ^ j)
def pairs (n : Nat) : List (Nat × Nat) := (List.range n).foldr (fun i acc => (List.range n).foldr (fun j acc' => if i < j then (i, j) :: acc' else acc') acc) []
set_option maxRecDepth 100000 in
theorem turn_is_transposition4 : (pairs 4).all (fun p => (List.range 16).all (fun x => T 4 (2 ^ p.1 + 2 ^ p.2) x == swap p.1 p.2 x)) = true := by decide
set_option maxRecDepth 100000 in
theorem turn_is_transposition6 : (pairs 6).all (fun p => (List.range 64).all (fun x => T 6 (2 ^ p.1 + 2 ^ p.2) x == swap p.1 p.2 x)) = true := by decide
/-- disjoint parent pairs are silent to each other natively, although their literal lifts anticommute -/
theorem disjoint_silent : B 4 3 12 = false ∧ B 6 3 12 = false ∧ B 6 3 48 = false := by decide
end AllPositive

/-! Row 102: the graded law of independent contacts (MIXED-CONTACT-CONCURRENCY, normal form (-1)^z u_1^x1 ... u_k^xk),
its commutator, and the literal phase of a two-contact word as a function of the issue record. -/
namespace Graded
def cross (x y : List Bool) : Bool :=   -- sum_{i > j} x_i y_j
  (List.range x.length).foldl (fun acc i => (List.range i).foldl (fun acc' j => xor acc' (x.getD i false && y.getD j false)) acc) false
def mul (p q : List Bool × Bool) : List Bool × Bool := (List.zipWith xor p.1 q.1, xor (xor p.2 q.2) (cross p.1 q.1))
def vecs : Nat → List (List Bool)
  | 0 => [[]]
  | k + 1 => (vecs k).foldr (fun v acc => (false :: v) :: (true :: v) :: acc) []
def alt (x y : List Bool) : Bool :=     -- sum_{i != j} x_i y_j
  (List.range x.length).foldl (fun acc i => (List.range x.length).foldl (fun acc' j => xor acc' (i != j && x.getD i false && y.getD j false)) acc) false
set_option maxRecDepth 100000 in
theorem commutator : [2, 3, 4].all (fun k => (vecs k).all (fun x => (vecs k).all (fun y =>
    xor (mul (x, false) (y, false)).2 (mul (y, false) (x, false)).2 == alt x y))) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem assoc : [2, 3].all (fun k => (vecs k).all (fun x => (vecs k).all (fun y => (vecs k).all (fun w =>
    mul (mul (x, false) (y, false)) (w, false) == mul (x, false) (mul (y, false) (w, false)))))) = true := by decide
/-- letter true = contact a (first pair), false = contact b; the literal phase after the word -/
def phase (c : List Bool) : Bool := (c.foldl (fun p l => mul p (if l then [true, false] else [false, true], false)) ([false, false], false)).2
def record (c : List Bool) : Bool :=    -- sum_{s < t} (1 + c_s) c_t
  (List.range c.length).foldl (fun acc t => (List.range t).foldl (fun acc' s => xor acc' (!c.getD s false && c.getD t false)) acc) false
def count (c : List Bool) : Nat := (c.filter id).length
set_option maxRecDepth 100000 in
/-- the phase is the stated quadratic function of the issue record, and reversing the word flips it exactly when
n_a n_b is odd; for every word of length at most 6 -/
theorem phase_record : [0, 1, 2, 3, 4, 5, 6].all (fun L => (vecs L).all (fun c =>
    phase c == record c && xor (phase c) (phase c.reverse) == (count c * (L - count c) % 2 == 1))) = true := by decide
end Graded

/-! Row 103 (Report 19 section 11, reproved in core Lean): discard silent slots, reverse the list of effective actors,
and the start returns. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
def runHits : List V → V → V × List V
  | [], x => (x, [])
  | a :: as, x => let r := runHits as (C.T a x); (r.1, if C.B a x then r.2 ++ [a] else r.2)
def apply (l : List V) (x : V) : V := l.foldl (fun s a => C.T a s) x
theorem T_miss (a x : V) (h : C.B a x = false) : C.T a x = x := by unfold T; simp [h]
theorem effective_return (as : List V) (x : V) : C.apply (C.runHits as x).2 (C.runHits as x).1 = x := by
  induction as generalizing x with
  | nil => rfl
  | cons a as ih =>
    simp only [runHits]
    cases h : C.B a x
    · simp only [Bool.false_eq_true, if_false]; rw [ih, T_miss C a x h]
    · simp only [if_true, apply, List.foldl_append, List.foldl_cons, List.foldl_nil]
      have := ih (C.T a x); simp only [apply] at this; rw [this, T_invol]
end Comparison
end ObeliskChain
#print axioms ObeliskChain.Discriminator.discriminator
#print axioms ObeliskChain.Discriminator.commutator_scalar
#print axioms ObeliskChain.Discriminator.parity_blind
#print axioms ObeliskChain.Comparison.pair_parity
#print axioms ObeliskChain.AllPositive.turn_is_transposition4
#print axioms ObeliskChain.AllPositive.turn_is_transposition6
#print axioms ObeliskChain.AllPositive.disjoint_silent
#print axioms ObeliskChain.Graded.commutator
#print axioms ObeliskChain.Graded.assoc
#print axioms ObeliskChain.Graded.phase_record
#print axioms ObeliskChain.Comparison.effective_return
