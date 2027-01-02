import Mathlib
/-! # A record marks one of the five, and that is where time comes in. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 98.
B u v = 1: other, 0: silent. Five things g, each two other: the corners of a cell with four ways (runs 87 to 97). What is sure together is silent to each other. -/
open Finset
set_option linter.unusedSectionVars false
namespace Corner
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
section place
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **1. At most one.** Of things that are each two other, no two are sure together. -/
theorem at_most_one {ι : Type*} (g : ι → V) (other : ∀ i j, i ≠ j → B (g i) (g j) = 1) (sure : Set V) (sil : ∀ u ∈ sure, ∀ v ∈ sure, B u v = 0) (i j : ι) (hi : g i ∈ sure) (hj : g j ∈ sure) : i = j := by
  by_contra ne; have := sil _ hi _ hj; rw [other i j ne] at this; exact one_ne_zero this
/-- how a corner meets a sum of corners: by the sum over the others -/
def meets {n : ℕ} (i : Fin n) (H : Fin n → ZMod 2) : ZMod 2 := ∑ j, if j = i then 0 else H j
/-- the same for two sums -/
def meet {n : ℕ} (H R : Fin n → ZMod 2) : ZMod 2 := ∑ i, H i * meets i R
theorem meets_is {n : ℕ} (g : Fin n → V) (self : ∀ v, B v v = 0) (other : ∀ i j, i ≠ j → B (g i) (g j) = 1) (i : Fin n) (H : Fin n → ZMod 2) : B (g i) (∑ j, H j • g j) = meets i H := by
  rw [map_sum, meets]; refine sum_congr rfl fun j _ => ?_
  by_cases e : j = i
  · rw [if_pos e, e, map_smul, self, smul_zero]
  · rw [if_neg e, map_smul, other i j (Ne.symm e), smul_eq_mul, mul_one]
theorem meet_is {n : ℕ} (g : Fin n → V) (self : ∀ v, B v v = 0) (other : ∀ i j, i ≠ j → B (g i) (g j) = 1) (H R : Fin n → ZMod 2) : B (∑ i, H i • g i) (∑ j, R j • g j) = meet H R := by
  rw [show B (∑ i, H i • g i) = ∑ i, B (H i • g i) from map_sum _ _ _, LinearMap.sum_apply, meet]; refine sum_congr rfl fun i _ => ?_
  rw [map_smul, LinearMap.smul_apply, meets_is B g self other, smul_eq_mul]
/-- a sum of corners that says something: not none of them, and not all (all together are what is kept) -/
def tells {n : ℕ} (H : Fin n → ZMod 2) : Prop := (∃ i, H i ≠ 0) ∧ ∃ i, H i ≠ 1
instance {n : ℕ} (H : Fin n → ZMod 2) : Decidable (tells H) := by unfold tells; infer_instance
theorem table : ∀ H R : Fin 5 → ZMod 2, tells H → tells R → tells (H + R) → meet H R = 0 → ∃ m, (meets m H = 0 ∧ meets m R = 0) ∧ ∀ j, j ≠ m → (meets j H = 1 ∨ meets j R = 1) := by decide +kernel
/-- **2. A record marks just one of five.** In any world: five things, each two other. A thing h and its record r are sums of them, silent to each other, and h, r and "they agree" (h + r) each say something. Then just one of the five is silent to both, so it is sure with them. Each of the four others is other to h or to r: it is open. -/
theorem marks_one (g : Fin 5 → V) (self : ∀ v, B v v = 0) (other : ∀ i j, i ≠ j → B (g i) (g j) = 1) (H R : Fin 5 → ZMod 2) (h : tells H) (r : tells R) (a : tells (H + R)) (sil : B (∑ i, H i • g i) (∑ i, R i • g i) = 0) : ∃! m, B (g m) (∑ i, H i • g i) = 0 ∧ B (g m) (∑ i, R i • g i) = 0 := by
  rw [meet_is B g self other] at sil
  obtain ⟨m, hm, rest⟩ := table H R h r a sil
  refine ⟨m, by simpa only [meets_is B g self other] using hm, fun j hj => ?_⟩
  simp only [meets_is B g self other] at hj
  by_contra ne
  rcases rest j ne with o | o
  · rw [hj.1] at o; exact zero_ne_one o
  · rw [hj.2] at o; exact zero_ne_one o
/-- **3. With seven it can miss.** Seven things, each two other (six ways). There is a full record, three sums silent to each other and independent, to which each of the seven is open. So no corner is marked. -/
theorem seven_can_miss : ∃ L : Fin 3 → Fin 7 → ZMod 2, (∀ a b, a ≠ b → meet (L a) (L b) = 0) ∧ (∀ c : Fin 3 → ZMod 2, c ≠ 0 → tells fun i => ∑ a, c a * L a i) ∧ ∀ i, ∃ a, meets i (L a) = 1 :=
  ⟨![![1, 1, 1, 0, 0, 0, 0], ![1, 0, 0, 1, 1, 0, 0], ![0, 1, 0, 1, 0, 1, 0]], by decide +kernel⟩
/-- **4. An arrow in the cell.** No exchange of corners that keeps what is sure moves the marked one. So sure and open can not be turned into each other. -/
theorem arrow {ι : Type*} (sure : ι → Prop) (one : ∃! m, sure m) (e : Equiv.Perm ι) (keeps : ∀ i, sure (e i) ↔ sure i) (m : ι) (hm : sure m) : e m = m := one.unique ((keeps m).2 hm) hm
end place
/-- **9b. Links of light.** If each link to the sure corner has the number 0, as a ray of light has, and p lies between 0 and 2 s, the marked way stands against the three others by itself. (From the Finster session: if each way is light-like, time is all of them together.) -/
theorem light_ways (p s : ℝ) (hp : 0 < p) (h : p < 2 * s) : (0 - s / 4 - p / 8) * (s / 4 - p / 8) < 0 ∧ (0 - s / 4 - p / 8) * (p / 8) < 0 :=
  ⟨mul_neg_of_neg_of_pos (by linarith) (by linarith), mul_neg_of_neg_of_pos (by linarith) (by linarith)⟩
section axes
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **10. Three ways in the open layer are the three words of one cell.** w is sure, and a, b, u, v are open, each two other. Pair a with b, with u, or with v. These three are silent to w, so they can still be asked beside it, and each two of them are other. And the rest of each pairing is no new question: a + b and u + v differ by what all four make together, which is w and the kept thing. -/
theorem three_axes (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (w a b u v : V) (wa : B w a = 1) (wb : B w b = 1) (wu : B w u = 1) (wv : B w v = 1) (ab : B a b = 1) (au : B a u = 1) (av : B a v = 1) (bu : B b u = 1) (bv : B b v = 1) (uv : B u v = 1) : (B w (a + b) = 0 ∧ B w (a + u) = 0 ∧ B w (a + v) = 0) ∧ (B (a + b) (a + u) = 1 ∧ B (a + b) (a + v) = 1 ∧ B (a + u) (a + v) = 1) ∧ ∀ J, w + a + b + u + v = J → u + v = a + b + (w + J) ∧ b + v = a + u + (w + J) ∧ b + u = a + v + (w + J) := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  have tw : ∀ x : V, x + x = 0 := fun x => by
    have h : (2 : ZMod 2) • x = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at h
  refine ⟨⟨by rw [map_add, wa, wb, t], by rw [map_add, wa, wu, t], by rw [map_add, wa, wv, t]⟩, ⟨?_, ?_, ?_⟩, fun J hJ => ?_⟩
  · simp only [map_add, LinearMap.add_apply, self, sym b a, ab, au, bu]; decide
  · simp only [map_add, LinearMap.add_apply, self, sym b a, ab, av, bv]; decide
  · simp only [map_add, LinearMap.add_apply, self, sym u a, au, av, uv]; decide
  · subst hJ
    refine ⟨?_, ?_, ?_⟩
    · rw [show a + b + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (b + b) + (u + v) by abel, tw, tw, tw]; simp [tw]
    · rw [show a + u + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (u + u) + (b + v) by abel, tw, tw, tw]; simp [tw]
    · rw [show a + v + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (v + v) + (b + u) by abel, tw, tw, tw]; simp [tw]
end axes
/-- **11. The sign from shares.** t: how much there is in all, along the sure corner. x, y, z: how the answers to the three words lean. Ask any mixture n of the three (a step of length 1). Its share is (t + n · v) / 2. No share is below nothing, for every n, just when t is at least 0 and x² + y² + z² is at most t². That is a cone with one against three, step 27's. -/
theorem shares_make_a_cone (t x y z : ℝ) : (∀ a b c : ℝ, a ^ 2 + b ^ 2 + c ^ 2 = 1 → 0 ≤ t + (a * x + b * y + c * z)) ↔ 0 ≤ t ∧ 0 ≤ t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2 := by
  constructor
  · intro h
    have t0 : 0 ≤ t := by have p := h 1 0 0 (by norm_num); have q := h (-1) 0 0 (by norm_num); linarith
    refine ⟨t0, ?_⟩
    by_cases n : x ^ 2 + y ^ 2 + z ^ 2 = 0
    · nlinarith [sq_nonneg t]
    have pos : 0 < x ^ 2 + y ^ 2 + z ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm n)
    set r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) with hr
    have r0 : 0 < r := Real.sqrt_pos.2 pos
    have r2 : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := Real.sq_sqrt pos.le
    have k := h (-x / r) (-y / r) (-z / r) (by field_simp; linarith)
    have e : t + (-x / r * x + -y / r * y + -z / r * z) = t - r := by
      rw [show -x / r * x + -y / r * y + -z / r * z = -(x ^ 2 + y ^ 2 + z ^ 2) / r by ring, ← r2, show -(r ^ 2) / r = -r by rw [neg_div, pow_two, mul_div_assoc, div_self r0.ne', mul_one]]; ring
    rw [e] at k; nlinarith
  · rintro ⟨t0, c⟩ a b c' n
    nlinarith [sq_nonneg (a * y - b * x), sq_nonneg (a * z - c' * x), sq_nonneg (b * z - c' * y), abs_le_of_sq_le_sq' (show (a * x + b * y + c' * z) ^ 2 ≤ t ^ 2 by nlinarith [sq_nonneg (a * y - b * x), sq_nonneg (a * z - c' * x), sq_nonneg (b * z - c' * y)]) t0]
/-! ## Lengths of the ten links of a cell. d i j: the number on the link i j. For a step x (numbers on the corners that sum to 0) the cell tells: Q = - sum over links of d i j x i x j. For real points and d = distance squared that is the length squared of the step. -/
def Q (d : Fin 5 → Fin 5 → ℝ) (x : Fin 5 → ℝ) : ℝ := -(d 0 1 * x 0 * x 1 + d 0 2 * x 0 * x 2 + d 0 3 * x 0 * x 3 + d 0 4 * x 0 * x 4 + d 1 2 * x 1 * x 2 + d 1 3 * x 1 * x 3 + d 1 4 * x 1 * x 4 + d 2 3 * x 2 * x 3 + d 2 4 * x 2 * x 4 + d 3 4 * x 3 * x 4)
theorem last (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : x 4 = -(x 0 + x 1 + x 2 + x 3) := by rw [Fin.sum_univ_five] at z; linarith
/-- **5. Nothing marked, no time.** If no link is told from another, all ten have one number s. Then all four ways are of one kind, and no step but none has length 0: no news goes on. -/
theorem no_mark_no_time (d : Fin 5 → Fin 5 → ℝ) (s : ℝ) (alike : ∀ i j, i ≠ j → d i j = s) (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : Q d x = s / 2 * ∑ i, x i ^ 2 ∧ (s ≠ 0 → Q d x = 0 → x = 0) := by
  have e : Q d x = s / 2 * ∑ i, x i ^ 2 := by
    rw [Q, alike 0 1 (by decide), alike 0 2 (by decide), alike 0 3 (by decide), alike 0 4 (by decide), alike 1 2 (by decide), alike 1 3 (by decide), alike 1 4 (by decide), alike 2 3 (by decide), alike 2 4 (by decide), alike 3 4 (by decide), Fin.sum_univ_five, last x z]; ring
  refine ⟨e, fun s0 q => ?_⟩
  rw [e] at q
  have n : ∑ i, x i ^ 2 = 0 := (mul_eq_zero.1 q).resolve_left (by simpa using s0)
  have := (sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (x i)).1 n
  exact funext fun i => by simpa using this i (mem_univ i)
/-- **6. Counting readers never gives a time.** If the number on a link is the weight of the readers that tell its ends apart, no step has a length below 0. So the sign can not come from counting. -/
theorem counting_is_flat {ι : Type*} [Fintype ι] (w : ι → ℝ) (pos : ∀ r, 0 ≤ w r) (f : ι → Fin 5 → ℝ) (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : 0 ≤ Q (fun i j => ∑ r, w r * (f r i - f r j) ^ 2) x := by
  have e : Q (fun i j => ∑ r, w r * (f r i - f r j) ^ 2) x = ∑ r, w r * (∑ i, f r i * x i) ^ 2 := by
    simp only [Q, sum_mul, ← sum_add_distrib, ← sum_neg_distrib]
    refine sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_five, last x z]; ring
  rw [e]; exact sum_nonneg fun r _ => mul_nonneg (pos r) (sq_nonneg _)
/-- **7. With a record: one way, one way, and two.** Corner 0 is sure. 1, 2 are the ends of the thing, 3, 4 the ends of its record. The links fall into three sorts: p inside the thing and inside the record, s from the one to the other, t to the sure corner. Then the cell splits into four squares: the way between the sure corner and the open four, and three ways in the open layer, one for each way to pair the four. The pairing thing / record has its own number. The two others have one. -/
theorem with_a_record (d : Fin 5 → Fin 5 → ℝ) (p s t : ℝ) (h1 : d 1 2 = p) (h2 : d 3 4 = p) (c1 : d 1 3 = s) (c2 : d 1 4 = s) (c3 : d 2 3 = s) (c4 : d 2 4 = s) (t1 : d 0 1 = t) (t2 : d 0 2 = t) (t3 : d 0 3 = t) (t4 : d 0 4 = t) (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : Q d x = (t - s / 4 - p / 8) * x 0 ^ 2 + (s / 4 - p / 8) * (x 1 + x 2 - x 3 - x 4) ^ 2 + p / 8 * ((x 1 + x 3 - x 2 - x 4) ^ 2 + (x 1 + x 4 - x 2 - x 3) ^ 2) := by
  rw [Q, h1, h2, c1, c2, c3, c4, t1, t2, t3, t4, last x z]; ring
/-- **8. If the thing is told from its record** there are five numbers. The two ways across still stand by themselves, and the other two, to the sure corner and from the thing to its record, may mix. -/
theorem told_apart (d : Fin 5 → Fin 5 → ℝ) (p p' s t t' : ℝ) (h1 : d 1 2 = p) (h2 : d 3 4 = p') (c1 : d 1 3 = s) (c2 : d 1 4 = s) (c3 : d 2 3 = s) (c4 : d 2 4 = s) (t1 : d 0 1 = t) (t2 : d 0 2 = t) (t3 : d 0 3 = t') (t4 : d 0 4 = t') (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : Q d x = ((t + t') / 2 - s / 4 - (p + p') / 16) * x 0 ^ 2 + (s / 4 - (p + p') / 16) * (x 1 + x 2 - x 3 - x 4) ^ 2 + ((p - p') / 8 - (t - t') / 2) * (x 0 * (x 1 + x 2 - x 3 - x 4)) + p / 4 * (x 1 - x 2) ^ 2 + p' / 4 * (x 3 - x 4) ^ 2 := by
  rw [Q, h1, h2, c1, c2, c3, c4, t1, t2, t3, t4, last x z]; ring
/-- **9. Then the marked way is time.** T: the number of the way to the sure corner. A: of the way from the thing to its record. C: of the two across. News of each shape in the open layer has a real beat along the marked way just when T stands against both A and C. (Run 88: that is how news stays small from makers to made.) So: one time, three of space. -/
theorem marked_is_time (T A C : ℝ) (hA : A ≠ 0) (hC : C ≠ 0) : (∀ δ α γ : ℝ, ∃ w : ℝ, T * w ^ 2 + A * δ ^ 2 + C * (α ^ 2 + γ ^ 2) = 0) ↔ T * A < 0 ∧ T * C < 0 := by
  constructor
  · intro news
    have key : ∀ X : ℝ, X ≠ 0 → (∃ w : ℝ, T * w ^ 2 + X = 0) → T * X < 0 := fun X hX ⟨w, hw⟩ => by
      have e : T * X = -(T * w) ^ 2 := by linear_combination T * hw
      have : T * w ≠ 0 := fun k => hX (by linear_combination hw - w * k)
      rw [e]; exact neg_neg_of_pos (by positivity)
    exact ⟨key A hA (by simpa using news 1 0 0), key C hC (by simpa using news 0 1 0)⟩
  · rintro ⟨a, c⟩ δ α γ
    have T0 : T ≠ 0 := fun e => by rw [e, zero_mul] at a; exact lt_irrefl _ a
    have n : 0 ≤ -(A * δ ^ 2 + C * (α ^ 2 + γ ^ 2)) / T := by
      have e : -(A * δ ^ 2 + C * (α ^ 2 + γ ^ 2)) / T = (-(T * A) * δ ^ 2 + -(T * C) * (α ^ 2 + γ ^ 2)) / T ^ 2 := by field_simp; ring
      rw [e]; have := neg_pos.2 a; have := neg_pos.2 c; positivity
    refine ⟨Real.sqrt (-(A * δ ^ 2 + C * (α ^ 2 + γ ^ 2)) / T), ?_⟩
    rw [Real.sq_sqrt n]; field_simp
/-- **12. Step 27, with the kept thing in place of the 1.** X, Y, Z are the three words of one cell, and the made things are i X, i Y, i Z, each of square -1, as is i, the kept one. Then t i + x iX + y iY + z iZ has the determinant -(t² - x² - y² - z²): one against three. (Asked by the Lincoln session.) -/
theorem kept_in_place_of_one (t x y z : ℂ) : Matrix.det (t • (Complex.I • (1 : Matrix (Fin 2) (Fin 2) ℂ)) + x • (Complex.I • !![0, 1; 1, 0]) + y • (Complex.I • !![0, -Complex.I; Complex.I, 0]) + z • (Complex.I • !![1, 0; 0, -1])) = -(t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2) := by
  rw [Matrix.det_fin_two]; simp [Matrix.one_apply]
  linear_combination (t ^ 2 - x ^ 2 - z ^ 2) * Complex.I_sq
section minus
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **13. The pairings as made things.** Made things square to -1, and two that are other change places with a minus. w is the sure corner, a, b, u are open, each two other. Then the pairings a b and a u square to -1 too, they change places with a minus, and w changes places with a b without one. -/
theorem pairings (w a b u : R) (a2 : a * a = -1) (b2 : b * b = -1) (u2 : u * u = -1) (wa : w * a = -(a * w)) (wb : w * b = -(b * w)) (ab : b * a = -(a * b)) (au : u * a = -(a * u)) (bu : u * b = -(b * u)) : (a * b) * (a * b) = -1 ∧ (a * u) * (a * u) = -1 ∧ w * (a * b) = (a * b) * w ∧ (a * u) * (a * b) = -((a * b) * (a * u)) := by
  have sq : ∀ p q : R, p * p = -1 → q * q = -1 → q * p = -(p * q) → (p * q) * (p * q) = -1 := fun p q hp hq h => by
    rw [show (p * q) * (p * q) = p * (q * p) * q by noncomm_ring, h, show p * -(p * q) * q = -((p * p) * (q * q)) by noncomm_ring, hp, hq]; noncomm_ring
  refine ⟨sq a b a2 b2 ab, sq a u a2 u2 au, ?_, ?_⟩
  · rw [← mul_assoc, wa, show -(a * w) * b = -(a * (w * b)) by noncomm_ring, wb]; noncomm_ring
  · rw [show a * u * (a * b) = a * (u * a) * b by noncomm_ring, au, show a * -(a * u) * b = -((a * a) * (u * b)) by noncomm_ring, bu, show a * b * (a * u) = a * (b * a) * u by noncomm_ring, ab, show a * -(a * b) * u = -((a * a) * (b * u)) by noncomm_ring]; noncomm_ring
/-- **14. The sure corner has the minus.** w squares to -1, as all made things do, and changes places freely with the three pairings x, y, z, which square to -1 and change places with a minus. Then t w + X times t w - X is -(t² - x² - y² - z²): one against three. With the plain 1 in the place of w it is t² + x² + y² + z²: no time. So the minus is there because the sure corner is made. -/
theorem sure_has_the_minus (w a b c : R) (w2 : w * w = -1) (a2 : a * a = -1) (b2 : b * b = -1) (c2 : c * c = -1) (ab : b * a = -(a * b)) (ac : c * a = -(a * c)) (bc : c * b = -(b * c)) (wa : w * a = a * w) (wb : w * b = b * w) (wc : w * c = c * w) (t x y z : ℝ) : (t • w + (x • a + y • b + z • c)) * (t • w - (x • a + y • b + z • c)) = (-(t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2)) • (1 : R) ∧ (t • (1 : R) + (x • a + y • b + z • c)) * (t • (1 : R) - (x • a + y • b + z • c)) = (t ^ 2 + x ^ 2 + y ^ 2 + z ^ 2) • (1 : R) := by
  constructor
  · simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, w2, a2, b2, c2, ab, ac, bc, wa, wb, wc]; module
  · simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, a2, b2, c2, ab, ac, bc, mul_one, one_mul]; module
end minus
end Corner
#print axioms Corner.at_most_one
#print axioms Corner.marks_one
#print axioms Corner.seven_can_miss
#print axioms Corner.arrow
#print axioms Corner.no_mark_no_time
#print axioms Corner.counting_is_flat
#print axioms Corner.with_a_record
#print axioms Corner.told_apart
#print axioms Corner.marked_is_time
#print axioms Corner.light_ways
#print axioms Corner.three_axes
#print axioms Corner.shares_make_a_cone
#print axioms Corner.kept_in_place_of_one
#print axioms Corner.pairings
#print axioms Corner.sure_has_the_minus
