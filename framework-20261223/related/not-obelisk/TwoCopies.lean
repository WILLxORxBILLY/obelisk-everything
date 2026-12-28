/-! # Two copies force the ball (step 80). Lean 4.15.0 core, no Mathlib. See `related/Two-copies.md`.
Only word answers are asked. A table (D; x, y, z) lists the shares of one witness: out of 2D, the word X reads +1 in D + x and −1 in
D − x, and the same for Y and Z. Two witnesses started separately have shares that multiply. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace TwoCopies

/-! ## 1. Every word asked of both copies at once: all these answers can be held together. Any number of pairs. -/
section Doubled
variable {V : Type} (add : V → V → V) (B e : V → V → Bool)
/-- The comparison of "w at copy 1 with w at copy 2" and "v with v": the two comparisons are the same, so they cancel. -/
theorem doubled_words_are_silent (w v : V) : xor (B w v) (B w v) = false := by cases B w v <;> rfl
/-- Signed words multiply with a sign e(w, v). In a doubled word that sign comes twice, so it cancels: "w with w, +" times "v with v, +"
is "w + v with w + v, +". So all of them can be held at once: the copies are the same, word by word. -/
theorem doubled_signs_cancel (w v : V) : xor (e w v) (e w v) = false := by cases e w v <;> rfl
end Doubled
/-- A word that acts squares to the sign (step 26c). So "the same word at both copies, +" means: the readings are opposite when the word
acts, and equal when it can be read. (On one pair all three words act: `all_other` below has three minus signs.) -/
theorem same_word_opposite_reading (q r1 r2 : Bool) (same : xor (xor r1 r2) q = false) : (q = true → r2 = !r1) ∧ (q = false → r2 = r1) := by
  cases q <;> cases r1 <;> cases r2 <;> simp_all

/-! ## 2. One pair. The word answers of two witnesses are the 24 translations of step 66 (and products of single answers). -/
abbrev T3 := Int × Int × Int
/-- A translation: which word goes with which (six ways), and two free signs; the third sign is forced. -/
def third (even : Bool) (s1 s2 : Int) : Int := if even then -(s1 * s2) else s1 * s2
def place : Fin 6 → T3 → T3
  | 0, (x, y, z) => (x, y, z) | 1, (x, y, z) => (y, z, x) | 2, (x, y, z) => (z, x, y)
  | 3, (x, y, z) => (y, x, z) | 4, (x, y, z) => (x, z, y) | 5, (x, y, z) => (z, y, x)
def isEven : Fin 6 → Bool | 0 => true | 1 => true | 2 => true | _ => false
/-- The share, out of 4·D·D', of one translation as an answer. -/
def share (D D' : Int) (r r' : T3) (p : Fin 6) (s1 s2 : Int) : Int :=
  let u := place p r'
  D * D' + s1 * (r.1 * u.1) + s2 * (r.2.1 * u.2.1) + third (isEven p) s1 s2 * (r.2.2 * u.2.2)

/-- The answer "other on every question". -/
theorem all_other (D D' : Int) (r r' : T3) : share D D' r r' 0 (-1) (-1) = D * D' - r.1 * r'.1 - r.2.1 * r'.2.1 - r.2.2 * r'.2.2 := by
  obtain ⟨x, y, z⟩ := r; obtain ⟨x', y', z'⟩ := r'
  simp only [share, place, isEven, third, if_true]; omega
/-- "The same on every question" is not an answer: with both signs +, the third is −. -/
theorem never_all_same : third (isEven 0) 1 1 = -1 := by decide
/-- The four answers of one menu add up to the whole. -/
theorem menu_adds_up (D D' : Int) (r r' : T3) (p : Fin 6) :
    share D D' r r' p 1 1 + share D D' r r' p 1 (-1) + share D D' r r' p (-1) 1 + share D D' r r' p (-1) (-1) = 4 * (D * D') := by
  simp only [share, third]; cases isEven p <;> simp <;> omega

/-- **Two copies force the ball.** If the answer "other on every question" never has a negative share for two copies of one table, then
x² + y² + z² ≤ D². -/
theorem two_copies_force_the_ball (D x y z : Int) (h : 0 ≤ share D D (x, y, z) (x, y, z) 0 (-1) (-1)) : x * x + y * y + z * z ≤ D * D := by
  rw [all_other] at h; simp only at h; omega

/-- The other way round: inside the ball every answer of the cone has a share that is not negative. So nothing smaller is forced. -/
theorem ball_is_enough (D x y z : Int) (hD : 0 ≤ D) (ball : x * x + y * y + z * z ≤ D * D) (t a b c : Int) (ht : 0 ≤ t)
    (cone : a * a + b * b + c * c ≤ t * t) : 0 ≤ t * D + a * x + b * y + c * z := by
  apply Classical.byContradiction; intro no
  have sq : ∀ u : Int, 0 ≤ u * u := fun u => by
    rcases Int.le_total 0 u with h | h
    · exact Int.mul_nonneg h h
    · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
  have square : ∀ p r : Int, (p + r) * (p + r) = p * p + 2 * (p * r) + r * r := fun p r => by
    have a := Int.add_mul p r (p + r); have b := Int.mul_add p p r; have c := Int.mul_add r p r; have d := Int.mul_comm p r; omega
  -- |a x + b y + c z| ≤ t D, from the sum of three squares (a y − b x)² + (a z − c x)² + (b z − c y)² ≥ 0
  obtain ⟨w, ew⟩ : ∃ w, w = a * x + b * y + c * z := ⟨_, rfl⟩
  have tD : 0 ≤ t * D := Int.mul_nonneg ht hD
  have big : t * D < -w := by omega
  have pq : ∀ p r p' r' : Int, (p * r) * (p' * r') = (p * p') * (r * r') := fun p r p' r' => by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have cross : ∀ p q r u : Int, (p * u) * (q * r) = (p * r) * (q * u) := fun p q r u => by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have ww : w * w ≤ (a * a + b * b + c * c) * (x * x + y * y + z * z) := by
    have h1 := sq (a * y + -(b * x)); have h2 := sq (a * z + -(c * x)); have h3 := sq (b * z + -(c * y))
    rw [square, Int.neg_mul_neg, Int.mul_neg] at h1 h2 h3
    rw [pq a y a y, pq b x b x, cross a b x y] at h1
    rw [pq a z a z, pq c x c x, cross a c x z] at h2
    rw [pq b z b z, pq c y c y, cross b c y z] at h3
    have e1 : w * w = (a * x) * (a * x) + (b * y) * (b * y) + (c * z) * (c * z) + 2 * ((a * x) * (b * y)) + 2 * ((a * x) * (c * z)) + 2 * ((b * y) * (c * z)) := by
      rw [ew, square (a * x + b * y), square (a * x), Int.add_mul]; omega
    rw [pq a x a x, pq b y b y, pq c z c z] at e1
    have e2 : (a * a + b * b + c * c) * (x * x + y * y + z * z) = (a * a) * (x * x) + (a * a) * (y * y) + (a * a) * (z * z) + ((b * b) * (x * x) + (b * b) * (y * y) + (b * b) * (z * z))
        + ((c * c) * (x * x) + (c * c) * (y * y) + (c * c) * (z * z)) := by
      simp only [Int.add_mul, Int.mul_add]; omega
    omega
  have upper : (a * a + b * b + c * c) * (x * x + y * y + z * z) ≤ (t * t) * (D * D) :=
    Int.le_trans (Int.mul_le_mul_of_nonneg_right cone (by have := sq x; have := sq y; have := sq z; omega)) (Int.mul_le_mul_of_nonneg_left ball (sq t))
  have lower : (t * D) * (t * D) < w * w := by
    have l1 : (t * D) * (t * D) ≤ (t * D) * (-w) := Int.mul_le_mul_of_nonneg_left (by omega) tD
    have l2 : (t * D) * (-w) < (-w) * (-w) := Int.mul_lt_mul_of_pos_right big (by omega)
    rw [Int.neg_mul_neg w w] at l2; omega
  rw [pq] at lower; omega


/-- **And nothing more.** Any two tables in the ball give every word answer of two witnesses a share that is not negative. -/
theorem ball_passes_every_translation (D D' : Int) (r r' : T3) (hD : 0 ≤ D) (hD' : 0 ≤ D')
    (h : r.1 * r.1 + r.2.1 * r.2.1 + r.2.2 * r.2.2 ≤ D * D) (h' : r'.1 * r'.1 + r'.2.1 * r'.2.1 + r'.2.2 * r'.2.2 ≤ D' * D')
    (p : Fin 6) (s1 s2 : Int) (e1 : s1 = 1 ∨ s1 = -1) (e2 : s2 = 1 ∨ s2 = -1) : 0 ≤ share D D' r r' p s1 s2 := by
  obtain ⟨x, y, z⟩ := r; obtain ⟨x', y', z'⟩ := r'
  simp only at h h'
  have key : ∀ a b c : Int, a * a + b * b + c * c ≤ D' * D' → 0 ≤ D' * D + a * x + b * y + c * z :=
    fun a b c hc => ball_is_enough D x y z hD h D' a b c hD' hc
  have sq : ∀ s u : Int, s = 1 ∨ s = -1 → (s * u) * (s * u) = u * u := by
    intro s u hs; rcases hs with e | e <;> subst e
    · rw [Int.one_mul]
    · rw [Int.neg_mul, Int.one_mul, Int.neg_mul_neg]
  have e3 : ∀ b, third b s1 s2 = 1 ∨ third b s1 s2 = -1 := by
    intro b; rcases e1 with e | e <;> rcases e2 with f | f <;> subst e <;> subst f <;> cases b <;> decide
  have form : ∀ (s u v : Int), s * (v * u) = (s * u) * v := fun s u v => by rw [Int.mul_comm v u, Int.mul_assoc]
  match p with
  | 0 => simp only [share, place]; have := key (s1 * x') (s2 * y') (third (isEven 0) s1 s2 * z') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this
  | 1 => simp only [share, place]; have := key (s1 * y') (s2 * z') (third (isEven 1) s1 s2 * x') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this
  | 2 => simp only [share, place]; have := key (s1 * z') (s2 * x') (third (isEven 2) s1 s2 * y') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this
  | 3 => simp only [share, place]; have := key (s1 * y') (s2 * x') (third (isEven 3) s1 s2 * z') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this
  | 4 => simp only [share, place]; have := key (s1 * x') (s2 * z') (third (isEven 4) s1 s2 * y') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this
  | 5 => simp only [share, place]; have := key (s1 * z') (s2 * y') (third (isEven 5) s1 s2 * x') (by rw [sq _ _ e1, sq _ _ e2, sq _ _ (e3 _)]; omega)
         rw [form, form, form, Int.mul_comm D D']; exact this

/-! ## 3. A pooled answer is a word question asked together with a helper. -/
/-- Hold a helper with the table (t; −a, −b, −c), and ask "other on every question" of the helper and a witness with the table (D; x, y, z).
The share is t·D + a·x + b·y + c·z: exactly the share of the pooled answer t + aX + bY + cZ (step 78). -/
theorem helper_asks_the_pooled_answer (t a b c D x y z : Int) :
    share t D (-a, -b, -c) (x, y, z) 0 (-1) (-1) = t * D + a * x + b * y + c * z := by
  rw [all_other]; simp only [Int.neg_mul]; omega

/-! ## 4. The light-cone form is a share. -/
/-- Pool replies with counts A = Σa², B = Σab, D = Σb² (step 9), and set t = A + D, x = 2B, z = A − D. For two copies of that record,
"other on every question" has the share 4(AD − B²) out of 4t²; that is, AD − B² out of t². -/
theorem the_interval_is_a_share (A B D : Int) :
    share (A + D) (A + D) (2 * B, 0, A - D) (2 * B, 0, A - D) 0 (-1) (-1) = 4 * (A * D - B * B) := by
  rw [all_other]; simp only
  have h1 : (A + D) * (A + D) = A * A + 2 * (A * D) + D * D := by rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm D A]; omega
  have h2 : (A - D) * (A - D) = A * A - 2 * (A * D) + D * D := by rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm D A]; omega
  have h3 : 2 * B * (2 * B) = 4 * (B * B) := by rw [Int.mul_assoc, Int.mul_left_comm B 2 B]; omega
  rw [h1, h2, h3]; omega

/-! ## 5. Remove each premise. -/
/-- Without a second copy: next to a witness that holds an answer to one word, the table (1; 1, 1, 1) of step 67 passes. -/
theorem alone_it_passes : ∀ p : Fin 6, ∀ a b : Bool, 0 ≤ share 1 1 (1, 1, 1) (1, 0, 0) p (if a then 1 else -1) (if b then 1 else -1) := by decide
/-- With its own copy it is refused: the share is −2 of 4. -/
theorem with_its_copy_it_is_refused : share 1 1 (1, 1, 1) (1, 1, 1) 0 (-1) (-1) = -2 := by decide
/-- Without separate starts: two linked witnesses that each read (3; 2, 2, 2), with every joint word reading 1 of 3 instead of 4 of 9.
Every word answer has a share that is not negative, and 2² + 2² + 2² = 12 is outside the ball, 9. -/
theorem linked_copies_pass : (∀ e : Bool, ∀ a b : Bool, 0 ≤ (3 : Int) + (if a then 1 else -1) + (if b then 1 else -1) +
      third e (if a then 1 else -1) (if b then 1 else -1)) ∧
    (∀ a b : Bool, 0 ≤ (3 : Int) + 2 * (if a then 1 else -1) + 2 * (if b then 1 else -1) + (if a then 1 else -1) * (if b then 1 else -1)) ∧
    (2 * 2 + 2 * 2 + 2 * 2 : Int) > 3 * 3 := by decide
/-- Without the sign (step 26c off, the words of Spekkens' toy theory) the third sign turns round, and the same table passes. -/
def toyShare (D D' : Int) (r r' : T3) (p : Fin 6) (s1 s2 : Int) : Int :=
  let u := place p r'
  D * D' + s1 * (r.1 * u.1) + s2 * (r.2.1 * u.2.1) + s1 * s2 * (r.2.2 * u.2.2)
theorem without_the_sign_it_passes : ∀ p : Fin 6, ∀ a b : Bool, 0 ≤ toyShare 1 1 (1, 1, 1) (1, 1, 1) p (if a then 1 else -1) (if b then 1 else -1) := by
  decide
end TwoCopies
#print axioms TwoCopies.two_copies_force_the_ball
#print axioms TwoCopies.ball_passes_every_translation
#print axioms TwoCopies.helper_asks_the_pooled_answer
#print axioms TwoCopies.the_interval_is_a_share
#print axioms TwoCopies.alone_it_passes
#print axioms TwoCopies.without_the_sign_it_passes
#print axioms TwoCopies.linked_copies_pass
