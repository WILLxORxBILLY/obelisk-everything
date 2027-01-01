import Mathlib
/-! # What can a record test of a charge? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027.
A rule settles new lengths: of all that fits what was told, take the one with the least charge. A record holds only what can be read of the one that was taken. -/
namespace Near
/-- What the rule takes: x fits what was told, and nothing that fits has a lesser charge. -/
def Taken {X : Type*} (C : X → ℝ) (told : X → Prop) (x : X) : Prop := told x ∧ ∀ y, told y → C x ≤ C y
/-- The part of a charge that can be seen: for each reading y, the least charge of all that reads as y. -/
def Seen {X Y : Type*} (read : X → Y) (C : X → ℝ) (C' : Y → ℝ) : Prop := ∀ y, IsLeast (C '' {x | read x = y}) (C' y)
/-- **1. Only the seen part of a charge can show.** If what was told can be read, the readings that the rule allows are just those that are taken by its seen part alone. -/
theorem only_the_seen_part {X Y : Type*} (read : X → Y) (C : X → ℝ) (C' : Y → ℝ) (seen : Seen read C C') (told : Y → Prop) (y : Y) :
    (∃ x, read x = y ∧ Taken C (fun x => told (read x)) x) ↔ Taken C' told y := by
  constructor
  · rintro ⟨x, rfl, tx, least⟩
    refine ⟨tx, fun z tz => ?_⟩
    obtain ⟨u, hu, eu⟩ := (seen z).1
    have hu' : read u = z := hu
    calc C' (read x) ≤ C x := (seen (read x)).2 ⟨x, rfl, rfl⟩
      _ ≤ C u := least u (by show told (read u); rw [hu']; exact tz)
      _ = C' z := eu
  · rintro ⟨ty, least⟩
    obtain ⟨u, hu, eu⟩ := (seen y).1
    have hu' : read u = y := hu
    refine ⟨u, hu', by show told (read u); rw [hu']; exact ty, fun v tv => ?_⟩
    calc C u = C' y := eu
      _ ≤ C' (read v) := least _ tv
      _ ≤ C v := (seen (read v)).2 ⟨v, rfl, rfl⟩
/-- **2. So no record tells two charges with one seen part apart.** What a charge asks for the unseen is idle. -/
theorem unseen_is_idle {X Y : Type*} (read : X → Y) (C D : X → ℝ) (E : Y → ℝ) (c : Seen read C E) (d : Seen read D E) (told : Y → Prop) (y : Y) :
    (∃ x, read x = y ∧ Taken C (fun x => told (read x)) x) ↔ ∃ x, read x = y ∧ Taken D (fun x => told (read x)) x := by
  rw [only_the_seen_part read C E c told y, only_the_seen_part read D E d told y]
/-- **3. Two waves carry a told value together** (h + k = 1), with the costs v and w. The rule takes h = w / (v + w), and nothing else. -/
theorem what_is_taken (v w : ℝ) (hv : 0 < v) (hw : 0 < w) (h : ℝ) :
    Taken (fun p : ℝ × ℝ => v * p.1 ^ 2 + w * p.2 ^ 2) (fun p => p.1 + p.2 = 1) (h, 1 - h) ↔ h = w / (v + w) := by
  have s : 0 < v + w := add_pos hv hw
  have key : ∀ t : ℝ, v * t ^ 2 + w * (1 - t) ^ 2 = (v + w) * (t - w / (v + w)) ^ 2 + v * w / (v + w) := by intro t; field_simp; ring
  constructor
  · rintro ⟨_, least⟩
    have := least (w / (v + w), 1 - w / (v + w)) (by show w / (v + w) + (1 - w / (v + w)) = 1; ring)
    have l : v * h ^ 2 + w * (1 - h) ^ 2 ≤ v * (w / (v + w)) ^ 2 + w * (1 - w / (v + w)) ^ 2 := this
    rw [key h, key (w / (v + w)), sub_self] at l
    have z : (v + w) * (h - w / (v + w)) ^ 2 ≤ 0 := by linarith
    have z2 : (h - w / (v + w)) ^ 2 = 0 := le_antisymm (by by_contra c; push_neg at c; exact absurd z (not_le.mpr (mul_pos s c))) (sq_nonneg _)
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp z2)
  · rintro rfl
    refine ⟨by show w / (v + w) + (1 - w / (v + w)) = 1; ring, fun p hp => ?_⟩
    have hp' : p.2 = 1 - p.1 := by have : p.1 + p.2 = 1 := hp; linarith
    show v * (w / (v + w)) ^ 2 + w * (1 - w / (v + w)) ^ 2 ≤ v * p.1 ^ 2 + w * p.2 ^ 2
    rw [hp', key p.1, key (w / (v + w)), sub_self]; nlinarith [mul_nonneg s.le (sq_nonneg (p.1 - w / (v + w)))]
/-- **So rules with different powers of the beat can be told apart by a record.** Beats 1 and b (not 1): the rule with power n takes b^n / (1 + b^n), and no two n give the same. To be testable does not pick one of them. -/
theorem each_rule_can_be_tested (b : ℝ) (hb : 0 < b) (b1 : b ≠ 1) (n m : ℝ) (h : b ^ n / (1 + b ^ n) = b ^ m / (1 + b ^ m)) : n = m := by
  have pn := Real.rpow_pos_of_pos hb n; have pm := Real.rpow_pos_of_pos hb m
  have e : b ^ n = b ^ m := by
    rw [div_eq_div_iff (by positivity) (by positivity)] at h; nlinarith
  have l := congrArg Real.log e; rw [Real.log_rpow hb, Real.log_rpow hb] at l
  exact mul_right_cancel₀ (Real.log_ne_zero_of_pos_of_ne_one hb b1) l
/-- **4. Near.** If the charge of two parts is the sum of their charges, and each is told for itself, then what is taken here does not go by what is told there. -/
theorem apart {X Y : Type*} (A : X → ℝ) (B : Y → ℝ) (tA : X → Prop) (tB : Y → Prop) (x : X) (y : Y) :
    Taken (fun p : X × Y => A p.1 + B p.2) (fun p => tA p.1 ∧ tB p.2) (x, y) ↔ Taken A tA x ∧ Taken B tB y := by
  constructor
  · rintro ⟨⟨a, b⟩, least⟩
    refine ⟨⟨a, fun z tz => ?_⟩, ⟨b, fun z tz => ?_⟩⟩
    · have := least (z, y) ⟨tz, b⟩; simp only at this; linarith
    · have := least (x, z) ⟨a, tz⟩; simp only at this; linarith
  · rintro ⟨⟨a, la⟩, ⟨b, lb⟩⟩
    exact ⟨⟨a, b⟩, fun p tp => add_le_add (la _ tp.1) (lb _ tp.2)⟩
/-- **5. And the other way round, for squares.** x is free here, y is told there, and the charge is a x² + 2 b x y + c y². What is taken here is - b y / a. It is the same for all y just when b = 0: when no charge is asked for the two together. -/
theorem apart_iff (a b c : ℝ) (ha : 0 < a) : (∃ x : ℝ, ∀ y : ℝ, Taken (fun t : ℝ => a * t ^ 2 + 2 * b * t * y + c * y ^ 2) (fun _ => True) x) ↔ b = 0 := by
  constructor
  · rintro ⟨x, h⟩
    have at_ : ∀ y : ℝ, a * x + b * y = 0 := by
      intro y; have l := (h y).2 (- b * y / a) trivial
      have l' : a * x ^ 2 + 2 * b * x * y + c * y ^ 2 ≤ a * (- b * y / a) ^ 2 + 2 * b * (- b * y / a) * y + c * y ^ 2 := l
      have e : a * x ^ 2 + 2 * b * x * y - (a * (- b * y / a) ^ 2 + 2 * b * (- b * y / a) * y) = (a * x + b * y) ^ 2 / a := by field_simp; ring
      have z : (a * x + b * y) ^ 2 / a ≤ 0 := by rw [← e]; linarith
      have z2 : (a * x + b * y) ^ 2 ≤ 0 := by rw [div_le_iff₀ ha, zero_mul] at z; exact z
      exact pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm z2 (sq_nonneg _))
    have h0 := at_ 0; have h1 := at_ 1; linarith
  · rintro rfl
    refine ⟨0, fun y => ⟨trivial, fun t _ => ?_⟩⟩
    show a * 0 ^ 2 + 2 * 0 * 0 * y + c * y ^ 2 ≤ a * t ^ 2 + 2 * 0 * t * y + c * y ^ 2
    have := mul_nonneg ha.le (sq_nonneg t); linarith
/-- **6. Why squares?** Without them the choice can stay open: the least of |t| + |t - 1| is had by every t from 0 to 1. -/
theorem without_squares_open (x : ℝ) : Taken (fun t : ℝ => |t| + |t - 1|) (fun _ => True) x ↔ 0 ≤ x ∧ x ≤ 1 := by
  have low : ∀ t : ℝ, 1 ≤ |t| + |t - 1| := fun t => by
    have := abs_sub_abs_le_abs_sub t (t - 1); have h := abs_add t (1 - t); rw [show t + (1 - t) = 1 by ring, abs_one, abs_sub_comm 1 t] at h; exact h
  constructor
  · rintro ⟨_, l⟩
    have h := l 0 trivial; simp only [abs_zero, zero_sub, abs_neg, abs_one, zero_add] at h
    constructor
    · by_contra c; push_neg at c; rw [abs_of_neg c, abs_of_neg (by linarith)] at h; linarith
    · by_contra c; push_neg at c; rw [abs_of_pos (by linarith), abs_of_pos (by linarith)] at h; linarith
  · rintro ⟨h0, h1⟩
    refine ⟨trivial, fun t _ => ?_⟩
    have e : |x| + |x - 1| = 1 := by rw [abs_of_nonneg h0, abs_of_nonpos (by linarith)]; ring
    show |x| + |x - 1| ≤ |t| + |t - 1|; rw [e]; exact low t
end Near
#print axioms Near.only_the_seen_part
#print axioms Near.unseen_is_idle
#print axioms Near.what_is_taken
#print axioms Near.each_rule_can_be_tested
#print axioms Near.apart
#print axioms Near.apart_iff
#print axioms Near.without_squares_open
