/-! # It takes two witnesses to make a fact (step 66). Lean 4.15.0 core, no Mathlib. See `related/Two-witnesses.md`.
A witness is one started other pair. Its meanings are pairs of bits: neither 00, u 10, v 01, u+v 11 (F5). A word on several
witnesses is a list of meanings, one for each. Different witnesses are silent to each other. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxRecDepth 100000
namespace TwoWitnesses
abbrev M := Bool × Bool
def add1 (x y : M) : M := (xor x.1 y.1, xor x.2 y.2)
def B1 (x y : M) : Bool := xor (x.1 && y.2) (x.2 && y.1)
/-- the meaning is something, not "neither" -/
def some1 (x : M) : Bool := x.1 || x.2
def add : List M → List M → List M
  | x :: xs, y :: ys => add1 x y :: add xs ys
  | _, _ => []
def B : List M → List M → Bool
  | x :: xs, y :: ys => xor (B1 x y) (B xs ys)
  | _, _ => false
/-- odd number of witnesses touched -/
def oddTouched : List M → Bool
  | [] => false
  | x :: xs => xor (some1 x) (oddTouched xs)

/-- **1. Acting is odd, reading is even.** "Touches an odd number of witnesses" is the charge of step 23, for any number of
witnesses: it obeys q(x + y) = q x + q y + B x y, and it is 1 on every start item. So a word acts exactly when it touches an odd
number of witnesses, and it can be read as ±1 exactly when it touches an even number. -/
theorem odd_touched_is_the_charge : ∀ x y : List M, x.length = y.length →
    oddTouched (add x y) = xor (xor (oddTouched x) (oddTouched y)) (B x y)
  | [], [], _ => rfl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | (a, b) :: xs, (c, d) :: ys, h => by
      have ih := odd_touched_is_the_charge xs ys (by simpa using h)
      show xor (some1 (add1 (a, b) (c, d))) (oddTouched (add xs ys)) = _
      rw [ih]
      show xor (some1 (add1 (a, b) (c, d))) _ = xor (xor (xor (some1 (a, b)) (oddTouched xs)) (xor (some1 (c, d)) (oddTouched ys)))
        (xor (B1 (a, b) (c, d)) (B xs ys))
      generalize oddTouched xs = p; generalize oddTouched ys = q; generalize B xs ys = r
      cases a <;> cases b <;> cases c <;> cases d <;> cases p <;> cases q <;> cases r <;> rfl

/-- **2. A fact about one witness alone is impossible.** A word that touches exactly one witness acts; it cannot be read. -/
theorem no_fact_about_one_alone (x : M) (n : Nat) (h : some1 x = true) :
    oddTouched (x :: List.replicate n (false, false)) = true := by
  have z : ∀ n, oddTouched (List.replicate n (false, false)) = false := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => show xor (some1 (false, false)) _ = false; rw [ih]; rfl
  show xor (some1 x) _ = true; rw [h, z]; rfl
/-- With two witnesses, every readable word is about both. -/
theorem two_witnesses_read_relations : ∀ a b c d : Bool, oddTouched [(a, b), (c, d)] = false →
    (a || b || c || d) = true → some1 (a, b) = true ∧ some1 (c, d) = true := by decide
/-- Each pair of witnesses gives two facts that can be held together. -/
theorem each_pair_gives_two_facts : B [(true, false), (true, false)] [(false, true), (false, true)] = false ∧
    oddTouched [(true, false), (true, false)] = false ∧ oddTouched [(false, true), (false, true)] = false := by decide

/-- **3. The nine readable words are the Mermin–Peres square.** `a i j` is the answer (true = −1) of "meaning i of one, meaning j of
the other". The three even matchings must multiply to +1 and the three odd ones to −1. No table of answers does it. -/
theorem no_table_for_the_nine : ∀ a00 a01 a02 a10 a11 a12 a20 a21 a22 : Bool,
    ¬ (xor (xor a00 a11) a22 = false ∧ xor (xor a01 a12) a20 = false ∧ xor (xor a02 a10) a21 = false ∧
       xor (xor a00 a12) a21 = true ∧ xor (xor a01 a10) a22 = true ∧ xor (xor a02 a11) a20 = true) := by decide

/-! ## 4. Complete knowledge is a translation. Quaternion words of one witness: a sign and one of 1, u, v, c = u·v. -/
abbrev W := Bool × Fin 4
/-- signs and products of 1, u, v, c: rows x, columns y -/
def signs : List Bool := [false, false, false, false,  false, true, false, true,  false, true, true, false,  false, false, true, true]
def prods : List (Fin 4) := [0, 1, 2, 3,  1, 0, 3, 2,  2, 3, 0, 1,  3, 2, 1, 0]
def mul (p q : W) : W :=
  (xor (xor p.1 q.1) (signs.getD (4 * p.2.val + q.2.val) false), prods.getD (4 * p.2.val + q.2.val) 0)
/-- it is the quaternion table: u·v = c, v·c = u, c·u = v, squares -1, and it is associative -/
theorem quaternion_table : mul (false, 1) (false, 2) = (false, 3) ∧ mul (false, 2) (false, 3) = (false, 1) ∧
    mul (false, 3) (false, 1) = (false, 2) ∧ mul (false, 1) (false, 1) = (true, 0) ∧ mul (false, 2) (false, 2) = (true, 0) ∧
    mul (false, 3) (false, 3) = (true, 0) ∧
    ∀ x y z : Fin 4, mul (mul (false, x) (false, y)) (false, z) = mul (false, x) (mul (false, y) (false, z)) := by decide
/-- Send u, v, c to signed words f u, f v, f c. -/
def ext (fu fv fc : W) (p : W) : W :=
  let f := [((false, 0) : W), fu, fv, fc].getD p.2.val (false, 0)
  (xor p.1 f.1, f.2)
/-- The answers to "u with f u", "v with f v", "c with f c" can be held together (their rule of signs holds) exactly when f keeps
every product. So to know all there is between two witnesses is to know how to translate one into the other. -/
def signRule (fu fv fc : W) : Bool := mul (mul fu fv) fc == (true, 0)
def keepsProducts (fu fv fc : W) : Bool :=
  [false, true].all fun s => (List.finRange 4).all fun x => [false, true].all fun t => (List.finRange 4).all fun y =>
    ext fu fv fc (mul (s, x) (t, y)) == mul (ext fu fv fc (s, x)) (ext fu fv fc (t, y))
theorem complete_knowledge_is_translation : ∀ (a b c : Fin 4) (s t r : Bool), a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → b ≠ c → a ≠ c →
    signRule (s, a) (t, b) (r, c) = keepsProducts (s, a) (t, b) (r, c) := by decide +kernel
/-- There are 24. -/
theorem twenty_four : ((List.finRange 4).flatMap fun a => (List.finRange 4).flatMap fun b => (List.finRange 4).flatMap fun c =>
    [false, true].flatMap fun s => [false, true].flatMap fun t => [false, true].filter fun r =>
      a != 0 && b != 0 && c != 0 && a != b && b != c && a != c && signRule (s, a) (t, b) (r, c)).length = 24 := by decide

/-- **5. Bell's test.** Answers ±1 carried by each witness give at most 2. The forced reading gives 14/5 with whole numbers 3, 4, 5:
4/5 + 4/5 + 3/5 + 3/5. -/
def pm (b : Bool) : Int := if b then -1 else 1
theorem carried_answers_at_most_two : ∀ x X y Y : Bool, pm x * pm y + pm x * pm Y + pm X * pm y - pm X * pm Y ≤ 2 := by decide
theorem forced_reading_is_more : (4 + 4 + 3 + 3 : Int) > 5 * 2 := by decide
end TwoWitnesses
#print axioms TwoWitnesses.odd_touched_is_the_charge
#print axioms TwoWitnesses.no_fact_about_one_alone
#print axioms TwoWitnesses.two_witnesses_read_relations
#print axioms TwoWitnesses.each_pair_gives_two_facts
#print axioms TwoWitnesses.no_table_for_the_nine
#print axioms TwoWitnesses.complete_knowledge_is_translation
#print axioms TwoWitnesses.twenty_four
#print axioms TwoWitnesses.carried_answers_at_most_two
#print axioms TwoWitnesses.forced_reading_is_more
#print axioms TwoWitnesses.quaternion_table
