/-
CostOfSource.lean -- a cost is a cost on a source. Lean 4.15.0 core only. No `sorry`. Imports ManyProducts.
Agent-written, Dec 31, 2026 (Maldacena session). Step 224, for Billy's point 2: one source, one set of continuations, one bill.
1. `one_pair_free`: on the three things one pair makes (step 1's source), every yes-or-no function of a thing is a plain question and a constant. Nothing is paid, by either bill.
2. `planar_reads`, `planar_free`: let x be in the plane of one of the pairs (other to one of its two things) and silent to all the other pairs. Then 220's comparing reads yes, and the sum of the products is a plain question and a constant. So on the world that m pairs alone make, nothing is paid.
3. `connected_needs_two`: on the fifteen sets of answers other than "all no", p1 q1 + p2 q2 is not one product and a plain question. That is the world two pairs and one link make (scan).
-/
import ManyProducts
namespace CostOfSource
open WhatComesOut ManyProducts
variable {U : Type} {E : U → U → Bool}
theorem patterns : ∀ ga gb gc : Bool, ∃ k w1 w2 : Bool, xor k (xor (w1 && false) (w2 && true)) = ga ∧ xor k (xor (w1 && true) (w2 && false)) = gb ∧ xor k (xor (w1 && true) (w2 && true)) = gc := by decide
/-- **One pair: nothing to pay.** -/
theorem one_pair_free (F : Frame E) {a b c : U} (ab : E a b = true) (h : Sum E a b c) (g : U → Bool) :
    ∃ k w1 w2 : Bool, ∀ t, (t = a ∨ t = b ∨ t = c) → g t = xor k (xor (w1 && E a t) (w2 && E b t)) := by
  obtain ⟨⟨aa, _⟩, ⟨ba, bb⟩, ⟨ca, cb⟩⟩ := three_replies F ab h
  obtain ⟨k, w1, w2, h1, h2, h3⟩ := patterns (g a) (g b) (g c)
  refine ⟨k, w1, w2, fun t ht => ?_⟩
  rcases ht with rfl | rfl | rfl
  · rw [aa, ba]; exact h1.symm
  · rw [ab, bb]; exact h2.symm
  · rw [F.sym a t, ca, F.sym b t, cb]; exact h3.symm
/-- the sum of the products, and the plain sum of the answers -/
def prods (E : U → U → Bool) : List (U × U) → U → Bool | [], _ => false | p :: l, x => xor (E p.1 x && E p.2 x) (prods E l x)
def plains (E : U → U → Bool) : List (U × U) → U → Bool | [], _ => false | p :: l, x => xor (xor (E p.1 x) (E p.2 x)) (plains E l x)
theorem split (l : List (U × U)) (x : U) : prods E l x = xor (ors E l x) (plains E l x) := by
  induction l with
  | nil => rfl
  | cons p l ih => show xor _ (prods E l x) = xor (xor _ (ors E l x)) (xor _ (plains E l x)); rw [ih]; cases E p.1 x <;> cases E p.2 x <;> cases ors E l x <;> cases plains E l x <;> rfl
/-- x is silent to both things of every pair -/
def Silent (E : U → U → Bool) (l : List (U × U)) (x : U) : Prop := ∀ p ∈ l, E p.1 x = false ∧ E p.2 x = false
theorem ors_silent (l : List (U × U)) (x : U) (h : Silent E l x) : ors E l x = false := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    obtain ⟨h1, h2⟩ := h p (List.mem_cons_self p l)
    show xor (E p.1 x || E p.2 x) (ors E l x) = false; rw [h1, h2, ih fun q m => h q (List.mem_cons_of_mem p m)]; rfl
theorem ors_append (l1 l2 : List (U × U)) (x : U) : ors E (l1 ++ l2) x = xor (ors E l1 x) (ors E l2 x) := by
  induction l1 with
  | nil => show ors E l2 x = xor false (ors E l2 x); cases ors E l2 x <;> rfl
  | cons p l ih => show xor _ (ors E (l ++ l2) x) = xor (xor _ (ors E l x)) _; rw [ih]; cases (E p.1 x || E p.2 x) <;> cases ors E l x <;> cases ors E l2 x <;> rfl
theorem planar (l1 l2 : List (U × U)) (a b x : U) (s1 : Silent E l1 x) (s2 : Silent E l2 x) (h : (E a x || E b x) = true) : ors E (l1 ++ (a, b) :: l2) x = true := by
  rw [ors_append, ors_silent l1 x s1]; show xor false (xor (E a x || E b x) (ors E l2 x)) = true; rw [h, ors_silent l2 x s2]; rfl
/-- **On the world of the pairs alone, 220's comparing reads yes.** -/
theorem planar_reads (F : Frame E) (l1 l2 : List (U × U)) (a b x : U) (o : ∀ p ∈ l1 ++ (a, b) :: l2, E p.1 p.2 = true) (s : (l1 ++ (a, b) :: l2).Pairwise (Apart E))
    (s1 : Silent E l1 x) (s2 : Silent E l2 x) (h : (E a x || E b x) = true) : E (pairs F (l1 ++ (a, b) :: l2) x) x = true := by
  rw [inner F _ o s]; exact planar l1 l2 a b x s1 s2 h
/-- **And there the sum of the products is a plain question and a constant.** -/
theorem planar_free (l1 l2 : List (U × U)) (a b x : U) (s1 : Silent E l1 x) (s2 : Silent E l2 x) (h : (E a x || E b x) = true) :
    prods E (l1 ++ (a, b) :: l2) x = xor true (plains E (l1 ++ (a, b) :: l2) x) := by
  rw [split, planar l1 l2 a b x s1 s2 h]
/-! ## Two pairs and one link: every set of answers but "all no" -/
def nz (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem moves' : ∀ u1 u2 u3 u4 : Bool, nz u1 u2 u3 u4 = true → ∃ x1 x2 x3 x4 y1 y2 y3 y4 : Bool,
    nz x1 x2 x3 x4 = true ∧ nz (xor x1 u1) (xor x2 u2) (xor x3 u3) (xor x4 u4) = true ∧ nz y1 y2 y3 y4 = true ∧ nz (xor y1 u1) (xor y2 u2) (xor y3 u3) (xor y4 u4) = true ∧
    xor (ip2 (xor x1 u1) (xor x2 u2) (xor x3 u3) (xor x4 u4)) (ip2 x1 x2 x3 x4) ≠ xor (ip2 (xor y1 u1) (xor y2 u2) (xor y3 u3) (xor y4 u4)) (ip2 y1 y2 y3 y4) := by decide
/-- **There p1 q1 + p2 q2 needs two products.** -/
theorem connected_needs_two : ¬ ∃ c w1 w2 w3 w4 d v1 v2 v3 v4 e t1 t2 t3 t4 : Bool, ∀ x1 x2 x3 x4 : Bool, nz x1 x2 x3 x4 = true →
    ip2 x1 x2 x3 x4 = xor (xor c (lin w1 w2 w3 w4 x1 x2 x3 x4) && xor d (lin v1 v2 v3 v4 x1 x2 x3 x4)) (xor e (lin t1 t2 t3 t4 x1 x2 x3 x4)) := by
  rintro ⟨c, w1, w2, w3, w4, d, v1, v2, v3, v4, e, t1, t2, t3, t4, h⟩
  obtain ⟨u1, u2, u3, u4, nzu, hw, hv⟩ := kernel w1 w2 w3 w4 v1 v2 v3 v4
  obtain ⟨x1, x2, x3, x4, y1, y2, y3, y4, hx, hxu, hy, hyu, hne⟩ := moves' u1 u2 u3 u4 nzu
  apply hne
  rw [h _ _ _ _ hxu, h _ _ _ _ hx, h _ _ _ _ hyu, h _ _ _ _ hy,
    shift c w1 w2 w3 w4 x1 x2 x3 x4 u1 u2 u3 u4, shift d v1 v2 v3 v4 x1 x2 x3 x4 u1 u2 u3 u4, shift e t1 t2 t3 t4 x1 x2 x3 x4 u1 u2 u3 u4,
    shift c w1 w2 w3 w4 y1 y2 y3 y4 u1 u2 u3 u4, shift d v1 v2 v3 v4 y1 y2 y3 y4 u1 u2 u3 u4, shift e t1 t2 t3 t4 y1 y2 y3 y4 u1 u2 u3 u4, hw, hv]
  simp only [Bool.xor_false]
  generalize xor c (lin w1 w2 w3 w4 x1 x2 x3 x4) = A; generalize xor d (lin v1 v2 v3 v4 x1 x2 x3 x4) = B; generalize xor e (lin t1 t2 t3 t4 x1 x2 x3 x4) = L
  generalize xor c (lin w1 w2 w3 w4 y1 y2 y3 y4) = A'; generalize xor d (lin v1 v2 v3 v4 y1 y2 y3 y4) = B'; generalize xor e (lin t1 t2 t3 t4 y1 y2 y3 y4) = L'
  generalize lin t1 t2 t3 t4 u1 u2 u3 u4 = T
  cases A <;> cases B <;> cases L <;> cases A' <;> cases B' <;> cases L' <;> cases T <;> rfl
#print axioms one_pair_free
#print axioms planar_reads
#print axioms planar_free
#print axioms connected_needs_two
end CostOfSource
