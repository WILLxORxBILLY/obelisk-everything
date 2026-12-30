import Mathlib
/-! # Is the content of a cell a count of its acts? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026. -/
open Finset
namespace Content
/-! ## The law cannot read a count -/
/-- a made thing: a start item, or "x is other to y" as a new thing. It is its derivation (decision 2). -/
inductive Made | start (n : ℕ) | other (a b : Made)
/-- its meaning: which start items go in an odd number of times -/
def Made.meaning : Made → ℕ → ZMod 2 | .start n => fun m => if m = n then 1 else 0 | .other a b => fun m => a.meaning m + b.meaning m
/-- the count of the acts in its derivation -/
def Made.acts : Made → ℕ | .start _ => 0 | .other a b => a.acts + b.acts + 1
/-- **1.** The law reads meanings, and not derivations (decision 4). No reading of the meaning gives the count of the acts: x, and x with y put on twice, mean the same. -/
theorem count_unread : ¬ ∃ f : (ℕ → ZMod 2) → ℕ, ∀ d : Made, f d.meaning = d.acts := by
  rintro ⟨f, h⟩
  have e : (Made.other (.other (.start 0) (.start 1)) (.start 1)).meaning = (Made.start 0).meaning := by
    funext m; simp only [Made.meaning, add_assoc]; rw [CharTwo.add_self_eq_zero, add_zero]
  have a := h (.other (.other (.start 0) (.start 1)) (.start 1)); have b := h (.start 0)
  rw [e, b] at a; simp [Made.acts] at a
/-! ## A count and a content part -/
/-- **2. The cut parts them.** A new place in an empty cell leaves the content V as it is (`Empty.content_adds`), and adds one to the count n. So no factor c gives the count from the content both before and after. -/
theorem cut_parts (c V n : ℝ) (before : n = c * V) (after : n + 1 = c * V) : False := by linarith
/-- **3. Growth parts them.** The places stay, and all lengths grow by the factor a. If the count is to stay c times the content, then n places must have become a³ n. -/
theorem growth_parts (c V n n' a : ℝ) (before : n = c * V) (after : n' = c * (a ^ 3 * V)) : n' = a ^ 3 * n := by rw [after, before]; ring
/-! ## On a row the count between two acts is the content -/
/-- An act on a row is made of its two neighbours one tick before, and of the old one two ticks before. i counts steps to the right, j steps to the left: place i - j, tick i + j. -/
inductive RowStep : ℕ × ℕ → ℕ × ℕ → Prop | right (i j) : RowStep (i, j) (i + 1, j) | left (i j) : RowStep (i, j) (i, j + 1) | stay (i j) : RowStep (i, j) (i + 1, j + 1)
/-- **4.** b rests on a just when it is not behind a in either count of steps -/
theorem row_reach (a b : ℕ × ℕ) : Relation.ReflTransGen RowStep a b ↔ a ≤ b := by
  constructor
  · intro h; induction h with
    | refl => exact le_rfl
    | tail _ s ih => refine ih.trans ?_; cases s <;> simp [Prod.le_def]
  · obtain ⟨i, j⟩ := a; obtain ⟨u, v⟩ := b; rintro ⟨h, k⟩; simp only at h k
    have r : ∀ n, Relation.ReflTransGen RowStep (i, j) (i + n, j) := by
      intro n; induction n with
      | zero => exact .refl
      | succ n ih => exact ih.tail (.right _ _)
    have l : ∀ n, Relation.ReflTransGen RowStep (i + (u - i), j) (i + (u - i), j + n) := by
      intro n; induction n with
      | zero => exact .refl
      | succ n ih => exact ih.tail (.left _ _)
    have := (r (u - i)).trans (l (v - j))
    rwa [Nat.add_sub_cancel' h, Nat.add_sub_cancel' k] at this
/-- **5.** So between the first act and the act (u, v) stand (u + 1)(v + 1) acts, the two ends too. -/
theorem row_count (u v : ℕ) : (Icc ((0, 0) : ℕ × ℕ) (u, v)).card = (u + 1) * (v + 1) := by
  rw [← Finset.Icc_product_Icc, card_product]; simp
/-- **6.** And the own time of a clock that goes evenly from the one to the other: ticks² - links² = 4 u v. So the count goes with the content for every clock, however fast it moves. -/
theorem row_time (u v : ℤ) : (u + v) ^ 2 - (u - v) ^ 2 = 4 * (u * v) := by ring
/-! ## In three directions it is not -/
/-- **7.** On the plain net of three directions an act rests on what is at most as many links away as ticks. Waves go 1/√3 link in each tick (`News`). What light reaches is inside; and it is all only straight along the diagonals. -/
theorem light_inside (x y z t : ℝ) (ht : 0 ≤ t) (light : 3 * (x ^ 2 + y ^ 2 + z ^ 2) ≤ t ^ 2) : |x| + |y| + |z| ≤ t := by
  apply abs_le_of_sq_le_sq' _ ht |>.2
  nlinarith [sq_nonneg (|x| - |y|), sq_nonneg (|y| - |z|), sq_nonneg (|x| - |z|), sq_abs x, sq_abs y, sq_abs z]
theorem only_diagonals (x y z t : ℝ) (light : 3 * (x ^ 2 + y ^ 2 + z ^ 2) = t ^ 2) (rests : |x| + |y| + |z| = t) : |x| = |y| ∧ |y| = |z| := by
  have h : (|x| - |y|) ^ 2 + (|y| - |z|) ^ 2 + (|x| - |z|) ^ 2 = 0 := by rw [← rests] at light; nlinarith [sq_abs x, sq_abs y, sq_abs z]
  constructor <;> nlinarith [sq_nonneg (|x| - |y|), sq_nonneg (|y| - |z|), sq_nonneg (|x| - |z|)]
/-- two links along an edge line in two ticks: it rests on it, and light does not get there -/
theorem beyond_light : |(2 : ℝ)| + |0| + |0| ≤ 2 ∧ ¬ 3 * ((2 : ℝ) ^ 2 + 0 ^ 2 + 0 ^ 2) ≤ 2 ^ 2 := by norm_num
/-! ## The register's count is exact -/
/-- **8.** In whatever order the same acts are done, the count of those of any kind is the same. -/
theorem order_free {A : Type*} (l l' : List A) (same : l.Perm l') (kind : A → Bool) : l.countP kind = l'.countP kind := same.countP_eq kind
end Content
#print axioms Content.count_unread
#print axioms Content.cut_parts
#print axioms Content.growth_parts
#print axioms Content.row_reach
#print axioms Content.row_count
#print axioms Content.row_time
#print axioms Content.light_inside
#print axioms Content.only_diagonals
#print axioms Content.beyond_light
#print axioms Content.order_free
