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

/-! Row 104 (Jan 1 2027): the signed structure of a real charge algebra on a comparison space is a quadratic refinement q
of the comparison (g_p^2 = (-1)^(q p)). On an actual hit x -> x + v the two versions have equal squares exactly when
the actor is odd. -/
theorem Comparison.receipt_parity {V : Type} (C : Comparison V) (q : V → Bool)
    (hq : ∀ a b, q (C.add a b) = xor (xor (q a) (q b)) (C.B a b)) (x v : V) (hit : C.B v x = true) :
    q (C.add x v) = xor (q x) (!(q v)) := by
  rw [hq, C.B_symm, hit]; cases q x <;> cases q v <;> rfl
theorem Comparison.equal_squares_iff {V : Type} (C : Comparison V) (q : V → Bool)
    (hq : ∀ a b, q (C.add a b) = xor (xor (q a) (q b)) (C.B a b)) (x v : V) (hit : C.B v x = true) :
    q (C.add x v) = q x ↔ q v = true := by
  rw [receipt_parity C q hq x v hit]; cases q x <;> cases q v <;> decide

/-! Row 105: the actual rank-eight fixture (Origin REPORT-57/58 at 2b239121; Blueprint 16 at 5bcfdd53). The chart is the
cube: B_ij = 1 when i xor j is 1, 2 or 4. The refinements are q_c(p) = sum c_i p_i + (cube edges inside p). -/
namespace Rank8
def B (x y : Nat) : Bool :=
  (List.range 8).foldl (fun acc i => (List.range 8).foldl (fun acc' j =>
    xor acc' ((i ^^^ j == 1 || i ^^^ j == 2 || i ^^^ j == 4) && x.testBit i && y.testBit j)) acc) false
def T (a x : Nat) : Nat := if B a x then x ^^^ a else x
def q (c x : Nat) : Bool :=
  (List.range 8).foldl (fun acc i => xor acc (c.testBit i && x.testBit i)) false
  |> fun s => (List.range 8).foldl (fun acc i => (List.range i).foldl (fun acc' j =>
      xor acc' ((i ^^^ j == 1 || i ^^^ j == 2 || i ^^^ j == 4) && x.testBit i && x.testBit j)) acc) s
def residentsE : List Nat := [1, 2, 4, 8, 16, 32, 64, 128]
def residentsU : List Nat := [14, 13, 11, 7, 16, 32, 64, 128]
def uniform (c : Nat) (rs : List Nat) : Bool := rs.all (fun r => q c r == q c 1) || rs.all (fun r => q c r == q c 14)
def uniformStrict (c : Nat) (rs : List Nat) : Bool := match rs with
  | [] => true
  | r :: rest => rest.all (fun s => q c s == q c r)
set_option maxRecDepth 100000 in
/-- the square: 7 -> 39 (by 32), then 64, 32, 64, 32 return to (7, 39); 32 and 64 are mutually silent -/
theorem square : T 32 7 = 39 ∧ T 64 39 = 103 ∧ T 32 103 = 71 ∧ T 64 71 = 7 ∧ B 32 64 = false ∧ B 3 35 = true := by decide
set_option maxRecDepth 100000 in
/-- only the all-even and the all-odd refinement give all residents one square, in E and in U -/
theorem uniform_refinements : (List.range 256).all (fun c =>
    (uniformStrict c residentsE || uniformStrict c residentsU) == (c == 0 || c == 255)) = true := by decide
set_option maxRecDepth 100000 in
/-- countermodel: under every resident-uniform refinement the actual hit (7, 39) does not join two involutions -/
theorem no_uniform_involutive_receipt : [0, 255].all (fun c => !(q c 7 == false && q c 39 == false)) = true := by decide
set_option maxRecDepth 100000 in
/-- the actual cross matrices: the square's independent receipt pairs with R, and PairFold's receipts, are mixed,
while the native actor comparisons are silent -/
theorem mixed_cross : (B 3 39, B 35 39, B 3 103, B 35 103) = (false, true, false, true)
    ∧ (B 3 71, B 35 71, B 3 7, B 35 7) = (true, false, true, false)
    ∧ T 3 1 = 2 ∧ T 12 4 = 8 ∧ (B 1 4, B 1 8, B 2 4, B 2 8) = (true, false, false, true)
    ∧ B 32 64 = false ∧ B 3 12 = false := by decide
end Rank8
end ObeliskChain
#print axioms ObeliskChain.Comparison.receipt_parity
#print axioms ObeliskChain.Comparison.equal_squares_iff
#print axioms ObeliskChain.Rank8.square
#print axioms ObeliskChain.Rank8.uniform_refinements
#print axioms ObeliskChain.Rank8.no_uniform_involutive_receipt
#print axioms ObeliskChain.Rank8.mixed_cross
