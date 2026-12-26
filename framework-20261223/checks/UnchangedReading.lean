/-! # A reading that no turn changes, and turns that leave each other alone (step 64). Lean 4.15.0 core, no Mathlib.
Words multiply by `mul`; `e` is the central order sign (step 26a). A reading gives a whole number to each word and changes sign with it. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace UnchangedReading
section Reading
variable {G : Type} (f : G → Int) (neg : G → G)

/-- **1. The trace rule.** A turn done twice sends w to −w (step 26c). So a reading that this turn cannot change is 0 on w: as
many +1 as −1. This holds for every word that some actor is other to. -/
theorem unchanged_reading_is_zero (hneg : ∀ w, f (neg w) = - f w) (U : G → G) (w : G) (twice : U (U w) = neg w)
    (unchanged : ∀ x, f (U x) = f x) : f w = 0 := by
  have h : f (neg w) = f w := by rw [← twice, unchanged, unchanged]
  rw [hneg] at h; omega
/-- With p times +1 and m times −1, a reading of 0 says p = m. -/
theorem plus_and_minus_are_equal (p m : Int) (h : p - m = 0) : p = m := by omega

end Reading

/-! ## 3. There is always a turn that does it, once one charged item J is kept. `q` is the charge (steps 23, 61). -/
section Actors
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (q : V → Bool)
/-- Let m be silent to J and to the kept set, and other to w. Then m or m + J is charged, and is still silent to the kept set and other to w.
If w is other to J, J itself does it. So every word outside the span of what is kept reads 0. -/
theorem an_actor_exists (J m w : V) (kept : V → Prop) (hJ : q J = true) (Jk : ∀ s, kept s → B J s = false)
    (mk : ∀ s, kept s → B m s = false) (mJ : B m J = false) (mw : B m w = true)
    (Badd : ∀ x y c, B (add x y) c = xor (B x c) (B y c)) (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) :
    ∃ a, q a = true ∧ B a w = true ∧ ∀ s, kept s → B a s = false := by
  cases hw : B J w
  · cases hm : q m
    · refine ⟨add m J, ?_, ?_, fun s hs => ?_⟩
      · rw [hq, hm, hJ, mJ]; rfl
      · rw [Badd, mw, hw]; rfl
      · rw [Badd, mk s hs, Jk s hs]; rfl
    · exact ⟨m, hm, mw, mk⟩
  · exact ⟨J, hJ, hw, Jk⟩

/-- **4. Noether's theorem is F2.** Let x and y be silent to J. The actor paired with x is x + J, and with y it is y + J. The
first leaves y alone exactly when the second leaves x alone, because otherness is reciprocal. -/
theorem leaving_alone_is_reciprocal (J x y : V) (Bsymm : ∀ a b, B a b = B b a) (Badd : ∀ a b c, B (add a b) c = xor (B a c) (B b c))
    (hx : B x J = false) (hy : B y J = false) : B (add x J) y = B (add y J) x := by
  rw [Badd, Badd, Bsymm J y, Bsymm J x, hx, hy, Bsymm x y]
/-- And the actor paired with x leaves x itself alone: what drives a change is what the change keeps. -/
theorem the_turn_leaves_it_alone (J x : V) (Bself : ∀ a, B a a = false) (Bsymm : ∀ a b, B a b = B b a)
    (Badd : ∀ a b c, B (add a b) c = xor (B a c) (B b c)) (hx : B x J = false) : B (add x J) x = false := by
  rw [Badd, Bself, Bsymm J x, hx]; rfl
end Actors

/-! ## 4. As many independent silent differences as disclosures. -/
section Members
variable {V : Type} (B : V → V → Bool)
/-- Let the difference r i of the i-th disclosure be silent to every item before it (`trace_minus_meaning`), and let r j lie before disclosure i
whenever j < i. Then the differences are silent to each other. So k disclosures give at least k independent members of a silent set. -/
theorem disclosed_differences_are_silent (r : Nat → V) (before : Nat → V → Prop) (Bsymm : ∀ a b, B a b = B b a)
    (Bself : ∀ a, B a a = false) (silent : ∀ i v, before i v → B (r i) v = false) (inside : ∀ i j, j < i → before i (r j)) :
    ∀ i j, B (r i) (r j) = false := by
  intro i j
  rcases Nat.lt_trichotomy i j with h | h | h
  · rw [Bsymm]; exact silent j _ (inside j i h)
  · subst h; exact Bself _
  · exact silent i _ (inside i j h)
/-- No more than k. k + 1 independent members would span L = 2^(k+1) uncharged words, and every other block of L words is half charged. So
charged words would be fewer than uncharged ones by L. But charged words always lead (`charged_always_lead`). c and d count charged and
uncharged. -/
theorem no_more_members_than_disclosures (c d L b : Nat) (pos : 0 < L) (hc : 2 * c = b * L) (hd : 2 * d = 2 * L + b * L)
    (lead : d < c) : False := by omega
end Members

/-! ## 5. No separate sign reference on a pair that fires: a charged word squares to the sign. -/
/-- Let the turn by t send x to t·x and keep the square of x, where x and t are other. Then t·t = e. So both start words of a
pair that fires square to the sign, and so does their product (step 61): the quaternion case, not the dihedral one. -/
theorem charged_word_squares_to_the_sign {G : Type} (mul : G → G → G) (one e : G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one_mul : ∀ a, mul one a = a) (ec : ∀ g, mul e g = mul g e)
    (ee : mul e e = one) (cancel : ∀ a b g, mul a g = mul b g → a = b) (t x : G) (other : mul x t = mul e (mul t x))
    (keeps : mul (mul t x) (mul t x) = mul x x) : mul t t = e := by
  have h : mul (mul t x) (mul t x) = mul (mul e (mul t t)) (mul x x) := by
    calc mul (mul t x) (mul t x) = mul t (mul (mul x t) x) := by simp only [assoc]
      _ = mul t (mul (mul e (mul t x)) x) := by rw [other]
      _ = mul (mul t e) (mul t (mul x x)) := by simp only [assoc]
      _ = mul (mul e t) (mul t (mul x x)) := by rw [ec t]
      _ = mul (mul e (mul t t)) (mul x x) := by simp only [assoc]
  rw [keeps] at h
  have h1 : mul e (mul t t) = one := (cancel _ _ (mul x x) (by rw [one_mul]; exact h)).symm
  calc mul t t = mul (mul e e) (mul t t) := by rw [ee, one_mul]
    _ = mul e (mul e (mul t t)) := by rw [assoc]
    _ = e := by rw [h1, ec, one_mul]
end UnchangedReading
#print axioms UnchangedReading.unchanged_reading_is_zero
#print axioms UnchangedReading.plus_and_minus_are_equal
#print axioms UnchangedReading.an_actor_exists
#print axioms UnchangedReading.leaving_alone_is_reciprocal
#print axioms UnchangedReading.the_turn_leaves_it_alone
#print axioms UnchangedReading.charged_word_squares_to_the_sign
#print axioms UnchangedReading.disclosed_differences_are_silent
#print axioms UnchangedReading.no_more_members_than_disclosures
