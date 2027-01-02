/-
ManyProducts.lean -- what does computing cost? Lean 4.15.0 core only. No `sorry`. Imports PaidStep.
Agent-written, Dec 31, 2026 (Maldacena session). Step 220.
Step 216 left open whether to count turns or the register's products (F9, F11: 1 for each product). Here: the two are not the same count, and not within any bound of each other.
`pairs`: x is turned by a1, then b1, then a2, then b2, and so on: all fixed things, so each turn is free (`PaidStep.once`).
1. `inner`: if each a_i is other to b_i, and things of different pairs are silent to each other, then x against what it has become is the sum over the pairs of "a_i or b_i".
   That is the sum of the m products p_i q_i, and a plain question. One comparing, and no turn by x at all.
2. `in_place`: if x may not be copied, one turn by x of a fixed c gives a thing that carries x. Against it, x after the free turns reads p_c times that same sum, and a plain question.
3. `two_products`: for m = 2 the sum p1 q1 + p2 q2 is not one product and a plain question. (For every m it needs m products: Mirwald and Schnorr, 1992; here only m = 2.)
4. And one product is one turn by x (`PaidStep.paid`). So the count of products is never lower, and can be as high as half the answers read.
-/
import PaidStep
namespace ManyProducts
open WhatComesOut
variable {U : Type} {E : U → U → Bool}
/-- x turned by the first of each pair, then by the second, pair after pair -/
noncomputable def pairs (F : Frame E) : List (U × U) → U → U
  | [], w => w
  | p :: l, w => pairs F l (turn F p.2 (turn F p.1 w))
/-- what one pair adds to w's answer to z -/
def g (E : U → U → Bool) (p : U × U) (w z : U) : Bool := xor (E p.1 w && E p.1 z) (xor (E p.2 w) (E p.1 w) && E p.2 z)
def gs (E : U → U → Bool) : List (U × U) → U → U → Bool | [], _, _ => false | p :: l, w, z => xor (g E p w z) (gs E l w z)
/-- the sum over the pairs of "a or b" -/
def ors (E : U → U → Bool) : List (U × U) → U → Bool | [], _ => false | p :: l, x => xor (E p.1 x || E p.2 x) (ors E l x)
/-- two pairs: all four things of the one silent to those of the other -/
def Apart (E : U → U → Bool) (p q : U × U) : Prop := E p.1 q.1 = false ∧ E p.1 q.2 = false ∧ E p.2 q.1 = false ∧ E p.2 q.2 = false
theorem one_pair (F : Frame E) {a b : U} (ab : E a b = true) (w z : U) : E (turn F b (turn F a w)) z = xor (E w z) (g E (a, b) w z) := by
  rw [turn_is F b (turn F a w) z, turn_is F a w z, F.sym b (turn F a w), turn_is F a w b, ab, F.sym w b]
  show _ = xor (E w z) (xor (E a w && E a z) (xor (E b w) (E a w) && E b z))
  cases E w z <;> cases E a w <;> cases E a z <;> cases E b w <;> cases E b z <;> rfl
theorem gs_same (l : List (U × U)) (w w' z : U) (h : ∀ q ∈ l, E q.1 w' = E q.1 w ∧ E q.2 w' = E q.2 w) : gs E l w' z = gs E l w z := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    show xor (g E q w' z) (gs E l w' z) = xor (g E q w z) (gs E l w z)
    obtain ⟨h1, h2⟩ := h q (List.mem_cons_self q l)
    rw [ih fun r m => h r (List.mem_cons_of_mem q m)]; unfold g; rw [h1, h2]
theorem pairs_is (F : Frame E) (l : List (U × U)) (o : ∀ p ∈ l, E p.1 p.2 = true) (s : l.Pairwise (Apart E)) (w z : U) : E (pairs F l w) z = xor (E w z) (gs E l w z) := by
  induction l generalizing w with
  | nil => show E w z = xor (E w z) false; cases E w z <;> rfl
  | cons p l ih =>
    cases s with | cons s1 s2 =>
    show E (pairs F l (turn F p.2 (turn F p.1 w))) z = xor (E w z) (xor (g E p w z) (gs E l w z))
    have op := o p (List.mem_cons_self p l)
    rw [ih (fun r m => o r (List.mem_cons_of_mem p m)) s2, one_pair F op]
    have keep : ∀ q ∈ l, E q.1 (turn F p.2 (turn F p.1 w)) = E q.1 w ∧ E q.2 (turn F p.2 (turn F p.1 w)) = E q.2 w := by
      intro q m; obtain ⟨k1, k2, k3, k4⟩ := s1 q m
      refine ⟨?_, ?_⟩
      · rw [F.sym q.1, one_pair F op, F.sym w q.1]; unfold g; rw [k1, k3]; cases E q.1 w <;> cases E p.1 w <;> cases E p.2 w <;> rfl
      · rw [F.sym q.2, one_pair F op, F.sym w q.2]; unfold g; rw [k2, k4]; cases E q.2 w <;> cases E p.1 w <;> cases E p.2 w <;> rfl
    rw [gs_same l w _ z keep]; cases E w z <;> cases g E (p.1, p.2) w z <;> cases gs E l w z <;> rfl
theorem gs_self (l : List (U × U)) (x : U) : gs E l x x = ors E l x := by
  induction l with
  | nil => rfl
  | cons p l ih => show xor (g E p x x) _ = xor _ _; rw [ih]; unfold g; cases E p.1 x <;> cases E p.2 x <;> rfl
/-- **One comparing reads the sum of m products.** -/
theorem inner (F : Frame E) (l : List (U × U)) (o : ∀ p ∈ l, E p.1 p.2 = true) (s : l.Pairwise (Apart E)) (x : U) : E (pairs F l x) x = ors E l x := by
  rw [pairs_is F l o s, F.self x, gs_self]; cases ors E l x <;> rfl
/-- **Without copying x:** one turn by x, then the same. -/
theorem in_place (F : Frame E) (l : List (U × U)) (o : ∀ p ∈ l, E p.1 p.2 = true) (s : l.Pairwise (Apart E)) (x c : U) :
    E (pairs F l x) (turn F x c) = xor (E (pairs F l x) c) (E x c && ors E l x) := by
  rw [F.sym (pairs F l x) (turn F x c), turn_is F x c, F.sym c, F.sym x (pairs F l x), inner F l o s]
/-! ## For m = 2 the register needs two products -/
def ip2 (x1 x2 x3 x4 : Bool) : Bool := xor (x1 && x2) (x3 && x4)
/-- a plain question of four answers -/
def lin (w1 w2 w3 w4 x1 x2 x3 x4 : Bool) : Bool := xor (xor (w1 && x1) (w2 && x2)) (xor (w3 && x3) (w4 && x4))
theorem shift (c w1 w2 w3 w4 x1 x2 x3 x4 u1 u2 u3 u4 : Bool) :
    xor c (lin w1 w2 w3 w4 (xor x1 u1) (xor x2 u2) (xor x3 u3) (xor x4 u4)) = xor (xor c (lin w1 w2 w3 w4 x1 x2 x3 x4)) (lin w1 w2 w3 w4 u1 u2 u3 u4) := by
  have t : ∀ w x u : Bool, (w && xor x u) = xor (w && x) (w && u) := by decide
  unfold lin; rw [t w1, t w2, t w3, t w4]
  generalize (w1 && x1) = a1; generalize (w2 && x2) = a2; generalize (w3 && x3) = a3; generalize (w4 && x4) = a4
  generalize (w1 && u1) = b1; generalize (w2 && u2) = b2; generalize (w3 && u3) = b3; generalize (w4 && u4) = b4
  cases c <;> cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> rfl
/-- two plain questions are both silent on some direction -/
theorem kernel : ∀ w1 w2 w3 w4 v1 v2 v3 v4 : Bool, ∃ u1 u2 u3 u4 : Bool, (u1 || u2 || u3 || u4) = true ∧ lin w1 w2 w3 w4 u1 u2 u3 u4 = false ∧ lin v1 v2 v3 v4 u1 u2 u3 u4 = false := by decide
/-- the sum of two products changes along every direction by something that is not fixed -/
theorem moves : ∀ u1 u2 u3 u4 : Bool, (u1 || u2 || u3 || u4) = true → ∃ x1 x2 x3 x4 : Bool,
    xor (ip2 (xor x1 u1) (xor x2 u2) (xor x3 u3) (xor x4 u4)) (ip2 x1 x2 x3 x4) ≠ xor (ip2 u1 u2 u3 u4) (ip2 false false false false) := by decide
/-- **p1 q1 + p2 q2 is not one product and a plain question.** -/
theorem two_products : ¬ ∃ c w1 w2 w3 w4 d v1 v2 v3 v4 e t1 t2 t3 t4 : Bool, ∀ x1 x2 x3 x4 : Bool,
    ip2 x1 x2 x3 x4 = xor (xor c (lin w1 w2 w3 w4 x1 x2 x3 x4) && xor d (lin v1 v2 v3 v4 x1 x2 x3 x4)) (xor e (lin t1 t2 t3 t4 x1 x2 x3 x4)) := by
  rintro ⟨c, w1, w2, w3, w4, d, v1, v2, v3, v4, e, t1, t2, t3, t4, h⟩
  obtain ⟨u1, u2, u3, u4, nz, hw, hv⟩ := kernel w1 w2 w3 w4 v1 v2 v3 v4
  obtain ⟨x1, x2, x3, x4, hne⟩ := moves u1 u2 u3 u4 nz
  apply hne
  have h0 := h false false false false
  have hu := h (xor false u1) (xor false u2) (xor false u3) (xor false u4)
  rw [h (xor x1 u1), h x1, shift c, shift d, shift e, hw, hv]
  rw [shift c w1 w2 w3 w4 false false false false, shift d v1 v2 v3 v4 false false false false, shift e t1 t2 t3 t4 false false false false, hw, hv] at hu
  simp only [Bool.false_xor] at hu
  rw [hu, h0]
  generalize xor c (lin w1 w2 w3 w4 x1 x2 x3 x4) = A; generalize xor d (lin v1 v2 v3 v4 x1 x2 x3 x4) = B; generalize lin t1 t2 t3 t4 x1 x2 x3 x4 = L
  generalize xor c (lin w1 w2 w3 w4 false false false false) = A0; generalize xor d (lin v1 v2 v3 v4 false false false false) = B0; generalize lin t1 t2 t3 t4 false false false false = L0
  generalize lin t1 t2 t3 t4 u1 u2 u3 u4 = T
  cases A <;> cases B <;> cases L <;> cases A0 <;> cases B0 <;> cases L0 <;> cases T <;> cases e <;> rfl
#print axioms inner
#print axioms in_place
#print axioms two_products
end ManyProducts
