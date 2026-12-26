/-
Order.lean -- what a trace asks, in full. A trace h asks: is y other to what h made of it? (F18, F21)
Lean 4.15.0 core only. No `sorry`, no `native_decide`. Any table, any size.
-/
set_option maxRecDepth 100000
namespace Order
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
/-- a word is written last act first -/
def act : List V → V → V | [], y => y | b :: w, y => turn add B b (act w y)
def asks (w : List V) (y : V) : Bool := B y (act add B w y)

/-- did act a fire, coming after the word w? Computed from the first readings alone. -/
def fired : List V → V → V → Bool
  | [], a, y => B a y
  | b :: w, a, y => xor (fired w a y) (B b a && fired w b y)
variable {add B}
theorem fired_right (L : Laws add B) : ∀ (w : List V) (a y : V), B a (act add B w y) = fired B w a y
  | [], _, _ => rfl
  | b :: w, a, y => by
      have h1 := fired_right L w a y; have h2 := fired_right L w b y
      show B a (turn add B b (act add B w y)) = xor (fired B w a y) (B b a && fired B w b y)
      unfold turn; rw [h2]
      cases f : fired B w b y
      · simp only [Bool.false_eq_true, if_false, h1, Bool.and_false, Bool.xor_false]
      · simp only [if_true, L.addR, h1, Bool.and_true, L.sym a b]
/-- **1. What a trace asks:** each act that fired, read once more. -/
theorem asks_step (L : Laws add B) (b : V) (w : List V) (y : V) :
    asks add B (b :: w) y = xor (asks add B w y) (fired B w b y && B b y) := by
  show B y (turn add B b (act add B w y)) = _
  unfold turn; rw [fired_right L w b y]
  cases f : fired B w b y
  · simp only [Bool.false_eq_true, if_false, Bool.false_and, Bool.xor_false]; rfl
  · simp only [if_true, L.addR, Bool.true_and, L.sym y b]; rfl

/-! ## 2. Chains. `chains w a` gives, for each act of w, the parity of the number of chains of otherness from it
forward in time to a. Then "a fired" is the sum of the first readings at the ends with an odd count. -/
def chains (B : V → V → Bool) : List V → V → List Bool
  | [], _ => []
  | b :: w, a => B b a :: List.zipWith (fun p r => xor p (B b a && r)) (chains B w a) (chains B w b)
def dot (y : V) : List Bool → List V → Bool
  | p :: ps, b :: w => xor (p && B b y) (dot y ps w)
  | _, _ => false
theorem chains_length : ∀ (w : List V) (a : V), (chains B w a).length = w.length
  | [], _ => rfl
  | b :: w, a => by simp [chains, List.length_zipWith, chains_length w]
theorem dot_zip (y : V) (k : Bool) : ∀ (w : List V) (p r : List Bool), p.length = w.length → r.length = w.length →
    dot (B := B) y (List.zipWith (fun p r => xor p (k && r)) p r) w = xor (dot (B := B) y p w) (k && dot (B := B) y r w)
  | [], [], [], _, _ => by simp [dot]
  | b :: w, p :: ps, r :: rs, h1, h2 => by
      have ih := dot_zip y k w ps rs (by simpa using h1) (by simpa using h2)
      simp only [List.zipWith, dot, ih]
      cases p <;> cases r <;> cases k <;> cases B b y <;> cases dot (B := B) y ps w <;> cases dot (B := B) y rs w <;> rfl
theorem fired_is_chains (y : V) : ∀ (w : List V) (a : V), fired B w a y = xor (B a y) (dot (B := B) y (chains B w a) w)
  | [], a => by simp [fired, chains, dot]
  | b :: w, a => by
      simp only [fired, chains, dot, fired_is_chains y w a, fired_is_chains y w b, dot_zip y (B b a) w _ _ (chains_length w a) (chains_length w b)]
      cases B b a <;> cases B a y <;> cases B b y <;> cases dot (B := B) y (chains B w a) w <;> cases dot (B := B) y (chains B w b) w <;> rfl

/-! ## 3. Order makes `change` -/
/-- a then b, other: the trace asks "a or b" -/
theorem other_asks_or (L : Laws add B) (a b y : V) (h : B a b = true) : asks add B [b, a] y = (B a y || B b y) := by
  rw [asks_step L, asks_step L]; simp only [fired, asks, act, L.silent, h]
  cases B a y <;> cases B b y <;> rfl
/-- a then b, silent: the trace asks "a xor b", in either order -/
theorem silent_asks_xor (L : Laws add B) (a b y : V) (h : B a b = false) : asks add B [b, a] y = xor (B a y) (B b y) := by
  rw [asks_step L, asks_step L]; simp only [fired, asks, act, L.silent, h]
  cases B a y <;> cases B b y <;> rfl
/-- **`change` is order.** For other a and b: a*b = what "a then b" asks, minus a, minus b (minus = `other`). -/
theorem change_is_order (L : Laws add B) (a b y : V) (h : B a b = true) :
    (B a y && B b y) = xor (xor (asks add B [b, a] y) (B a y)) (B b y) := by
  rw [other_asks_or L a b y h]; cases B a y <;> cases B b y <;> rfl

/-! ## 4. And no more than one layer of it: a trace's question has degree at most two. -/
theorem act_add (L : Laws add B) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (comm : ∀ x y, add x y = add y x)
    (twice : ∀ x y, add (add x y) y = x) : ∀ (w : List V) (x y : V), act add B w (add x y) = add (act add B w x) (act add B w y)
  | [], _, _ => rfl
  | b :: w, x, y => by
      have ih := act_add L assoc comm twice w x y
      simp only [act, ih, turn, L.addR]
      cases B b (act add B w x) <;> cases B b (act add B w y) <;> simp only [Bool.xor_false, Bool.false_xor, Bool.xor_self, Bool.false_eq_true, if_true, if_false]
      · rw [assoc]
      · rw [assoc, assoc, comm b]
      · rw [show add (add (act add B w x) b) (add (act add B w y) b) = add (add (add (act add B w x) (act add B w y)) b) b by
          rw [assoc, assoc, assoc, ← assoc b, comm b (act add B w y), assoc], twice]
/-- adding any three things in all eight ways cancels. A product of three independent readings does not. -/
theorem degree_two (L : Laws add B) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (comm : ∀ x y, add x y = add y x)
    (twice : ∀ x y, add (add x y) y = x) (w : List V) (x y z : V) :
    xor (xor (xor (asks add B w (add (add x y) z)) (asks add B w (add x y))) (xor (asks add B w (add x z)) (asks add B w (add y z))))
      (xor (xor (asks add B w x) (asks add B w y)) (asks add B w z)) = false := by
  have addL : ∀ x y z, B (add x y) z = xor (B x z) (B y z) := fun x y z => by rw [L.sym, L.addR, L.sym z x, L.sym z y]
  simp only [asks, act_add L assoc comm twice, L.addR, addL]
  generalize B x (act add B w x) = a1; generalize B x (act add B w y) = a2; generalize B x (act add B w z) = a3
  generalize B y (act add B w x) = b1; generalize B y (act add B w y) = b2; generalize B y (act add B w z) = b3
  generalize B z (act add B w x) = c1; generalize B z (act add B w y) = c2; generalize B z (act add B w z) = c3
  revert a1 a2 a3 b1 b2 b3 c1 c2 c3; decide

/-- `other` of finitely many trace questions, start items only -/
def all (l : List (List V)) (y : V) : Bool := l.foldr (fun w r => xor (asks add B w y) r) false
/-- **5. So `change` nested twice is out of reach while only the start acts.** If x, y, z tell c1, c2, c3 apart one by one,
no `other` of trace questions, however many, equals c1 * c2 * c3. -/
theorem three_never (L : Laws add B) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (comm : ∀ x y, add x y = add y x)
    (twice : ∀ x y, add (add x y) y = x) (l : List (List V)) (c1 c2 c3 x y z : V)
    (h1 : B c1 x = true) (h2 : B c2 y = true) (h3 : B c3 z = true) (h4 : B c1 y = false) (h5 : B c1 z = false)
    (h6 : B c2 x = false) (h7 : B c2 z = false) (h8 : B c3 x = false) (h9 : B c3 y = false) :
    ¬ ∀ u, all (add := add) (B := B) l u = (B c1 u && B c2 u && B c3 u) := by
  intro e
  have flat : ∀ l : List (List V), xor (xor (xor (all (add := add) (B := B) l (add (add x y) z)) (all (add := add) (B := B) l (add x y)))
      (xor (all (add := add) (B := B) l (add x z)) (all (add := add) (B := B) l (add y z))))
      (xor (xor (all (add := add) (B := B) l x) (all (add := add) (B := B) l y)) (all (add := add) (B := B) l z)) = false := by
    intro l; induction l with
    | nil => rfl
    | cons w l ih =>
      have d := degree_two L assoc comm twice w x y z
      simp only [all, List.foldr] at ih ⊢
      revert ih d
      generalize asks add B w (add (add x y) z) = p1; generalize asks add B w (add x y) = p2; generalize asks add B w (add x z) = p3
      generalize asks add B w (add y z) = p4; generalize asks add B w x = p5; generalize asks add B w y = p6; generalize asks add B w z = p7
      generalize List.foldr _ _ l = q1; generalize List.foldr _ _ l = q2; generalize List.foldr _ _ l = q3
      generalize List.foldr _ _ l = q4; generalize List.foldr _ _ l = q5; generalize List.foldr _ _ l = q6; generalize List.foldr _ _ l = q7
      revert p1 p2 p3 p4 p5 p6 p7 q1 q2 q3 q4 q5 q6 q7; decide
  have f := flat l
  simp only [e, L.addR, h1, h2, h3, h4, h5, h6, h7, h8, h9] at f
  exact absurd f (by decide)

#print axioms fired_right
#print axioms three_never
#print axioms asks_step
#print axioms fired_is_chains
#print axioms change_is_order
#print axioms degree_two
end Order
