/-! # Ports, pooled replies and the count of "other" (steps 78, 80, 82). Lean 4.15.0 core, no Mathlib.
Everything here is built from three things the sources already have:
* a port is a direction (u, v), not (0, 0); two ports coincide when their bracket is 0 (`.obl` word 02, `DICTIONARY.md`);
* a pool of replies (a, b) keeps the counts A = Σa², B = Σab, D = Σb² (chain step 9);
* a line acts on ports as harmonic conjugation in its two ports (v6 C8, `THEORY.md`).
No share, no measurement and no physics is assumed. -/
set_option autoImplicit false
namespace Ports
abbrev P := Int × Int
/-- The bracket of two ports. -/
def br (p q : P) : Int := p.1 * q.2 - p.2 * q.1
/-- The port opposite to q: the interior duality J = XZ of v6 moves every port. -/
def J (q : P) : P := (-q.2, q.1)

/-! ## The counts of a pool -/
def cA : List P → Int | [] => 0 | w :: l => w.1 * w.1 + cA l
def cB : List P → Int | [] => 0 | w :: l => w.1 * w.2 + cB l
def cD : List P → Int | [] => 0 | w :: l => w.2 * w.2 + cD l
/-- How much a pool is other to the port q: the squared brackets, added up. Each term is a square, so it is never negative. -/
def other (q : P) : List P → Int | [] => 0 | w :: l => br q w * br q w + other q l

theorem sq_nonneg (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
theorem sq_sub (a b : Int) : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
  have h1 := Int.sub_mul a b (a - b); have h2 := Int.mul_sub a a b; have h3 := Int.mul_sub b a b; have h4 := Int.mul_comm a b; omega
theorem mix (p q r s : Int) : (p * q) * (r * s) = (p * r) * (q * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
theorem mix2 (p q r s : Int) : (p * s) * (q * r) = (p * q) * (r * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]

theorem other_nonneg (q : P) : ∀ l, 0 ≤ other q l
  | [] => Int.le_refl _
  | _ :: l => Int.add_nonneg (sq_nonneg _) (other_nonneg q l)

theorem one (q w : P) : br q w * br q w = (q.1 * q.1) * (w.2 * w.2) - 2 * ((q.1 * q.2) * (w.1 * w.2)) + (q.2 * q.2) * (w.1 * w.1) := by
  unfold br; rw [sq_sub, mix q.1 w.2 q.1 w.2, mix q.2 w.1 q.2 w.1, mix2 q.1 q.2 w.1 w.2]
/-- **78a. The count reads only the record.** It is a function of the three counts A, B, D: how the replies were pooled does not matter. -/
theorem other_reads_the_record (q : P) : ∀ l, other q l = (q.1 * q.1) * cD l - 2 * ((q.1 * q.2) * cB l) + (q.2 * q.2) * cA l
  | [] => by simp [other, cA, cB, cD]
  | w :: l => by
      simp only [other, cA, cB, cD]; rw [other_reads_the_record q l, one]; simp only [Int.mul_add]; omega
/-- **78b. Other to q and other to its opposite add up to the whole**, (q₁² + q₂²)·(A + D), for every pool. -/
theorem adds_to_the_whole (q : P) (l : List P) : other q l + other (J q) l = (q.1 * q.1 + q.2 * q.2) * (cA l + cD l) := by
  rw [other_reads_the_record, other_reads_the_record]; unfold J
  simp only [Int.neg_mul_neg, Int.neg_mul, Int.mul_neg]
  rw [Int.mul_comm q.2 q.1, Int.add_mul, Int.mul_add, Int.mul_add]; omega
/-- **78c. In the letters of step 9**: with t = A + D, x = 2B, z = A − D for the pool and for the port, twice the count is
t t' − x x' − z z'. -/
theorem in_the_letters_of_step_9 (q : P) (l : List P) :
    2 * other q l = (q.1 * q.1 + q.2 * q.2) * (cA l + cD l) - (2 * (q.1 * q.2)) * (2 * cB l) - (q.1 * q.1 - q.2 * q.2) * (cA l - cD l) := by
  rw [other_reads_the_record]
  have : 2 * (q.1 * q.2) * (2 * cB l) = 4 * ((q.1 * q.2) * cB l) := by rw [Int.mul_assoc, Int.mul_left_comm (q.1 * q.2) 2]; omega
  rw [this]; simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]; omega

/-- **With the kept i** (steps 27 and 62) a port has entries a + bi and c + di. Then the squared size of the bracket gives all four letters:
twice it is t t' − x x' − y y' − z z', with t = |q₁|² + |q₂|², z = |q₁|² − |q₂|², and x + iy twice (q₁ conjugate)·q₂. (Below, x and y are
written without their factor 2, so the products carry a 4.) -/
theorem with_the_kept_i (a b c d e f g h : Int) :
    let re := a * g - b * h - (c * e - d * f); let im := a * h + b * g - (c * f + d * e)
    let t := a * a + b * b + (c * c + d * d); let z := a * a + b * b - (c * c + d * d); let x := a * c + b * d; let y := a * d - b * c
    let t' := e * e + f * f + (g * g + h * h); let z' := e * e + f * f - (g * g + h * h); let x' := e * g + f * h; let y' := e * h - f * g
    2 * (re * re + im * im) = t * t' - 4 * (x * x') - 4 * (y * y') - z * z' := by
  intro re im t z x y t' z' x' y'
  have key : (re * re + im * im) + (re * re + im * im) + (x * x' + x * x' + x * x' + x * x') + (y * y' + y * y' + y * y' + y * y') + z * z' = t * t' := by
    simp only [re, im, t, z, x, y, t', z', x', y', Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    omega
  omega

/-! ## 80. A pool compared with itself -/
/-- Every reply of the pool compared once with every other reply. -/
def selfOther : List P → Int | [] => 0 | w :: l => other w l + selfOther l
/-- **AD − B² is the number of "other" inside the pool.** So the cone of step 9, AD − B² ≥ 0, is not a condition put on records. -/
theorem cone_is_self_comparison : ∀ l, selfOther l = cA l * cD l - cB l * cB l
  | [] => by simp [selfOther, cA, cB, cD]
  | w :: l => by
      simp only [selfOther, cA, cB, cD]; rw [cone_is_self_comparison l, other_reads_the_record]
      have h1 : (w.1 * w.1 + cA l) * (w.2 * w.2 + cD l) = (w.1 * w.1) * (w.2 * w.2) + (w.1 * w.1) * cD l + (cA l * (w.2 * w.2) + cA l * cD l) := by
        rw [Int.add_mul, Int.mul_add, Int.mul_add]
      have h2 : (w.1 * w.2 + cB l) * (w.1 * w.2 + cB l) = (w.1 * w.2) * (w.1 * w.2) + (w.1 * w.2) * cB l + (cB l * (w.1 * w.2) + cB l * cB l) := by
        rw [Int.add_mul, Int.mul_add, Int.mul_add]
      rw [h1, h2, mix w.1 w.2 w.1 w.2, Int.mul_comm (cB l) (w.1 * w.2), Int.mul_comm (cA l) (w.2 * w.2)]; omega
theorem self_nonneg : ∀ l, 0 ≤ selfOther l
  | [] => Int.le_refl _
  | w :: l => Int.add_nonneg (other_nonneg w l) (self_nonneg l)
/-- **No pool has AD − B² below 0.** A list of counts that has is not the record of anything built. -/
theorem no_pool_outside (l : List P) : cB l * cB l ≤ cA l * cD l := by have := self_nonneg l; rw [cone_is_self_comparison] at this; omega
/-- **And every record on or inside the cone is a pool**, up to a common factor: A times (A, B, D) is one reply (A, B) and AD − B² replies (0, 1). -/
def ones : Nat → List P | 0 => [] | n + 1 => (0, 1) :: ones n
theorem ones_counts : ∀ n, cA (ones n) = 0 ∧ cB (ones n) = 0 ∧ cD (ones n) = n
  | 0 => ⟨rfl, rfl, rfl⟩
  | n + 1 => by
      obtain ⟨a, b, d⟩ := ones_counts n
      refine ⟨by simp [ones, cA, a], by simp [ones, cB, b], ?_⟩
      simp only [ones, cD, d]; omega
theorem every_record_is_a_pool (A B D : Int) (h : B * B ≤ A * D) :
    ∃ l, cA l = A * A ∧ cB l = A * B ∧ cD l = A * D := by
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ A * D - B * B by omega)
  obtain ⟨a, b, d⟩ := ones_counts n
  refine ⟨(A, B) :: ones n, by simp [cA, a], by simp [cB, b], ?_⟩
  simp only [cD, d]; omega

/-! ## 82. Ports beyond the words -/
/-- The record of one reply is a word when x = 0 or z = 0. -/
def isWord (p : P) : Prop := p.1 * p.2 = 0 ∨ p.1 * p.1 = p.2 * p.2
instance (p : P) : Decidable (isWord p) := by unfold isWord; infer_instance
/-- The three lines through the three ports (1, 0), (0, 1), (1, 1), acting by harmonic conjugation: α a + β b goes to α a − β b. -/
def lineZ (p : P) : P := (p.1, -p.2)                 -- through (1, 0) and (0, 1)
def lineU (p : P) : P := (p.1, 2 * p.1 - p.2)        -- through (1, 1) and (0, 1)
def lineV (p : P) : P := (2 * p.2 - p.1, p.2)        -- through (1, 1) and (1, 0)
theorem they_are_the_conjugations (α β : Int) :
    lineZ (α * 1 + β * 0, α * 0 + β * 1) = (α * 1 - β * 0, α * 0 - β * 1) ∧ lineU (α * 1 + β * 0, α * 1 + β * 1) = (α * 1 - β * 0, α * 1 - β * 1) ∧
    lineV (α * 1 + β * 1, α * 1 + β * 0) = (α * 1 - β * 1, α * 1 - β * 0) := by
  simp only [lineZ, lineU, lineV, Prod.mk.injEq]; omega
/-- The word lines Z and X only move the four word ports among themselves. -/
def lineX (p : P) : P := (p.2, p.1)                  -- through (1, 1) and (1, −1)
theorem word_lines_keep_words (p : P) (h : isWord p) : isWord (lineZ p) ∧ isWord (lineX p) := by
  unfold isWord lineZ lineX at *; 
  refine ⟨by rw [Int.neg_mul_neg, Int.mul_neg, Int.neg_eq_zero]; exact h, ?_⟩; rcases h with h | h
  · left; rw [Int.mul_comm]; exact h
  · right; exact h.symm
/-- A line that joins a port of X to a port of Z leaves the words at once: (1, 0) goes to (1, 2). -/
theorem out_of_the_words : lineU (1, 0) = (1, 2) ∧ ¬ isWord (1, 2) := by decide
/-- By twos, as in the bare register, (1, 2) and the word (1, 0) are one: the only ports are (1, 0), (0, 1) and (1, 1), F5's three. -/
theorem by_twos (p : P) : (lineU p).1 % 2 = p.1 % 2 ∧ (lineU p).2 % 2 = p.2 % 2 := by
  obtain ⟨a, b⟩ := p; exact ⟨rfl, by simp only [lineU]; omega⟩

inductive Reached : P → Prop
  | start (k : Int) : Reached (k, 0) | start' (k : Int) : Reached (0, k) | both (k : Int) : Reached (k, k)
  | z {p} : Reached p → Reached (lineZ p) | u {p} : Reached p → Reached (lineU p) | v {p} : Reached p → Reached (lineV p)
/-- **Every port is reached from the three, by the three lines.** (k p is the same port as p.) -/
theorem every_port_is_reached : ∀ (n : Nat) (a b : Int), a.natAbs + b.natAbs ≤ n → Reached (a, b)
  | 0, a, b, h => by have ha : a = 0 := by omega
                     have hb : b = 0 := by omega
                     subst ha; subst hb; exact .start 0
  | n + 1, a, b, h => by
      by_cases ha : a = 0
      · subst ha; exact .start' b
      by_cases hb : b = 0
      · subst hb; exact .start a
      by_cases e1 : a = b
      · subst e1; exact .both a
      by_cases e2 : a = -b
      · have r : Reached (lineZ (-b, -b)) := .z (.both (-b))
        have : lineZ (-b, -b) = (a, b) := by simp only [lineZ, e2, Int.neg_neg]
        rw [← this]; exact r
      have invU : ∀ c, lineU (a, c) = (a, 2 * a - c) := fun _ => rfl
      have invV : ∀ c, lineV (c, b) = (2 * b - c, b) := fun _ => rfl
      by_cases big : a.natAbs < b.natAbs
      · by_cases sg : 0 < a * b
        · have hlt : (2 * a - b).natAbs < b.natAbs := by
            rcases Int.lt_or_gt_of_ne ha with s | s
            · have : b < 0 := by
                apply Classical.byContradiction; intro k
                have := Int.mul_nonneg_of_nonpos_of_nonpos (Int.le_of_lt s) (show b ≤ 0 by
                  apply Classical.byContradiction; intro k2
                  have := Int.mul_neg_of_neg_of_pos s (show 0 < b by omega); omega)
                have k3 : 0 < b := by omega
                have := Int.mul_neg_of_neg_of_pos s k3; omega
              omega
            · have : 0 < b := by
                apply Classical.byContradiction; intro k
                have := Int.mul_neg_of_pos_of_neg s (show b < 0 by omega); omega
              omega
          have r := Reached.u (every_port_is_reached n a (2 * a - b) (by omega))
          rw [invU] at r; have : 2 * a - (2 * a - b) = b := by omega
          rwa [this] at r
        · -- opposite signs: use Z first
          have hlt : (2 * a + b).natAbs < b.natAbs := by
            rcases Int.lt_or_gt_of_ne ha with s | s
            · have : 0 < b := by
                apply Classical.byContradiction; intro k
                have := Int.mul_pos_of_neg_of_neg s (show b < 0 by omega); omega
              omega
            · have : b < 0 := by
                apply Classical.byContradiction; intro k
                have := Int.mul_pos s (show 0 < b by omega); omega
              omega
          have r := Reached.z (Reached.u (every_port_is_reached n a (2 * a + b) (by omega)))
          have : lineZ (lineU (a, 2 * a + b)) = (a, b) := by simp only [lineZ, lineU, Prod.mk.injEq, true_and]; omega
          rwa [this] at r
      · by_cases sg : 0 < a * b
        · have hlt : (2 * b - a).natAbs < a.natAbs := by
            rcases Int.lt_or_gt_of_ne hb with s | s
            · have : a < 0 := by
                apply Classical.byContradiction; intro k
                have := Int.mul_neg_of_pos_of_neg (show 0 < a by omega) s; omega
              omega
            · have : 0 < a := by
                apply Classical.byContradiction; intro k
                have := Int.mul_neg_of_neg_of_pos (show a < 0 by omega) s; omega
              omega
          have r := Reached.v (every_port_is_reached n (2 * b - a) b (by omega))
          rw [invV] at r; have : 2 * b - (2 * b - a) = a := by omega
          rwa [this] at r
        · have hlt : (2 * b + a).natAbs < a.natAbs := by
            rcases Int.lt_or_gt_of_ne hb with s | s
            · have : 0 < a := by
                apply Classical.byContradiction; intro k
                have := Int.mul_pos_of_neg_of_neg (show a < 0 by omega) s; omega
              omega
            · have : a < 0 := by
                apply Classical.byContradiction; intro k
                have := Int.mul_pos (show 0 < a by omega) s; omega
              omega
          -- (a, b) = Z V (−(2b + a) , −b) up to the port's own factor −1
          have r := Reached.v (every_port_is_reached n (2 * b + a) b (by omega))
          have e : lineV (2 * b + a, b) = (-a, b) := by simp only [lineV, Prod.mk.injEq, and_true]; omega
          rw [e] at r
          have r2 := Reached.z r
          have e3 : lineZ (-a, b) = (-a, -b) := rfl
          rw [e3] at r2; exact neg_reached r2
where
  neg_reached {a b : Int} (h : Reached (-a, -b)) : Reached (a, b) := by
    have key : ∀ p, Reached p → Reached (-p.1, -p.2) := by
      intro p hp; induction hp with
      | start k => simpa using Reached.start (-k)
      | start' k => simpa using Reached.start' (-k)
      | both k => exact .both (-k)
      | @z p _ ih => have := Reached.z ih; simpa [lineZ] using this
      | @u p _ ih => have := Reached.u ih; have e : lineU (-p.1, -p.2) = (-(lineU p).1, -(lineU p).2) := by simp only [lineU, Prod.mk.injEq, true_and]; omega
                     rwa [e] at this
      | @v p _ ih => have := Reached.v ih; have e : lineV (-p.1, -p.2) = (-(lineV p).1, -(lineV p).2) := by simp only [lineV, Prod.mk.injEq, and_true]; omega
                     rwa [e] at this
    have := key _ h; simpa using this
end Ports
#print axioms Ports.other_reads_the_record
#print axioms Ports.adds_to_the_whole
#print axioms Ports.in_the_letters_of_step_9
#print axioms Ports.with_the_kept_i
#print axioms Ports.cone_is_self_comparison
#print axioms Ports.no_pool_outside
#print axioms Ports.every_record_is_a_pool
#print axioms Ports.word_lines_keep_words
#print axioms Ports.out_of_the_words
#print axioms Ports.every_port_is_reached
