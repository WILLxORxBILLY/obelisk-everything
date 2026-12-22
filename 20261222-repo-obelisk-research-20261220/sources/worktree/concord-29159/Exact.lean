-- Bit i encodes row i of Orientation.obl in 00,01,10,11 order.
-- 15,12,6 are one, x and x XOR y. The target xy has mask 8.
def aff (c : Nat) :=
  (if c.testBit 0 then 15 else 0) ^^^
  (if c.testBit 1 then 12 else 0) ^^^
  (if c.testBit 2 then 6 else 0)
def adequate (v : Nat) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    (v.testBit i != v.testBit j) || ((i == 3) == (j == 3))
theorem zeroBudgetImpossible : ((List.range 8).any fun c => adequate (aff c)) = false := by decide
theorem oneBudgetSuffices : adequate (aff 2 &&& aff 6) = true := by decide
-- Match the generated expression verbatim at the erroneous branch.
def og_gens_18 : List Nat := [15, 12, 6]
def og_aff_18 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_18.getD i 0) else acc) 0
def og_in_ext_18 (g t : Nat) : Bool := (List.range 8).any (fun c => let base := og_aff_18 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_18 : Bool := (List.range 8).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_18 a) &&& (og_aff_18 b); ([8] : List Nat).all (fun t => og_in_ext_18 g t)))
theorem emittedClaimFalse : og_one_gate_feasible_18 = true := by decide
-- A force status is the pair (canFalse,canTrue).
def support (r q : Nat) :=
  (if r &&& (15 ^^^ q) = 0 then 0 else 1) +
  (if r &&& q = 0 then 0 else 2)
theorem fourValues : [support 1 10,support 2 10,support 12 10,support 0 10] =
    [1,2,3,0] := by decide
-- On X a record R is sufficient if it separates every pair with different target values.
-- Common permitted action on every attained fibre is equivalent to a safe selection.
theorem selection {X Y A : Type} (R : X → Y) (P : X → A → Prop) :
    (∃ choose : {r // ∃ x, R x = r} → A, ∀ x, P x (choose ⟨R x,x,rfl⟩)) ↔
    (∀ r : {r // ∃ x, R x = r}, ∃ a, ∀ x, R x = r.val → P x a) := by
  constructor
  · intro h r
    obtain ⟨f,hf⟩ := h
    refine ⟨f r,fun x hx => ?_⟩
    have e : (⟨R x,x,rfl⟩ : {r // ∃ z, R z = r}) = r := Subtype.ext hx
    rw [← e]
    exact hf x
  · intro h
    exact ⟨fun r => Classical.choose (h r),fun x =>
      Classical.choose_spec (h ⟨R x,x,rfl⟩) x rfl⟩
#print axioms zeroBudgetImpossible
#print axioms oneBudgetSuffices
#print axioms emittedClaimFalse
#print axioms fourValues
#print axioms selection
