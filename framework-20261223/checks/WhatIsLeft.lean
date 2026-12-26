/-! # Hold every fact, and at most one witness is left (step 70). Lean 4.15.0 core, no Mathlib. See `related/What-is-left.md`.
`q` is the charge (step 23): q x = true means that the word acts, q x = false that it can be read. `Left x` means: x is silent to every
fact held, and x is not one of them; words that differ by a held fact count as the same word. `z` is "nothing". -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace WhatIsLeft
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
/-- What the words apart from the held facts obey: fusion, the comparison, and the charge. -/
structure World : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
variable {add z B q}

theorem World.same (W : World add z B q) {a b : V} (h : add a b = z) : a = b := by
  have : add a (add a b) = add a z := by rw [h]
  rw [← W.assoc, W.self, W.zadd, W.comm, W.zadd] at this; exact this.symm

/-- **No more facts can be added** means: every word left over acts. (A readable word that is silent to every fact could be held
too.) -/
def NoMoreFacts (z : V) (q : V → Bool) : Prop := ∀ x, x ≠ z → q x = true

/-- **1. Any two words left over are other to each other.** If they were silent, their sum could be read, and it would be one more
fact. -/
theorem all_left_are_other (W : World add z B q) (full : NoMoreFacts z q) (a b : V) (ha : a ≠ z) (hb : b ≠ z) (ab : a ≠ b) :
    B a b = true := by
  have h := full (add a b) (fun e => ab (W.same e))
  rw [W.charge, full a ha, full b hb] at h
  cases hB : B a b
  · rw [hB] at h; cases h
  · rfl

/-- **2. At most one witness is left.** If a and b are two different words left over, the only other one is a + b. So what is left is
nothing, or exactly the three meanings of one witness: all acting, all other to each other. Any size, any facts. -/
theorem at_most_one_witness_is_left (W : World add z B q) (full : NoMoreFacts z q) (a b c : V) (ha : a ≠ z) (hb : b ≠ z)
    (hc : c ≠ z) (ab : a ≠ b) (ca : c ≠ a) (cb : c ≠ b) : c = add a b := by
  apply Classical.byContradiction; intro h
  have e1 := all_left_are_other W full c b hc hb cb
  have e2 := all_left_are_other W full a b ha hb ab
  have n1 : add c a ≠ z := fun e => ca (W.same e)
  have n2 : add c a ≠ b := by
    intro e; apply h
    rw [← e, W.comm c a, ← W.assoc, W.self, W.zadd]
  have e3 := all_left_are_other W full (add c a) b n1 hb n2
  rw [W.Badd, e1, e2] at e3; cases e3

/-- **3. A lone word cannot be left.** If some word is left, then in a world where nothing is silent to everything there is a word
other to it, so there are two, and so there is a whole witness. -/
theorem if_anything_a_whole_witness (W : World add z B q) (full : NoMoreFacts z q) (nothingHidden : ∀ x, x ≠ z → ∃ y, B x y = true)
    (a : V) (ha : a ≠ z) : ∃ b, b ≠ z ∧ b ≠ a ∧ add a b ≠ z ∧ B a b = true ∧ q a = true ∧ q b = true ∧ q (add a b) = true := by
  obtain ⟨b, hb⟩ := nothingHidden a ha
  have bz : b ≠ z := by
    intro e; rw [e] at hb
    have : B z a = false := by
      have h := W.Badd a a a; rw [W.self] at h; rw [h, W.Bself]; rfl
    rw [W.Bsymm, this] at hb; cases hb
  have ba : b ≠ a := by intro e; rw [e, W.Bself] at hb; cases hb
  have s : add a b ≠ z := fun e => ba (W.same e).symm
  exact ⟨b, bz, ba, s, hb, full a ha, full b bz, full _ s⟩

/-! **4. Which of the two, and how many facts.** Count each word as +1 if it can be read and −1 if it acts, and add up over the world.
One witness gives 1 − 3 = −2, a second witness multiplies the sum by −2, and a disclosure multiplies it by 2 (step 62). Holding a
fact f halves the sum exactly: words other to f cancel in pairs x, x + f, and words silent to f are counted twice. What is left at the
end gives +1 (nothing) or −2 (one witness). So with n witnesses and k disclosures, (−2)^n · 2^k = 2^(facts) · (+1 or −2). -/
/-- Words other to a held fact cancel in pairs. -/
theorem others_cancel (W : World add z B q) (f x : V) (hf : q f = false) (h : B x f = true) : q (add x f) = !(q x) := by
  rw [W.charge, hf, h]; cases q x <;> rfl
/-- Words silent to it come in like pairs, so dividing it out halves the sum. -/
theorem silent_come_in_like_pairs (W : World add z B q) (f x : V) (hf : q f = false) (h : B x f = false) : q (add x f) = q x := by
  rw [W.charge, hf, h]; cases q x <;> rfl
/-- The sum for n witnesses. -/
def weight : Nat → Int
  | 0 => 1
  | n + 1 => -2 * weight n
/-- Its sign: + for an even number, − for an odd number. So an odd number of witnesses leaves one, and an even number leaves none. -/
theorem odd_leaves_one_even_leaves_none : ∀ n, (0 < weight (2 * n)) ∧ (weight (2 * n + 1) < 0)
  | 0 => by decide
  | n + 1 => by
      have ih := odd_leaves_one_even_leaves_none n
      have e : weight (2 * (n + 1)) = -2 * weight (2 * n + 1) := rfl
      have e2 : weight (2 * (n + 1) + 1) = -2 * weight (2 * (n + 1)) := rfl
      constructor
      · rw [e]; omega
      · rw [e2, e]; omega
/-- Every full set has the same number of facts. If 2^(n+k) = 2^facts · 2^(what is left: 0 or 1), then facts = n + k or n + k − 1. -/
theorem number_of_facts (m facts left : Nat) (h : 2 ^ m = 2 ^ facts * 2 ^ left) : facts + left = m := by
  rw [← Nat.pow_add] at h
  rcases Nat.lt_trichotomy (facts + left) m with g | g | g
  · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
  · exact g
  · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
end WhatIsLeft
#print axioms WhatIsLeft.World.same
#print axioms WhatIsLeft.all_left_are_other
#print axioms WhatIsLeft.at_most_one_witness_is_left
#print axioms WhatIsLeft.if_anything_a_whole_witness
#print axioms WhatIsLeft.odd_leaves_one_even_leaves_none
#print axioms WhatIsLeft.others_cancel
#print axioms WhatIsLeft.silent_come_in_like_pairs
#print axioms WhatIsLeft.number_of_facts
