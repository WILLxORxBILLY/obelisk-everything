import Mathlib
/-! # Bell's number in the register. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
G = signed words, any group of them; s = the sign. Two words are other when their order leaves the sign: g h = s (h g). Any start, any number of planes, no lists of cases. -/
namespace Bell
variable {G : Type*} [Group G] {s : G} {E : G → ℤ}
/-- A record gives each word a reading: +1 or -1 if the word is kept, and 0 if it is not (step 64). Kept words are silent to each other, and their readings multiply. -/
structure Record (s : G) (E : G → ℤ) : Prop where
  three : ∀ g, E g = 0 ∨ E g = 1 ∨ E g = -1
  sign : ∀ g, E (s * g) = - E g
  silent : ∀ g h, E g ≠ 0 → E h ≠ 0 → g * h = h * g
  prod : ∀ g h, E g ≠ 0 → E h ≠ 0 → E (g * h) = E g * E h
/-- two words that are other are never both kept -/
theorem not_both (r : Record s E) (g h : G) (o : g * h = s * (h * g)) : E g = 0 ∨ E h = 0 := by
  by_contra k; push_neg at k
  have c := r.silent g h k.1 k.2
  have p := r.prod g h k.1 k.2
  have q := r.sign (h * g)
  rw [← o, ← c] at q
  have : E g * E h ≠ 0 := mul_ne_zero k.1 k.2
  rw [p] at q; omega
theorem mix (a a' b b' : G) (h : b * a' = a' * b) : (a * b) * (a' * b') = (a * a') * (b * b') := by
  rw [mul_assoc, ← mul_assoc b, h, mul_assoc a', ← mul_assoc a]
/-- if b and b' are silent, then three kept products keep the fourth -/
theorem fourth (r : Record s E) (a a' b b' : G) (hb : b * b' = b' * b) (a2 : a * a = 1) (b2 : b * b = 1) (c1 : b * a = a * b) (c2 : b * a' = a' * b) (c3 : b' * a' = a' * b')
    (h1 : E (a * b) ≠ 0) (h2 : E (a * b') ≠ 0) (h3 : E (a' * b) ≠ 0) : E (a' * b') = E (a * b) * (E (a * b') * E (a' * b)) := by
  have e : a' * b' = (a * b) * ((a * b') * (a' * b)) := by
    rw [mix a a' b' b c3, mix a (a * a') b (b' * b) (by rw [← mul_assoc, c1, mul_assoc, c2, ← mul_assoc]), ← mul_assoc a a, a2, one_mul, ← mul_assoc b b', hb, mul_assoc, b2, mul_one]
  have p := r.prod _ _ h2 h3
  rw [e, r.prod _ _ h1 (by rw [p]; exact mul_ne_zero h2 h3), p]
/-- **1. With words alone, Bell's number is at most 2.** a, a' belong to one side and b, b' to the other, so each a is silent to each b. On each side the two words are silent or other. For every record, in every start. -/
theorem words_give_two (r : Record s E) (a a' b b' : G) (a2 : a * a = 1) (a2' : a' * a' = 1) (b2 : b * b = 1) (b2' : b' * b' = 1)
    (c1 : b * a = a * b) (c2 : b * a' = a' * b) (c3 : b' * a' = a' * b') (c4 : b' * a = a * b') (cs : ∀ g, s * g = g * s)
    (ha : a * a' = a' * a ∨ a * a' = s * (a' * a)) (hb : b * b' = b' * b ∨ b * b' = s * (b' * b)) :
    -2 ≤ E (a * b) + E (a * b') + E (a' * b) - E (a' * b') ∧ E (a * b) + E (a * b') + E (a' * b) - E (a' * b') ≤ 2 := by
  have t1 := r.three (a * b); have t2 := r.three (a * b'); have t3 := r.three (a' * b); have t4 := r.three (a' * b')
  -- a and a' other: the two products with one b are other
  have A : ∀ x, x * a = a * x → x * a' = a' * x → a * a' = s * (a' * a) → E (a * x) = 0 ∨ E (a' * x) = 0 := fun x h1 h2 h => by
    refine not_both r _ _ ?_; rw [mix a a' x x h2, mix a' a x x h1, h, mul_assoc]
  have Bb : ∀ x, b * x = x * b → b' * x = x * b' → b * b' = s * (b' * b) → E (x * b) = 0 ∨ E (x * b') = 0 := fun x h1 h2 h => by
    refine not_both r _ _ ?_; rw [mix x x b b' h1, mix x x b' b h2, h, ← mul_assoc, ← cs, mul_assoc]
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · have f1 := fourth r a a' b b' hb a2 b2 c1 c2 c3
    have f2 := fourth r a a' b' b hb.symm a2 b2' c4 c3 c2
    have f3 := fourth r a' a b b' hb a2' b2 c2 c1 c4
    have f4 := fourth r a' a b' b hb.symm a2' b2' c3 c4 c1
    rcases t1 with t1 | t1 | t1 <;> rcases t2 with t2 | t2 | t2 <;> rcases t3 with t3 | t3 | t3 <;> rcases t4 with t4 | t4 | t4 <;>
      (rw [t1, t2, t3, t4]; first | (constructor <;> norm_num; done) | (exfalso; simp [t1, t2, t3, t4] at f1 f2 f3 f4))
  · have x1 := Bb a c1 c4 hb; have x2 := Bb a' c2 c3 hb
    omega
  · have x1 := A b c1 c2 ha; have x2 := A b' c4 c3 ha
    omega
  · have x1 := Bb a c1 c4 hb; have x2 := Bb a' c2 c3 hb
    omega
/-- **2. Pooling does not help.** A pool of records, with weights that are not below 0 and add up to 1, stays at most 2. -/
theorem pools_give_two {ι : Type*} (I : Finset ι) (w S : ι → ℚ) (pos : ∀ i ∈ I, 0 ≤ w i) (one : ∑ i ∈ I, w i = 1) (h : ∀ i ∈ I, -2 ≤ S i ∧ S i ≤ 2) :
    -2 ≤ ∑ i ∈ I, w i * S i ∧ ∑ i ∈ I, w i * S i ≤ 2 := by
  constructor
  · calc (-2 : ℚ) = ∑ i ∈ I, w i * (-2) := by rw [← Finset.sum_mul, one]; norm_num
      _ ≤ _ := Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (h i hi).1 (pos i hi)
  · calc _ ≤ ∑ i ∈ I, w i * 2 := Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (h i hi).2 (pos i hi)
      _ = 2 := by rw [← Finset.sum_mul, one]; norm_num
/-- a port (u, v) as a direction, in the letters z and x of step 9 -/
def z (u v : ℤ) : ℚ := ((u ^ 2 - v ^ 2 : ℤ) : ℚ) / ((u ^ 2 + v ^ 2 : ℤ) : ℚ)
def x (u v : ℤ) : ℚ := ((2 * u * v : ℤ) : ℚ) / ((u ^ 2 + v ^ 2 : ℤ) : ℚ)
/-- what two ports, one on each side, read together on the record that keeps z z and x x -/
def both (p r : ℤ × ℤ) : ℚ := z p.1 p.2 * z r.1 r.2 + x p.1 p.2 * x r.1 r.2
def bell (a a' b b' : ℤ × ℤ) : ℚ := both a b + both a b' + both a' b - both a' b'
/-- **3. The first port beyond the words gives 14/5.** The words are the ports (1,0), (0,1), (1,1), (1,-1). The port (2,1) and its mirror (2,-1) go past 2. -/
theorem first_port : bell (1, 0) (1, 1) (2, 1) (2, -1) = 3 / 5 + 3 / 5 + 4 / 5 + 4 / 5 ∧ (3 / 5 + 3 / 5 + 4 / 5 + 4 / 5 : ℚ) = 14 / 5 := by
  constructor <;> norm_num [bell, both, z, x]
/-- **4. With whole-number ports Bell's number stays below the root of 8.** S * S < 8 for all ports. -/
theorem ports_stay_below (a1 a2 b1 b2 c1 c2 d1 d2 : ℚ) (ha : a1 ^ 2 + a2 ^ 2 = 1) (hb : b1 ^ 2 + b2 ^ 2 = 1) (hc : c1 ^ 2 + c2 ^ 2 = 1) (hd : d1 ^ 2 + d2 ^ 2 = 1) :
    ((a1 * c1 + a2 * c2) + (a1 * d1 + a2 * d2) + (b1 * c1 + b2 * c2) - (b1 * d1 + b2 * d2)) ^ 2 < 8 := by
  set S := (a1 * c1 + a2 * c2) + (a1 * d1 + a2 * d2) + (b1 * c1 + b2 * c2) - (b1 * d1 + b2 * d2) with hS
  have le : S ^ 2 ≤ 8 := by
    have key : 8 - S ^ 2 = (a1 * (c2 + d2) - a2 * (c1 + d1)) ^ 2 + (a1 * (c1 - d1) - b1 * (c1 + d1)) ^ 2 + (a1 * (c2 - d2) - b2 * (c1 + d1)) ^ 2 + (a2 * (c1 - d1) - b1 * (c2 + d2)) ^ 2 + (a2 * (c2 - d2) - b2 * (c2 + d2)) ^ 2 + (b1 * (c2 - d2) - b2 * (c1 - d1)) ^ 2 := by
      have e : (8 : ℚ) = ((a1 ^ 2 + a2 ^ 2) + (b1 ^ 2 + b2 ^ 2)) * (2 * (c1 ^ 2 + c2 ^ 2) + 2 * (d1 ^ 2 + d2 ^ 2)) := by rw [ha, hb, hc, hd]; norm_num
      rw [e, hS]; ring
    have := key; nlinarith [sq_nonneg (a1 * (c2 + d2) - a2 * (c1 + d1)), sq_nonneg (a1 * (c1 - d1) - b1 * (c1 + d1)), sq_nonneg (a1 * (c2 - d2) - b2 * (c1 + d1)), sq_nonneg (a2 * (c1 - d1) - b1 * (c2 + d2)), sq_nonneg (a2 * (c2 - d2) - b2 * (c2 + d2)), sq_nonneg (b1 * (c2 - d2) - b2 * (c1 - d1))]
  refine lt_of_le_of_ne le fun h => ?_
  have h2 : (S / 2) ^ 2 = 2 := by rw [div_pow, h]; norm_num
  have h3 : ((S / 2 : ℚ) : ℝ) ^ 2 = 2 := by exact_mod_cast h2
  have irr := irrational_sqrt_two
  apply irr
  rcases le_total 0 ((S / 2 : ℚ) : ℝ) with p | p
  · exact ⟨S / 2, by rw [← h3, Real.sqrt_sq p]⟩
  · have e : Real.sqrt 2 = -((S / 2 : ℚ) : ℝ) := by rw [← h3, Real.sqrt_sq_eq_abs, abs_of_nonpos p]
    exact ⟨-(S / 2), by rw [e]; exact Rat.cast_neg _⟩
/-- each port is such a direction -/
theorem port_is_a_direction (u v : ℤ) (h : u ^ 2 + v ^ 2 ≠ 0) : z u v ^ 2 + x u v ^ 2 = 1 := by
  have : ((u ^ 2 + v ^ 2 : ℤ) : ℚ) ≠ 0 := by exact_mod_cast h
  unfold z x; rw [div_pow, div_pow, ← add_div, div_eq_one_iff_eq (pow_ne_zero 2 this)]; push_cast; ring
end Bell
#print axioms Bell.words_give_two
#print axioms Bell.pools_give_two
#print axioms Bell.first_port
#print axioms Bell.ports_stay_below
#print axioms Bell.port_is_a_direction
