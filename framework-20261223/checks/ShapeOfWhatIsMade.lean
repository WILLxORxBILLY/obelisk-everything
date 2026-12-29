import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Tactic
/-! # The shape of what is made

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 130. Billy, Dec 29, settled that whether two things are compared depends on
those two only. So every comparison is allowed, and the start alone fixes all things that can be made: the start items, and [u, v] for any two made
things that are other. This file counts them.

Give each start item of meaning m a weight w m, and a thing the product of the weights of its start items. The weight is a counting tool and is
supplied; with weight s for each start item, the total is the sum over n of (the number of things with n start items) times s^n. P m is the total for
the things of meaning m. Every frame, every start.
1. `mem_upTo`: the list by depth is all things, and only things. `W_succ`: counting them gives P m = w m + the sum of P n P (m + n) over all n other to m. Nothing else goes in.
2. `finite_iff_shape`: the total is finite exactly when that equation has a solution whose shape has no negative length. The shape is a table: 1 for a
   meaning with itself, 0 for two silent meanings, - 2 P (m + n) for two others. That solution is the total (`total_shape`, `shape_total`).
3. `walls`: so there is one unit vector for each meaning. Silent meanings stand at a right angle. Others stand at the angle of what the two make, whose
   cosine is twice its total (`angle`).
4. `edge_iff_flat`: the total runs away, for any larger start, exactly when the shape is flat: some direction has length nothing.
5. `line_angles`: in every frame, if x and y are other and both are made, the three angles of x, y and x + y add up to a half turn or more.
6. One pair, x, y and x + y: cos α = 2 w x + cos β cos γ, and the same for the other two (`triangle_of_total`, `total_of_triangle`). That gives two
   triangles on a sphere, not one. (a) With α, β, γ as SIDES the equation is the law of cosines, and the start is the corners: what is not in the start
   has a right corner (`corner`, `corners`). (b) With α, β, γ as CORNERS there is a triangle while they add up to more than a half turn, and the total
   runs away exactly when they add up to a half turn, as in a flat triangle (`edge_iff_half_turn`). `other_is_hyperbolic`: any other solution for the
   same start, with cosines from 0 to 1, has less than a half turn.
7. `one_x_one_y`: from one x and one y of weight s the total is finite exactly when s ≤ 1/(3√3). There the cosines are 1/√3, 1/√3, 1/3.
Known before: that such systems of tree counts run away where the largest eigenvalue of their slope is 1 (Drmota, Lalley, Woods), and that a table of
this kind gives a simplex on a sphere, or a flat one when it is singular (Coxeter, Vinberg). Neither is used here; all is proved from the start.
Why a geometry at all: how much P m changes with P n is 2 P (m + n), the same from both sides. So the table is symmetric, and a symmetric table with 1 on
the diagonal and no negative direction is a table of unit vectors. Items 2 and 4 are the known condition, in that form. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable (F : Frame M)
/-- things: start items, and [u, v] for two that are other -/
inductive Item (M : Type*) | start (m : M) | made (u v : Item M)
deriving DecidableEq
open Item
def mean : Item M → M | start m => m | made u v => mean u + mean v
/-- all things at most d deep, every comparison allowed -/
def upTo : ℕ → Finset (Item M)
  | 0 => univ.image start
  | d + 1 => univ.image start ∪ ((upTo d ×ˢ upTo d).filter fun p => F.B (mean p.1) (mean p.2) = 1).image fun p => made p.1 p.2
/-- each start item of meaning m weighs w m; a thing weighs the product of its start items -/
def weight (w : M → ℝ) : Item M → ℝ | start m => w m | made u v => weight w u * weight w v
/-- the total weight of the things of meaning m, at most d deep -/
def W (w : M → ℝ) (d : ℕ) (m : M) : ℝ := ∑ i ∈ (upTo F d).filter fun i => mean i = m, weight w i
def Q (P : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then P n * P (m + n) else 0
variable {F}
theorem back (F : Frame M) (m n : M) : m + (m + n) = n := by rw [← add_assoc, F.two, zero_add]
theorem B_add' (F : Frame M) (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
/-- every node joins two that are other -/
def Good (F : Frame M) : Item M → Prop | start _ => True | made u v => Good F u ∧ Good F v ∧ F.B (mean u) (mean v) = 1
def depth : Item M → ℕ | start _ => 0 | made u v => max (depth u) (depth v) + 1
/-- the list leaves nothing out and puts nothing in -/
theorem mem_upTo : ∀ (d : ℕ) (i : Item M), i ∈ upTo F d ↔ Good F i ∧ depth i ≤ d
  | 0, start m => by simp [upTo, Good, depth]
  | 0, made u v => by simp [upTo, depth]
  | d + 1, start m => by simp [upTo, Good, depth]
  | d + 1, made u v => by
    simp only [upTo, mem_union, mem_image, mem_univ, true_and, mem_filter, mem_product, Good, depth, Nat.add_le_add_iff_right, max_le_iff]
    constructor
    · rintro (⟨m, h⟩ | ⟨p, ⟨⟨h1, h2⟩, b⟩, h⟩)
      · exact Item.noConfusion h
      · injection h with e1 e2; subst e1; subst e2
        have a := (mem_upTo d _).1 h1; have c := (mem_upTo d _).1 h2; exact ⟨⟨a.1, c.1, b⟩, a.2, c.2⟩
    · rintro ⟨⟨a, c, b⟩, h1, h2⟩; exact Or.inr ⟨(u, v), ⟨⟨(mem_upTo d u).2 ⟨a, h1⟩, (mem_upTo d v).2 ⟨c, h2⟩⟩, b⟩, rfl⟩
/-- one pair is a frame, so the theorems speak of something -/
def pair : Frame (ZMod 2 × ZMod 2) where
  B m n := m.1 * n.2 + m.2 * n.1
  add := by decide
  self := by decide
  symm := by decide
  two := by decide
theorem pair_other : pair.B (1, 0) (0, 1) = 1 := by decide
theorem W_zero (w : M → ℝ) (m : M) : W F w 0 m = w m := by
  unfold W upTo
  have : (univ.image (start : M → Item M)).filter (fun i => mean i = m) = {start m} := by
    ext i; simp only [mem_filter, mem_image, mem_univ, true_and, mem_singleton]
    constructor
    · rintro ⟨⟨a, rfl⟩, h⟩; exact congrArg start h
    · rintro rfl; exact ⟨⟨m, rfl⟩, rfl⟩
  rw [this, sum_singleton]; rfl
/-- **Counting the things gives this equation, and nothing else goes in.** -/
theorem W_succ (w : M → ℝ) (d : ℕ) (m : M) : W F w (d + 1) m = w m + Q F (W F w d) m := by
  have split : (upTo F (d + 1)).filter (fun i => mean i = m) = {start m} ∪ ((upTo F d ×ˢ upTo F d).filter fun p => F.B (mean p.1) (mean p.2) = 1 ∧ mean p.1 + mean p.2 = m).image fun p => made p.1 p.2 := by
    ext i; simp only [upTo, mem_filter, mem_union, mem_image, mem_univ, true_and, mem_singleton]
    constructor
    · rintro ⟨⟨a, rfl⟩ | ⟨p, ⟨hp, b⟩, rfl⟩, h⟩
      · exact Or.inl (congrArg start h)
      · exact Or.inr ⟨p, ⟨hp, b, h⟩, rfl⟩
    · rintro (rfl | ⟨p, ⟨hp, b, h⟩, rfl⟩)
      · exact ⟨Or.inl ⟨m, rfl⟩, rfl⟩
      · exact ⟨Or.inr ⟨p, ⟨hp, b⟩, rfl⟩, h⟩
  have dis : Disjoint {start m} (((upTo F d ×ˢ upTo F d).filter fun p => F.B (mean p.1) (mean p.2) = 1 ∧ mean p.1 + mean p.2 = m).image fun p => made p.1 p.2) := by
    rw [disjoint_singleton_left]; intro h; obtain ⟨p, _, e⟩ := mem_image.1 h; exact Item.noConfusion e
  have inj : ∀ p ∈ ((upTo F d ×ˢ upTo F d).filter fun p => F.B (mean p.1) (mean p.2) = 1 ∧ mean p.1 + mean p.2 = m), ∀ q ∈ ((upTo F d ×ˢ upTo F d).filter fun p => F.B (mean p.1) (mean p.2) = 1 ∧ mean p.1 + mean p.2 = m),
      made p.1 p.2 = made q.1 q.2 → p = q := by
    rintro ⟨a, b⟩ _ ⟨c, e⟩ _ h; injection h with h1 h2; exact Prod.ext h1 h2
  rw [show W F w (d + 1) m = ∑ i ∈ (upTo F (d + 1)).filter (fun i => mean i = m), weight w i from rfl, split, sum_union dis, sum_singleton, sum_image inj, sum_filter, sum_product]
  congr 1
  have e : ∀ u, (if F.B m u = 1 then W F w d u * W F w d (m + u) else 0) = ∑ a ∈ upTo F d, ∑ b ∈ upTo F d, if mean a = u then (if F.B m u = 1 ∧ mean b = m + u then weight w a * weight w b else 0) else 0 := by
    intro u; unfold W; rw [sum_filter, sum_filter, sum_mul_sum]
    split_ifs with h
    · refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
      by_cases h1 : mean a = u <;> by_cases h2 : mean b = m + u <;> simp [h, h1, h2]
    · refine (sum_eq_zero fun a _ => sum_eq_zero fun b _ => ?_).symm
      simp [h]
  unfold Q; simp_rw [e]; conv_rhs => rw [sum_comm]
  refine sum_congr rfl fun a _ => ?_
  rw [sum_comm]; refine sum_congr rfl fun b _ => ?_
  rw [sum_ite_eq univ (mean a), if_pos (mem_univ _)]
  have iff : (F.B (mean a) (mean b) = 1 ∧ mean a + mean b = m) ↔ (F.B m (mean a) = 1 ∧ mean b = m + mean a) := by
    constructor
    · rintro ⟨h, rfl⟩; exact ⟨by rw [B_add' F, F.self, zero_add, F.symm]; exact h, by rw [add_comm (mean a) (mean b), add_assoc, F.two, add_zero]⟩
    · rintro ⟨h, k⟩; exact ⟨by rw [k, F.add, F.self, add_zero, F.symm]; exact h, by rw [k, add_comm m, ← add_assoc, F.two, zero_add]⟩
  simp only [iff]; rfl

/-! ## The equation -/
variable {w P R : M → ℝ}
theorem Q_mono (h0 : ∀ m, 0 ≤ P m) (h : ∀ m, P m ≤ R m) (m : M) : Q F P m ≤ Q F R m := by
  refine sum_le_sum fun n _ => ?_
  split_ifs; exacts [mul_le_mul (h _) (h _) (h0 _) (le_trans (h0 _) (h _)), le_rfl]
theorem Q_nonneg (h0 : ∀ m, 0 ≤ P m) (m : M) : 0 ≤ Q F P m := sum_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (h0 _) (h0 _), le_rfl]
theorem W_nonneg (hw : ∀ m, 0 ≤ w m) : ∀ d m, 0 ≤ W F w d m
  | 0, m => by rw [W_zero]; exact hw m
  | d + 1, m => by rw [W_succ]; exact add_nonneg (hw m) (Q_nonneg (W_nonneg hw d) m)
theorem W_step (hw : ∀ m, 0 ≤ w m) : ∀ d m, W F w d m ≤ W F w (d + 1) m
  | 0, m => by rw [W_zero, W_succ]; exact le_add_of_nonneg_right (Q_nonneg (W_nonneg hw 0) m)
  | d + 1, m => by rw [W_succ, W_succ w (d + 1)]; exact add_le_add_left (Q_mono (W_nonneg hw d) (W_step hw d) m) _
theorem W_mono (hw : ∀ m, 0 ≤ w m) (m : M) : Monotone fun d => W F w d m := monotone_nat_of_le_succ fun d => W_step hw d m
/-- whatever is no less than its own equation bounds the count -/
theorem W_le (hw : ∀ m, 0 ≤ w m) (h0 : ∀ m, 0 ≤ P m) (h : ∀ m, w m + Q F P m ≤ P m) : ∀ d m, W F w d m ≤ P m
  | 0, m => by rw [W_zero]; exact le_trans (le_add_of_nonneg_right (Q_nonneg h0 m)) (h m)
  | d + 1, m => by rw [W_succ]; exact le_trans (add_le_add_left (Q_mono (W_nonneg hw d) (W_le hw h0 h d) m) _) (h m)
/-- the total weight of everything that can be made is finite -/
def Finite (F : Frame M) (w : M → ℝ) : Prop := ∃ C, ∀ d m, W F w d m ≤ C
/-- P m is the total weight of all things of meaning m -/
def IsTotal (F : Frame M) (w P : M → ℝ) : Prop := ∀ m, Tendsto (fun d => W F w d m) atTop (𝓝 (P m))
theorem total_of_finite (hw : ∀ m, 0 ≤ w m) (h : Finite F w) : ∃ P, IsTotal F w P := by
  obtain ⟨C, hC⟩ := h
  exact ⟨fun m => ⨆ d, W F w d m, fun m => tendsto_atTop_ciSup (W_mono hw m) ⟨C, by rintro _ ⟨d, rfl⟩; exact hC d m⟩⟩
theorem IsTotal.ge (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (d : ℕ) (m : M) : W F w d m ≤ P m := (W_mono hw m).ge_of_tendsto (t m) d
theorem IsTotal.nonneg (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (m : M) : 0 ≤ P m := le_trans (W_nonneg hw 0 m) (t.ge hw 0 m)
theorem IsTotal.finite (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) : Finite F w :=
  ⟨∑ m, P m, fun d m => le_trans (t.ge hw d m) (single_le_sum (fun n _ => t.nonneg hw n) (mem_univ m))⟩
theorem IsTotal.solves (t : IsTotal F w P) (m : M) : P m = w m + Q F P m := by
  have h1 := (tendsto_add_atTop_iff_nat 1).2 (t m)
  have h2 : Tendsto (fun d => W F w (d + 1) m) atTop (𝓝 (w m + Q F P m)) := by
    simp only [W_succ]; refine tendsto_const_nhds.add (tendsto_finset_sum _ fun n _ => ?_)
    split_ifs; exacts [(t n).mul (t (m + n)), tendsto_const_nhds]
  exact tendsto_nhds_unique h1 h2

/-! ## The shape -/
/-- how much of m comes from n: twice what stands across, if m and n are other -/
def K (F : Frame M) (P : M → ℝ) (m n : M) : ℝ := if F.B m n = 1 then 2 * P (m + n) else 0
/-- the shape of P, as a square form: 1 for a meaning with itself, 0 for two that are silent, and - 2 P(m + n) for two that are other -/
def E (F : Frame M) (P z : M → ℝ) : ℝ := ∑ m, z m ^ 2 - ∑ m, ∑ n, K F P m n * (z m * z n)
theorem K_symm (P : M → ℝ) (m n : M) : K F P m n = K F P n m := by unfold K; rw [F.symm m n, add_comm m n]
theorem K_nonneg (h : ∀ m, 0 ≤ P m) (m n : M) : 0 ≤ K F P m n := by unfold K; split_ifs; exacts [mul_nonneg zero_le_two (h _), le_rfl]
theorem K_mono (h : ∀ m, P m ≤ R m) (m n : M) : K F P m n ≤ K F R m n := by unfold K; split_ifs; exacts [mul_le_mul_of_nonneg_left (h _) zero_le_two, le_rfl]
theorem flip (F : Frame M) (f : M → ℝ) (m : M) : ∑ n, f n = ∑ n, f (m + n) :=
  (Function.Involutive.bijective (f := fun n => m + n) (fun n => back F m n)).sum_comp f |>.symm
/-- the difference of two values of the equation is linear in the difference, through the middle of the two -/
theorem Q_sub (P R : M → ℝ) (m : M) : Q F P m - Q F R m = ∑ n, if F.B m n = 1 then (P (m + n) + R (m + n)) * (P n - R n) else 0 := by
  have h : ∑ n, (if F.B m n = 1 then P n * R (m + n) else 0) = ∑ n, if F.B m n = 1 then R n * P (m + n) else 0 := by
    rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_
    rw [F.add, F.self, zero_add, back F]; split_ifs <;> ring
  have e : ∑ n, (if F.B m n = 1 then (P (m + n) + R (m + n)) * (P n - R n) else 0) = (Q F P m - Q F R m) + (∑ n, (if F.B m n = 1 then P n * R (m + n) else 0) - ∑ n, if F.B m n = 1 then R n * P (m + n) else 0) := by
    unfold Q; rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
  rw [e, h, sub_self, add_zero]
/-- a weight v that K does not enlarge makes the form nonnegative wherever v is positive -/
theorem form_nonneg {v z : M → ℝ} (hP : ∀ m, 0 ≤ P m) (hv : ∀ m, 0 ≤ v m) (sup : ∀ m, v m = 0 → z m = 0) (le : ∀ m, ∑ n, K F P m n * v n ≤ v m) : 0 ≤ E F P z := by
  have one : ∀ m n, K F P m n * (z m * z n) ≤ (K F P m n * v n) * (z m ^ 2 / v m) / 2 + (K F P n m * v m) * (z n ^ 2 / v n) / 2 := by
    intro m n; rw [K_symm P n m]
    have k := K_nonneg (F := F) hP m n
    rcases (hv m).eq_or_lt with h | h
    · rw [sup m h.symm]; simp only [zero_mul, mul_zero]
      have : 0 ≤ K F P m n * v m * (z n ^ 2 / v n) := mul_nonneg (mul_nonneg k (hv m)) (div_nonneg (sq_nonneg _) (hv n))
      have : 0 ≤ K F P m n * v n * (0 ^ 2 / v m) := mul_nonneg (mul_nonneg k (hv n)) (div_nonneg (sq_nonneg _) (hv m))
      linarith
    rcases (hv n).eq_or_lt with h' | h'
    · rw [sup n h'.symm]; simp only [zero_mul, mul_zero]
      have : 0 ≤ K F P m n * v m * (0 ^ 2 / v n) := mul_nonneg (mul_nonneg k (hv m)) (div_nonneg (sq_nonneg _) (hv n))
      have : 0 ≤ K F P m n * v n * (z m ^ 2 / v m) := mul_nonneg (mul_nonneg k (hv n)) (div_nonneg (sq_nonneg _) (hv m))
      linarith
    have key : z m * z n ≤ (v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2 := by
      have e : (v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2 - z m * z n = (v n * z m - v m * z n) ^ 2 / (2 * v m * v n) := by field_simp; ring
      have : 0 ≤ (v n * z m - v m * z n) ^ 2 / (2 * v m * v n) := by positivity
      linarith
    calc _ ≤ K F P m n * ((v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2) := mul_le_mul_of_nonneg_left key k
      _ = _ := by ring
  have half : ∑ m, ∑ n, (K F P m n * v n) * (z m ^ 2 / v m) / 2 ≤ (∑ m, z m ^ 2) / 2 := by
    rw [sum_div]; refine sum_le_sum fun m _ => ?_
    rw [← sum_div, ← sum_mul]
    rcases (hv m).eq_or_lt with h | h
    · rw [sup m h.symm]; simp
    · have : (∑ n, K F P m n * v n) * (z m ^ 2 / v m) ≤ v m * (z m ^ 2 / v m) := mul_le_mul_of_nonneg_right (le m) (by positivity)
      rw [mul_div_cancel₀ _ h.ne'] at this; linarith
  have half' : ∑ m, ∑ n, (K F P n m * v m) * (z n ^ 2 / v n) / 2 ≤ (∑ m, z m ^ 2) / 2 := by rw [sum_comm]; exact half
  have : ∑ m, ∑ n, K F P m n * (z m * z n) ≤ ∑ m, ∑ n, ((K F P m n * v n) * (z m ^ 2 / v m) / 2 + (K F P n m * v m) * (z n ^ 2 / v n) / 2) := sum_le_sum fun m _ => sum_le_sum fun n _ => one m n
  simp only [sum_add_distrib] at this
  unfold E; linarith
theorem W_cont (w : M → ℝ) : ∀ d m, Continuous fun r : ℝ => W F (fun m => r * w m) d m
  | 0, m => by simp only [W_zero]; exact continuous_id.mul continuous_const
  | d + 1, m => by
    simp only [W_succ]; refine (continuous_id.mul continuous_const).add (continuous_finset_sum _ fun n _ => ?_)
    split_ifs; exacts [(W_cont w d n).mul (W_cont w d (m + n)), continuous_const]
theorem E_cont {X : Type*} [TopologicalSpace X] {f : X → M → ℝ} (h : ∀ m, Continuous fun x => f x m) (z : M → ℝ) : Continuous fun x => E F (f x) z := by
  unfold E; refine continuous_const.sub (continuous_finset_sum _ fun m _ => continuous_finset_sum _ fun n _ => ?_)
  unfold K; split_ifs; exacts [(continuous_const.mul (h _)).mul continuous_const, continuous_const.mul continuous_const]
theorem Q_scale (r : ℝ) (P : M → ℝ) (m : M) : Q F (fun m => r * P m) m = r ^ 2 * Q F P m := by
  unfold Q; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
theorem W_scale (hw : ∀ m, 0 ≤ w m) {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : ∀ d m, W F (fun m => r * w m) d m ≤ r * W F w d m
  | 0, m => by simp only [W_zero]; exact le_rfl
  | d + 1, m => by
    rw [W_succ, W_succ, mul_add]; refine add_le_add_left ?_ _
    have := Q_mono (F := F) (W_nonneg (F := F) (fun m => mul_nonneg h0 (hw m)) d) (W_scale hw h0 h1 d) m
    rw [Q_scale] at this
    refine le_trans this (mul_le_mul_of_nonneg_right ?_ (Q_nonneg (W_nonneg hw d) m)); nlinarith
/-- **The count makes a shape.** Among the meanings that are made, the form is never negative. -/
theorem total_shape (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (z : M → ℝ) (sup : ∀ m, P m = 0 → z m = 0) : 0 ≤ E F P z := by
  -- first for a slightly smaller start and a bounded depth
  have small : ∀ d, ∀ r ∈ Set.Ico (0 : ℝ) 1, 0 ≤ E F (fun m => W F (fun m => r * w m) d m) z := by
    rintro d r ⟨h0, h1⟩
    have hr : ∀ m, 0 ≤ r * w m := fun m => mul_nonneg h0 (hw m)
    have lt : ∀ d m, W F (fun m => r * w m) d m ≤ r * P m := fun d m => le_trans (W_scale hw h0 h1.le d m) (mul_le_mul_of_nonneg_left (t.ge hw d m) h0)
    have pn := t.nonneg hw
    refine form_nonneg (v := fun m => P m - W F (fun m => r * w m) (d + 1) m) (W_nonneg hr d) (fun m => ?_) (fun m hm => sup m ?_) fun m => ?_
    · have := lt (d + 1) m; have := pn m; show 0 ≤ _ - _; nlinarith
    · have := lt (d + 1) m; have := pn m; have hm : P m - W F (fun m => r * w m) (d + 1) m = 0 := hm; nlinarith
    · have e : P m - W F (fun m => r * w m) (d + 1) m = (1 - r) * w m + ∑ n, if F.B m n = 1 then (P (m + n) + W F (fun m => r * w m) d (m + n)) * (P n - W F (fun m => r * w m) d n) else 0 := by
        rw [← Q_sub, W_succ]; have := t.solves m; linarith
      show _ ≤ P m - W F (fun m => r * w m) (d + 1) m
      rw [e]; refine le_trans (sum_le_sum fun n _ => ?_) (le_add_of_nonneg_left (mul_nonneg (by linarith) (hw m)))
      unfold K; split_ifs
      · have a1 := lt d (m + n); have a2 := pn (m + n); have a3 := W_step (F := F) hr d n; have a4 := W_nonneg (F := F) hr d (m + n); have a5 := lt (d + 1) n; have a6 := pn n
        have : W F (fun m => r * w m) d (m + n) ≤ P (m + n) := by nlinarith
        have : 0 ≤ P n - W F (fun m => r * w m) (d + 1) n := by nlinarith
        refine mul_le_mul (by linarith) (by show P n - W F (fun m => r * w m) (d + 1) n ≤ _; linarith) this (by linarith)
      · rw [zero_mul]
  have one : ∀ d, 0 ≤ E F (W F w d) z := by
    intro d
    have cl : IsClosed {r : ℝ | 0 ≤ E F (fun m => W F (fun m => r * w m) d m) z} := isClosed_le continuous_const (E_cont (fun m => W_cont w d m) z)
    have : (1 : ℝ) ∈ closure (Set.Ico (0 : ℝ) 1) := by rw [closure_Ico zero_ne_one]; exact ⟨zero_le_one, le_rfl⟩
    have := cl.closure_subset_iff.2 (small d) this
    simpa only [Set.mem_setOf_eq, one_mul] using this
  have lim : Tendsto (fun d => E F (W F w d) z) atTop (𝓝 (E F P z)) := by
    unfold E; refine tendsto_const_nhds.sub (tendsto_finset_sum _ fun m _ => tendsto_finset_sum _ fun n _ => ?_)
    unfold K; split_ifs; exacts [((t _).const_mul 2).mul_const _, tendsto_const_nhds]
  exact ge_of_tendsto' lim one
/-- **The shape says which solution is the count.** A nonnegative solution of the equation whose form is never negative on what it holds is the total. -/
theorem shape_total (hw : ∀ m, 0 ≤ w m) (h0 : ∀ m, 0 ≤ P m) (eq : ∀ m, P m = w m + Q F P m) (sh : ∀ z : M → ℝ, (∀ m, P m = 0 → z m = 0) → 0 ≤ E F P z) : IsTotal F w P := by
  have le := W_le (F := F) hw h0 fun m => (eq m).ge
  obtain ⟨X, t⟩ := total_of_finite (F := F) hw ⟨∑ m, P m, fun d m => le_trans (le d m) (single_le_sum (fun n _ => h0 n) (mem_univ m))⟩
  have XP : ∀ m, X m ≤ P m := fun m => le_of_tendsto' (t m) fun d => le d m
  have X0 := t.nonneg hw
  let δ : M → ℝ := fun m => P m - X m
  have δ0 : ∀ m, 0 ≤ δ m := fun m => sub_nonneg.2 (XP m)
  have δe : ∀ m, δ m = ∑ n, if F.B m n = 1 then (P (m + n) + X (m + n)) * δ n else 0 := by
    intro m; rw [← Q_sub]; have := eq m; have := t.solves m; show P m - X m = _; linarith
  have e : E F P δ = - ∑ m, ∑ n, if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0 := by
    have : ∑ m, δ m ^ 2 = ∑ m, ∑ n, if F.B m n = 1 then (P (m + n) + X (m + n)) * (δ m * δ n) else 0 := by
      refine sum_congr rfl fun m _ => ?_
      rw [sq]; nth_rewrite 2 [δe m]; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
    unfold E; rw [this, ← sum_sub_distrib, ← sum_neg_distrib]; refine sum_congr rfl fun m _ => ?_
    rw [← sum_sub_distrib, ← sum_neg_distrib]; refine sum_congr rfl fun n _ => ?_
    unfold K; split_ifs
    · show _ = -((P (m + n) - X (m + n)) * _); ring
    · ring
  have pos : ∀ m n, 0 ≤ if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0 := fun m n => by split_ifs; exacts [mul_nonneg (δ0 _) (mul_nonneg (δ0 _) (δ0 _)), le_rfl]
  have s0 : ∑ m, ∑ n, (if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0) = 0 :=
    le_antisymm (by have := sh δ fun m hm => by have := X0 m; have := XP m; show P m - X m = 0; linarith
                    rw [e] at this; linarith) (sum_nonneg fun m _ => sum_nonneg fun n _ => pos m n)
  have z0 : ∀ m n, F.B m n = 1 → δ (m + n) * (δ m * δ n) = 0 := by
    intro m n b
    have h1 := (sum_eq_zero_iff_of_nonneg fun m _ => sum_nonneg fun n _ => pos m n).1 s0 m (mem_univ m)
    have h2 := (sum_eq_zero_iff_of_nonneg fun n _ => pos m n).1 h1 n (mem_univ n)
    rwa [if_pos b] at h2
  have all : ∀ m, δ m = 0 := by
    intro m; by_contra ne
    have hm : 0 < δ m := lt_of_le_of_ne (δ0 m) (Ne.symm ne)
    obtain ⟨n, _, hn⟩ : ∃ n ∈ univ, (if F.B m n = 1 then (P (m + n) + X (m + n)) * δ n else 0) ≠ 0 := by
      by_contra h; push_neg at h; exact ne ((δe m).trans (sum_eq_zero h))
    have b : F.B m n = 1 := by by_contra h; rw [if_neg h] at hn; exact hn rfl
    rw [if_pos b] at hn
    have hn' : 0 < δ n := lt_of_le_of_ne (δ0 n) (Ne.symm (right_ne_zero_of_mul hn))
    have hs : 0 < δ (m + n) := by
      rw [δe (m + n)]
      have term : (if F.B (m + n) m = 1 then (P (m + n + m) + X (m + n + m)) * δ m else 0) ≤ ∑ k, if F.B (m + n) k = 1 then (P (m + n + k) + X (m + n + k)) * δ k else 0 :=
        single_le_sum (f := fun k => if F.B (m + n) k = 1 then (P (m + n + k) + X (m + n + k)) * δ k else 0) (fun k _ => by dsimp only; split_ifs; exacts [mul_nonneg (add_nonneg (h0 _) (X0 _)) (δ0 _), le_rfl]) (mem_univ m)
      refine lt_of_lt_of_le ?_ term
      rw [if_pos (by rw [B_add' F, F.self, zero_add, F.symm]; exact b), add_comm (m + n) m, back F]
      have : δ n ≤ P n := by have := X0 n; show P n - X n ≤ _; linarith
      exact mul_pos (by have := X0 n; linarith) hm
    have := z0 m n b; have : 0 < δ (m + n) * (δ m * δ n) := mul_pos hs (mul_pos hm hn'); linarith
  intro m; have := all m; have : P m = X m := by have h : P m - X m = 0 := all m; linarith
  rw [this]; exact t m
/-- **Finite exactly when there is a shape,** and then the shape is the count. Every frame, every start. -/
theorem finite_iff_shape (hw : ∀ m, 0 ≤ w m) : Finite F w ↔ ∃ P : M → ℝ, (∀ m, 0 ≤ P m) ∧ (∀ m, P m = w m + Q F P m) ∧ ∀ z : M → ℝ, (∀ m, P m = 0 → z m = 0) → 0 ≤ E F P z := by
  constructor
  · intro h; obtain ⟨P, t⟩ := total_of_finite hw h; exact ⟨P, t.nonneg hw, t.solves, total_shape hw t⟩
  · rintro ⟨P, h0, eq, sh⟩; exact (shape_total hw h0 eq sh).finite hw

/-! ## The edge: flat -/
/-- some direction among the meanings that are made has length nothing -/
def Flat (F : Frame M) (P : M → ℝ) : Prop := ∃ z : M → ℝ, (∀ m, P m = 0 → z m = 0) ∧ (∃ m, z m ≠ 0) ∧ E F P z = 0
theorem finite_mono {w' : M → ℝ} (hw : ∀ m, 0 ≤ w m) (h : ∀ m, w m ≤ w' m) (f : Finite F w') : Finite F w := by
  obtain ⟨C, hC⟩ := f
  have : ∀ d m, W F w d m ≤ W F w' d m := by
    intro d; induction d with
    | zero => intro m; rw [W_zero, W_zero]; exact h m
    | succ d ih => intro m; rw [W_succ, W_succ]; exact add_le_add (h m) (Q_mono (W_nonneg hw d) ih m)
  exact ⟨C, fun d m => le_trans (this d m) (hC d m)⟩
/-- **At a flat shape no larger start is finite.** -/
theorem flat_edge (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (fl : Flat F P) {r : ℝ} (hr : 1 < r) : ¬ Finite F fun m => r * w m := by
  intro f
  have hr0 : ∀ m, 0 ≤ r * w m := fun m => mul_nonneg (by linarith) (hw m)
  obtain ⟨R, u⟩ := total_of_finite hr0 f
  have P0 := t.nonneg hw
  have big : ∀ d m, r * W F w d m ≤ W F (fun m => r * w m) d m := by
    intro d; induction d with
    | zero => intro m; rw [W_zero, W_zero]
    | succ d ih =>
      intro m; rw [W_succ, W_succ, mul_add]; refine add_le_add_left ?_ _
      have := Q_mono (F := F) (P := fun m => r * W F w d m) (fun m => mul_nonneg (by linarith) (W_nonneg hw d m)) ih m
      rw [Q_scale] at this; refine le_trans (mul_le_mul_of_nonneg_right ?_ (Q_nonneg (W_nonneg hw d) m)) this; nlinarith
  have RP : ∀ m, r * P m ≤ R m := fun m => le_of_tendsto_of_tendsto' ((t m).const_mul r) (u m) fun d => big d m
  obtain ⟨z, sup, ⟨k, hk⟩, e⟩ := fl
  let a : M → ℝ := fun m => |z m|
  have sa : ∀ m, P m = 0 → a m = 0 := fun m h => by show |z m| = 0; rw [sup m h, abs_zero]
  have ea : E F P a ≤ 0 := by
    rw [← e]; unfold E
    have h1 : ∑ m, a m ^ 2 = ∑ m, z m ^ 2 := sum_congr rfl fun m _ => sq_abs _
    have h2 : ∑ m, ∑ n, K F P m n * (z m * z n) ≤ ∑ m, ∑ n, K F P m n * (a m * a n) := sum_le_sum fun m _ => sum_le_sum fun n _ =>
      mul_le_mul_of_nonneg_left (by show z m * z n ≤ |z m| * |z n|; rw [← abs_mul]; exact le_abs_self _) (K_nonneg P0 m n)
    linarith
  have ra : 0 ≤ E F R a := total_shape hr0 u a fun m h => sa m (by have := RP m; have := P0 m; rw [h] at *; nlinarith)
  have cmp : r * ∑ m, ∑ n, K F P m n * (a m * a n) ≤ ∑ m, ∑ n, K F R m n * (a m * a n) := by
    rw [mul_sum]; refine sum_le_sum fun m _ => ?_; rw [mul_sum]; refine sum_le_sum fun n _ => ?_
    rw [← mul_assoc]; refine mul_le_mul_of_nonneg_right ?_ (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    unfold K; split_ifs; exacts [by have := RP (m + n); linarith, by rw [mul_zero]]
  have pos : 0 < ∑ m, a m ^ 2 := sum_pos' (fun m _ => sq_nonneg _) ⟨k, mem_univ k, by have : 0 < |z k| := abs_pos.2 hk; show 0 < |z k| ^ 2; positivity⟩
  unfold E at ea ra; nlinarith
/-- **At a shape that is not flat, some larger start is still finite.** -/
theorem curved_inside (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (nf : ¬ Flat F P) : ∃ r, 1 < r ∧ Finite F fun m => r * w m := by
  classical
  have P0 := t.nonneg hw
  have sh := total_shape hw t
  let cut : (M → ℝ) → M → ℝ := fun z m => if P m = 0 then 0 else z m
  let k : M → M → ℝ := fun m n => if P m = 0 ∨ P n = 0 then 0 else K F P m n
  have k0 : ∀ m n, 0 ≤ k m n := fun m n => by show 0 ≤ ite _ _ _; split_ifs; exacts [le_rfl, K_nonneg P0 m n]
  have form : ∀ z : M → ℝ, ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) = (∑ m, if P m = 0 then z m ^ 2 else 0) + E F P (cut z) := by
    intro z; unfold E
    have h1 : ∑ m, z m ^ 2 = (∑ m, if P m = 0 then z m ^ 2 else 0) + ∑ m, cut z m ^ 2 := by
      rw [← sum_add_distrib]; refine sum_congr rfl fun m _ => ?_; show _ = _ + (ite _ _ _) ^ 2; split_ifs <;> simp
    have h2 : ∑ m, ∑ n, k m n * (z m * z n) = ∑ m, ∑ n, K F P m n * (cut z m * cut z n) := by
      refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
      show (ite _ _ _) * _ = _ * ((ite _ _ _) * (ite _ _ _))
      by_cases a : P m = 0 <;> by_cases b : P n = 0 <;> simp [a, b]
    rw [h1, h2]; ring
  have cs : ∀ z : M → ℝ, ∀ m, P m = 0 → cut z m = 0 := fun z m h => if_pos h
  have nn : ∀ z : M → ℝ, 0 ≤ ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) := fun z => by
    rw [form]; exact add_nonneg (sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]) (sh _ (cs z))
  have pd : ∀ z : M → ℝ, ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) ≤ 0 → ∀ m, z m = 0 := by
    intro z hz; by_contra h; push_neg at h; obtain ⟨m, hm⟩ := h
    have a0 : 0 ≤ ∑ m, (if P m = 0 then z m ^ 2 else 0) := sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]
    rw [form] at hz; have := sh _ (cs z)
    by_cases p : P m = 0
    · have : (if P m = 0 then z m ^ 2 else 0) ≤ ∑ m, (if P m = 0 then z m ^ 2 else 0) := single_le_sum (f := fun m => if P m = 0 then z m ^ 2 else 0) (fun m _ => by dsimp only; split_ifs; exacts [sq_nonneg _, le_rfl]) (mem_univ m)
      rw [if_pos p] at this; have : 0 < z m ^ 2 := by positivity
      linarith
    · exact nf ⟨cut z, cs z, ⟨m, by show ite _ _ _ ≠ _; rwa [if_neg p]⟩, by linarith⟩
  -- v with v - k v = 1 on what is made
  let L : (M → ℝ) →ₗ[ℝ] (M → ℝ) := { toFun := fun v m => v m - ∑ n, k m n * v n, map_add' := fun u v => by ext m; simp [mul_add, sum_add_distrib]; ring, map_smul' := fun c v => by ext m; simp [mul_sum, mul_sub]; exact sum_congr rfl fun n _ => by ring }
  have pair : ∀ z v : M → ℝ, ∑ m, z m * L v m = ∑ m, z m * v m - ∑ m, ∑ n, k m n * (z m * v n) := by
    intro z v; rw [← sum_sub_distrib]; refine sum_congr rfl fun m _ => ?_
    show z m * (v m - ∑ n, k m n * v n) = _; rw [mul_sub, mul_sum]; congr 1; exact sum_congr rfl fun n _ => by ring
  have inj : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']; intro v hv
    ext m; refine pd v (le_of_eq ?_) m
    have := pair v v; rw [hv] at this; simp only [Pi.zero_apply, mul_zero, sum_const_zero] at this; rw [this]; congr 1; exact sum_congr rfl fun m _ => sq _
  obtain ⟨v, hv⟩ := (LinearMap.injective_iff_surjective.1 inj) fun m => if P m = 0 then 0 else 1
  have hv : ∀ m, v m - ∑ n, k m n * v n = if P m = 0 then 0 else 1 := fun m => congrFun hv m
  have v0 : ∀ m, 0 ≤ v m := by
    let n' : M → ℝ := fun m => max (-v m) 0
    have np : ∀ m, 0 ≤ n' m := fun m => le_max_right _ _
    have : ∀ m, n' m = 0 := by
      refine pd n' ?_
      have h1 : 0 ≤ ∑ m, n' m * L v m := sum_nonneg fun m _ => mul_nonneg (np m) (by show 0 ≤ v m - ∑ n, k m n * v n; rw [hv]; split_ifs <;> norm_num)
      rw [pair] at h1
      have h2 : ∑ m, n' m * v m = - ∑ m, n' m ^ 2 := by
        rw [← sum_neg_distrib]; refine sum_congr rfl fun m _ => ?_
        show max (-v m) 0 * v m = -(max (-v m) 0) ^ 2
        rcases le_total (-v m) 0 with h | h
        · rw [max_eq_right h]; ring
        · rw [max_eq_left h]; ring
      have h3 : - ∑ m, ∑ n, k m n * (n' m * v n) ≤ ∑ m, ∑ n, k m n * (n' m * n' n) := by
        rw [← sum_neg_distrib]; refine sum_le_sum fun m _ => ?_; rw [← sum_neg_distrib]; refine sum_le_sum fun n _ => ?_
        have : -v n ≤ n' n := le_max_left _ _
        have := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left this (np m)) (k0 m n)
        linarith
      linarith
    intro m; have h := this m; have : -v m ≤ n' m := le_max_left _ _; linarith
  have vz : ∀ m, P m = 0 → v m = 0 := by
    intro m h; have := hv m; rw [if_pos h] at this
    have z : ∑ n, k m n * v n = 0 := sum_eq_zero fun n _ => by show ite _ _ _ * _ = _; rw [if_pos (Or.inl h), zero_mul]
    linarith
  -- a little more than P still bounds a little larger start
  obtain ⟨C, C0, hC⟩ : ∃ C : ℝ, 0 ≤ C ∧ ∀ m, Q F v m ≤ C ∧ w m ≤ C :=
    ⟨∑ m, (Q F v m + w m), sum_nonneg fun m _ => add_nonneg (Q_nonneg v0 m) (hw m), fun m => by
      have h := single_le_sum (f := fun m => Q F v m + w m) (fun m _ => add_nonneg (Q_nonneg v0 m) (hw m)) (mem_univ m)
      have h : Q F v m + w m ≤ ∑ m, (Q F v m + w m) := h
      have := hw m; have := Q_nonneg (F := F) v0 m; constructor <;> linarith⟩
  let ε : ℝ := 1 / (2 * (C + 1))
  have ε0 : 0 < ε := by positivity
  have εC : ε * C ≤ 1 / 2 := by
    show 1 / (2 * (C + 1)) * C ≤ 1 / 2; rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  let R : M → ℝ := fun m => P m + ε * v m
  have R0 : ∀ m, 0 ≤ R m := fun m => add_nonneg (P0 m) (mul_nonneg ε0.le (v0 m))
  have ex : ∀ m, Q F R m = Q F P m + ε * ∑ n, K F P m n * v n + ε ^ 2 * Q F v m := by
    intro m
    have h : ∑ n, (if F.B m n = 1 then P n * v (m + n) else 0) = ∑ n, if F.B m n = 1 then P (m + n) * v n else 0 := by
      rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_; rw [F.add, F.self, zero_add, back F]
    have e : Q F R m = Q F P m + ε * (∑ n, (if F.B m n = 1 then P n * v (m + n) else 0) + ∑ n, if F.B m n = 1 then P (m + n) * v n else 0) + ε ^ 2 * Q F v m := by
      unfold Q; rw [mul_add, mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
      refine sum_congr rfl fun n _ => ?_
      split_ifs
      · show (P n + ε * v n) * (P (m + n) + ε * v (m + n)) = _; ring
      · ring
    rw [e, h, ← two_mul, mul_sum (s := univ) (a := (2 : ℝ))]; congr 3; refine sum_congr rfl fun n _ => ?_; unfold K; split_ifs <;> ring
  refine ⟨1 + ε ^ 2, by nlinarith [sq_pos_of_pos ε0], ⟨∑ m, R m, fun d m => le_trans (W_le (F := F) (fun m => mul_nonneg (by positivity) (hw m)) R0 (fun m => ?_) d m) (single_le_sum (fun n _ => R0 n) (mem_univ m))⟩⟩
  by_cases p : P m = 0
  · -- nothing of that meaning is made
    have s := t.solves m; rw [p] at s
    have w0 : w m = 0 := le_antisymm (by have := Q_nonneg (F := F) P0 m; linarith) (hw m)
    have q0 : Q F P m = 0 := by linarith
    have zero : ∀ n, F.B m n = 1 → P n * P (m + n) = 0 := fun n b => by
      have := (sum_eq_zero_iff_of_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (P0 _) (P0 _), le_rfl]).1 q0 n (mem_univ n); rwa [if_pos b] at this
    have : Q F R m = 0 := sum_eq_zero fun n _ => by
      split_ifs with b
      · show (P n + ε * v n) * (P (m + n) + ε * v (m + n)) = 0
        rcases mul_eq_zero.1 (zero n b) with h | h <;> rw [h, vz _ h] <;> ring
      · rfl
    rw [this, w0]; have := R0 m; linarith
  · have e1 : ∑ n, k m n * v n = ∑ n, K F P m n * v n := sum_congr rfl fun n _ => by
      show ite _ _ _ * _ = _; by_cases h : P n = 0
      · rw [vz n h, mul_zero, mul_zero]
      · rw [if_neg (by tauto)]
    have h := hv m; rw [if_neg p, e1] at h
    have s := t.solves m; have c := hC m
    rw [ex, show ∑ n, K F P m n * v n = v m - 1 by linarith]
    show (1 + ε ^ 2) * w m + (Q F P m + ε * (v m - 1) + ε ^ 2 * Q F v m) ≤ P m + ε * v m
    have b1 : ε ^ 2 * w m ≤ ε * (1 / 2) := by
      have := mul_le_mul_of_nonneg_left c.2 ε0.le; have : ε * (ε * w m) ≤ ε * (1 / 2) := mul_le_mul_of_nonneg_left (by linarith) ε0.le
      calc _ = ε * (ε * w m) := by ring
        _ ≤ _ := this
    have b2 : ε ^ 2 * Q F v m ≤ ε * (1 / 2) := by
      have := mul_le_mul_of_nonneg_left c.1 ε0.le; have : ε * (ε * Q F v m) ≤ ε * (1 / 2) := mul_le_mul_of_nonneg_left (by linarith) ε0.le
      calc _ = ε * (ε * Q F v m) := by ring
        _ ≤ _ := this
    nlinarith
/-- **The count runs away exactly where its shape is flat.** Every frame, every start. -/
theorem edge_iff_flat (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) : (∀ r, 1 < r → ¬ Finite F fun m => r * w m) ↔ Flat F P := by
  constructor
  · intro h; by_contra nf; obtain ⟨r, hr, f⟩ := curved_inside hw t nf; exact h r hr f
  · intro fl r hr; exact flat_edge hw t fl hr

/-! ## Three meanings on a line, and their angles -/
/-- the form on three places -/
theorem gram3 {p q r : ℝ} (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (h : ∀ x y z : ℝ, 0 ≤ x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) :
    p < 1 ∧ q < 1 ∧ r < 1 ∧ 0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r := by
  have h1 := h (r + q) 1 1; have h2 := h 1 (r + p) 1; have h3 := h 1 1 (q + p)
  have p1 : p < 1 := by nlinarith [mul_pos hr hq]
  have q1 : q < 1 := by nlinarith [mul_pos hr hp]
  have r1 : r < 1 := by nlinarith [mul_pos hq hp]
  refine ⟨p1, q1, r1, ?_⟩
  have k := h (1 - p ^ 2) (r + p * q) (q + p * r)
  have e : (1 - p ^ 2) ^ 2 + (r + p * q) ^ 2 + (q + p * r) ^ 2 - 2 * (r * (1 - p ^ 2) * (r + p * q) + q * (1 - p ^ 2) * (q + p * r) + p * (r + p * q) * (q + p * r)) = (1 - p ^ 2) * (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) := by ring
  rw [e] at k; exact nonneg_of_mul_nonneg_right k (by nlinarith)
theorem gram3' {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hr : 0 ≤ r) (r1 : r ≤ 1) (h : 0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) (x y z : ℝ) :
    0 ≤ x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z) := by
  rcases r1.eq_or_lt with rfl | r1
  · have : p = 0 ∧ q = 0 := by constructor <;> nlinarith [mul_nonneg hp hq]
    rw [this.1, this.2]; nlinarith [sq_nonneg (x - y), sq_nonneg z]
  · have a : 0 < 1 - r ^ 2 := by nlinarith
    have e : (1 - r ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) = (1 - r ^ 2) * (x - r * y - q * z) ^ 2 + ((1 - r ^ 2) * y - (p + q * r) * z) ^ 2 + (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 := by ring
    refine nonneg_of_mul_nonneg_right (b := x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) (a := 1 - r ^ 2) ?_ a
    rw [e]; positivity
/-- three angles, each a quarter turn or less -/
theorem angles' {a b c : ℝ} (a0 : 0 ≤ a) (b0 : 0 ≤ b) (c0 : 0 ≤ c) (a2 : a ≤ Real.pi / 2) (b2 : b ≤ Real.pi / 2) (c2 : c ≤ Real.pi / 2) :
    (0 ≤ 1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c ↔ Real.pi ≤ a + b + c) ∧
    (1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c = 0 ↔ a + b + c = Real.pi) := by
  have pi := Real.pi_pos
  have sa : 0 ≤ Real.sin a := Real.sin_nonneg_of_nonneg_of_le_pi a0 (by linarith)
  have sb : 0 ≤ Real.sin b := Real.sin_nonneg_of_nonneg_of_le_pi b0 (by linarith)
  have ka : 0 ≤ Real.cos a := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) a2
  have kb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos c := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  have cd : Real.cos (Real.pi - (a + b)) = Real.sin a * Real.sin b - Real.cos a * Real.cos b := by rw [Real.cos_pi_sub, Real.cos_add]; ring
  have H : 1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c = (Real.sin a * Real.sin b) ^ 2 - (Real.cos c + Real.cos a * Real.cos b) ^ 2 := by
    rw [mul_pow, Real.sin_sq, Real.sin_sq]; ring
  have S := mul_nonneg sa sb; have T := add_nonneg kc (mul_nonneg ka kb)
  have le1 : Real.cos c + Real.cos a * Real.cos b ≤ Real.sin a * Real.sin b ↔ Real.pi ≤ a + b + c := by
    constructor
    · intro h; by_contra k; push_neg at k
      have := Real.cos_lt_cos_of_nonneg_of_le_pi c0 (by linarith : Real.pi - (a + b) ≤ Real.pi) (by linarith : c < Real.pi - (a + b))
      rw [cd] at this; linarith
    · intro h; have := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (a + b)) (by linarith : c ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
  have ge1 : Real.sin a * Real.sin b ≤ Real.cos c + Real.cos a * Real.cos b ↔ a + b + c ≤ Real.pi := by
    constructor
    · intro h; by_contra k; push_neg at k
      have := Real.cos_lt_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (a + b)) (by linarith : c ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
    · intro h; have := Real.cos_le_cos_of_nonneg_of_le_pi c0 (by linarith : Real.pi - (a + b) ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
  rw [H]; refine ⟨?_, ?_⟩
  · rw [sub_nonneg, pow_le_pow_iff_left₀ T S two_ne_zero]; exact le1
  · rw [sub_eq_zero]; constructor
    · intro h; exact le_antisymm (ge1.1 ((pow_le_pow_iff_left₀ S T two_ne_zero).1 h.le)) (le1.1 ((pow_le_pow_iff_left₀ T S two_ne_zero).1 h.ge))
    · intro h; rw [le_antisymm (ge1.2 h.le) (le1.2 h.ge)]
/-- for three cosines between 0 and 1: that number says whether the three angles add up to a half turn or more -/
theorem angles {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hr : 0 ≤ r) (p1 : p ≤ 1) (q1 : q ≤ 1) (r1 : r ≤ 1) :
    (0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r ↔ Real.pi ≤ Real.arccos p + Real.arccos q + Real.arccos r) ∧
    (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r = 0 ↔ Real.arccos p + Real.arccos q + Real.arccos r = Real.pi) := by
  have := angles' (Real.arccos_nonneg p) (Real.arccos_nonneg q) (Real.arccos_nonneg r) (Real.arccos_le_pi_div_two.2 hp) (Real.arccos_le_pi_div_two.2 hq) (Real.arccos_le_pi_div_two.2 hr)
  rwa [Real.cos_arccos (by linarith) p1, Real.cos_arccos (by linarith) q1, Real.cos_arccos (by linarith) r1] at this
/-- the angle of a meaning: its cosine is twice the count -/
noncomputable def angle (P : M → ℝ) (m : M) : ℝ := Real.arccos (2 * P m)
/-- three values, nothing elsewhere -/
def at3 (a b c : M) (x y z : ℝ) (k : M) : ℝ := if k = a then x else if k = b then y else if k = c then z else 0
theorem sum3 {a b c : M} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (f : M → ℝ) (h : ∀ k, k ≠ a → k ≠ b → k ≠ c → f k = 0) : ∑ k, f k = f a + f b + f c := by
  rw [← sum_subset (subset_univ {a, b, c}) fun k _ hk => by simp only [mem_insert, mem_singleton, not_or] at hk; exact h k hk.1 hk.2.1 hk.2.2]
  rw [sum_insert (by simp [ab, ac]), sum_insert (by simp [bc]), sum_singleton, add_assoc]
/-- the facts of one line -/
theorem line {x y : M} (b : F.B x y = 1) : x ≠ y ∧ x ≠ x + y ∧ y ≠ x + y ∧ F.B y x = 1 ∧ F.B x (x + y) = 1 ∧ F.B (x + y) x = 1 ∧ F.B y (x + y) = 1 ∧ F.B (x + y) y = 1 ∧ y + x = x + y ∧ x + (x + y) = y ∧ (x + y) + x = y ∧ y + (x + y) = x ∧ (x + y) + y = x := by
  have b1 : F.B y x = 1 := by rw [F.symm]; exact b
  have b2 : F.B x (x + y) = 1 := by rw [F.add, F.self, zero_add]; exact b
  have b3 : F.B y (x + y) = 1 := by rw [F.add, F.self, add_zero]; exact b1
  have n : ∀ {u v : M}, F.B u v = 1 → u ≠ v := fun {u v} h e => by rw [e, F.self] at h; exact absurd h (by decide)
  exact ⟨n b, n b2, n b3, b1, b2, by rw [F.symm]; exact b2, b3, by rw [F.symm]; exact b3, add_comm _ _, back F _ _, by rw [add_comm]; exact back F _ _, by rw [add_comm x y]; exact back F _ _, by rw [add_assoc, F.two, add_zero]⟩
theorem E_line {x y : M} (b : F.B x y = 1) (P : M → ℝ) (u v s : ℝ) :
    E F P (at3 x y (x + y) u v s) = u ^ 2 + v ^ 2 + s ^ 2 - 2 * (2 * P (x + y) * u * v + 2 * P y * u * s + 2 * P x * v * s) := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have vx : at3 x y (x + y) u v s x = u := by simp [at3]
  have vy : at3 x y (x + y) u v s y = v := by simp [at3, n1.symm]
  have vz : at3 x y (x + y) u v s (x + y) = s := by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have vo : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → at3 x y (x + y) u v s k = 0 := fun k h1 h2 h3 => by unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  have se : ∀ m, F.B m m ≠ 1 := fun m => by rw [F.self]; decide
  unfold E
  rw [sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [vo k h1 h2 h3]; ring]
  rw [sum3 n1 n2 n3 (fun m => ∑ n, K F P m n * (at3 x y (x + y) u v s m * at3 x y (x + y) u v s n)) fun k h1 h2 h3 => sum_eq_zero fun n _ => by rw [vo k h1 h2 h3]; ring]
  have inner : ∀ m, ∑ n, K F P m n * (at3 x y (x + y) u v s m * at3 x y (x + y) u v s n) = at3 x y (x + y) u v s m * (K F P m x * u + K F P m y * v + K F P m (x + y) * s) := by
    intro m; rw [sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [vo k h1 h2 h3]; ring, vx, vy, vz]; ring
  simp only [inner]; simp only [vx, vy, vz]
  unfold K; rw [if_neg (se x), if_neg (se y), if_neg (se (x + y)), if_pos b, if_pos b1, if_pos b2, if_pos b3, if_pos b4, if_pos b5, e1, e2, e3, e4, e5]; ring
/-- **In every frame, on every line whose meanings are made, the three angles add up to a half turn or more.** -/
theorem line_angles (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (px : 0 < P x) (py : 0 < P y) :
    2 * P x < 1 ∧ 2 * P y < 1 ∧ 2 * P (x + y) < 1 ∧ Real.pi ≤ angle P x + angle P y + angle P (x + y) := by
  have P0 := t.nonneg hw
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have pz : 0 < P (x + y) := by
    rw [t.solves (x + y)]
    have : (if F.B (x + y) x = 1 then P x * P (x + y + x) else 0) ≤ Q F P (x + y) := single_le_sum (f := fun n => if F.B (x + y) n = 1 then P n * P (x + y + n) else 0) (fun n _ => by dsimp only; split_ifs; exacts [mul_nonneg (P0 _) (P0 _), le_rfl]) (mem_univ x)
    rw [if_pos b3, e3] at this; have := mul_pos px py; have := hw (x + y); linarith
  have form : ∀ u v s : ℝ, 0 ≤ u ^ 2 + v ^ 2 + s ^ 2 - 2 * (2 * P (x + y) * u * v + 2 * P y * u * s + 2 * P x * v * s) := fun u v s => by
    rw [← E_line b P]; refine total_shape hw t _ fun m h => ?_
    unfold at3; rw [if_neg (fun e => px.ne' (by rw [← e]; exact h)), if_neg (fun e => py.ne' (by rw [← e]; exact h)), if_neg (fun e => pz.ne' (by rw [← e]; exact h))]
  obtain ⟨h1, h2, h3, h4⟩ := gram3 (by linarith : 0 < 2 * P x) (by linarith : 0 < 2 * P y) (by linarith : 0 < 2 * P (x + y)) form
  exact ⟨h1, h2, h3, (angles (by linarith) (by linarith) (by linarith) h1.le h2.le h3.le).1.1 h4⟩
/-- **Walls.** One unit vector for each meaning. Two silent meanings stand at a right angle; two others stand at the angle of what the two make. -/
theorem walls (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) : ∃ e : M → EuclideanSpace ℝ M, (∀ m, inner (e m) (e m) = (1 : ℝ)) ∧
    ∀ m n, 0 < P m → 0 < P n → m ≠ n → (F.B m n = 0 → inner (e m) (e n) = (0 : ℝ)) ∧ (F.B m n = 1 → inner (e m) (e n) = - Real.cos (angle P (m + n))) := by
  classical
  have P0 := t.nonneg hw
  let k : M → M → ℝ := fun m n => if P m = 0 ∨ P n = 0 then 0 else K F P m n
  let G : Matrix M M ℝ := fun m n => (if m = n then 1 else 0) - k m n
  have ks : ∀ m n, k m n = k n m := fun m n => by show ite _ _ _ = ite _ _ _; rw [K_symm P m n]; simp only [or_comm]
  have psd : G.PosSemidef := by
    refine ⟨?_, fun z => ?_⟩
    · ext m n; show (star (G n m)) = G m n; show (ite _ _ _) - k n m = (ite _ _ _) - k m n; rw [ks n m]; simp only [eq_comm]
    · have e : dotProduct (star z) (G.mulVec z) = (∑ m, if P m = 0 then z m ^ 2 else 0) + E F P (fun m => if P m = 0 then 0 else z m) := by
        have h0 : dotProduct (star z) (G.mulVec z) = ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) := by
          show ∑ m, z m * ∑ n, G m n * z n = _
          rw [← sum_sub_distrib]; refine sum_congr rfl fun m _ => ?_
          have : ∑ n, G m n * z n = z m - ∑ n, k m n * z n := by
            show ∑ n, ((if m = n then 1 else 0) - k m n) * z n = _
            simp only [sub_mul, sum_sub_distrib, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
          rw [this, mul_sub, mul_sum]; congr 1; · ring
          exact sum_congr rfl fun n _ => by ring
        rw [h0]; unfold E
        have h1 : ∑ m, z m ^ 2 = (∑ m, if P m = 0 then z m ^ 2 else 0) + ∑ m, (if P m = 0 then 0 else z m) ^ 2 := by
          rw [← sum_add_distrib]; refine sum_congr rfl fun m _ => ?_; split_ifs <;> simp
        have h2 : ∑ m, ∑ n, k m n * (z m * z n) = ∑ m, ∑ n, K F P m n * ((if P m = 0 then 0 else z m) * (if P n = 0 then 0 else z n)) := by
          refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
          show (ite _ _ _) * _ = _
          by_cases a : P m = 0 <;> by_cases b : P n = 0 <;> simp [a, b]
        rw [h1, h2]; ring
      rw [e]; exact add_nonneg (sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]) (total_shape hw t _ fun m h => if_pos h)
  obtain ⟨A, hA⟩ := Matrix.posSemidef_iff_eq_transpose_mul_self.1 psd
  have g : ∀ m n, (inner (WithLp.equiv 2 (M → ℝ) |>.symm fun i => A i m) (WithLp.equiv 2 (M → ℝ) |>.symm fun i => A i n) : ℝ) = G m n := by
    intro m n; rw [hA, EuclideanSpace.inner_eq_star_dotProduct]; simp [Matrix.mul_apply]; rfl
  refine ⟨fun m => (WithLp.equiv 2 (M → ℝ)).symm fun i => A i m, fun m => ?_, fun m n pm pn ne => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [g]; show (ite _ _ _) - ite _ _ _ = _; rw [if_pos rfl, show K F P m m = 0 from if_neg (by rw [F.self]; decide)]; simp
  · rw [g]; show (ite _ _ _) - ite _ _ _ = _; rw [if_neg ne, show K F P m n = 0 from if_neg (by rw [h]; decide)]; simp
  · obtain ⟨_, _, c, _⟩ := line_angles hw t h pm pn
    rw [g]; show (ite _ _ _) - ite _ _ _ = _; unfold angle K; rw [if_neg ne, if_neg (by rintro (h | h) <;> linarith), if_pos h, Real.cos_arccos (by have := P0 (m + n); linarith) c.le, zero_sub]

/-! ## One pair: a triangle -/
theorem triple {p q r : ℝ} (r0 : 0 ≤ r) (r1 : r < 1) (h : 0 < 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) {x y z : ℝ}
    (e : x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z) = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have a : 0 < 1 - r ^ 2 := by nlinarith
  have k : (1 - r ^ 2) * (x - r * y - q * z) ^ 2 + ((1 - r ^ 2) * y - (p + q * r) * z) ^ 2 + (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 = 0 := by
    have : ∀ E : ℝ, E = 0 → (1 - r ^ 2) * E = 0 := fun E h => by rw [h, mul_zero]
    have := this _ e; linarith
  have t1 : 0 ≤ (1 - r ^ 2) * (x - r * y - q * z) ^ 2 := by positivity
  have t2 := sq_nonneg ((1 - r ^ 2) * y - (p + q * r) * z)
  have t3 : 0 ≤ (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 := by positivity
  have z0 : z = 0 := by
    have : (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 = 0 := by linarith
    rcases mul_eq_zero.1 this with h' | h'; · linarith
    · exact pow_eq_zero_iff two_ne_zero |>.1 h'
  subst z0
  have y0 : y = 0 := by
    have : ((1 - r ^ 2) * y - (p + q * r) * 0) ^ 2 = 0 := by linarith
    have := pow_eq_zero_iff two_ne_zero |>.1 this
    rcases mul_eq_zero.1 (by linarith : (1 - r ^ 2) * y = 0) with h' | h'; · linarith
    · exact h'
  subst y0
  refine ⟨?_, rfl, rfl⟩
  have : (1 - r ^ 2) * (x - r * 0 - q * 0) ^ 2 = 0 := by linarith
  rcases mul_eq_zero.1 this with h' | h'; · linarith
  · have := pow_eq_zero_iff two_ne_zero |>.1 h'; linarith
/-- off the line nothing is made, if nothing off the line is in the start -/
theorem off_line {x y : M} (b : F.B x y = 1) (h : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) : ∀ d k, k ≠ x → k ≠ y → k ≠ x + y → W F w d k = 0 := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  intro d; induction d with
  | zero => intro k h1 h2 h3; rw [W_zero]; exact h k h1 h2 h3
  | succ d ih =>
    intro k h1 h2 h3; rw [W_succ, h k h1 h2 h3, zero_add]
    refine sum_eq_zero fun n _ => ?_
    split_ifs with c
    · by_contra ne
      have a1 := left_ne_zero_of_mul ne; have a2 := right_ne_zero_of_mul ne
      have L1 : n = x ∨ n = y ∨ n = x + y := by by_contra q; push_neg at q; exact a1 (ih n q.1 q.2.1 q.2.2)
      have L2 : k + n = x ∨ k + n = y ∨ k + n = x + y := by by_contra q; push_neg at q; exact a2 (ih _ q.1 q.2.1 q.2.2)
      have kk : k = (k + n) + n := by rw [add_assoc, F.two, add_zero]
      have k0 : k ≠ 0 := by rintro rfl; have := F.add n 0 0; rw [add_zero] at this; rw [F.symm] at c; rw [c] at this; exact absurd this (by decide)
      rcases L1 with rfl | rfl | rfl <;> rcases L2 with e | e | e <;> rw [e] at kk
      · exact k0 (kk.trans (F.two _))
      · exact h3 (kk.trans e1)
      · exact h2 (kk.trans e3)
      · exact h3 kk
      · exact k0 (kk.trans (F.two _))
      · exact h1 (kk.trans e5)
      · exact h2 (kk.trans e2)
      · exact h1 (kk.trans e4)
      · exact k0 (kk.trans (F.two _))
    · rfl
theorem Q_line {x y : M} (b : F.B x y = 1) (h : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0) :
    Q F P x = 2 * P y * P (x + y) ∧ Q F P y = 2 * P x * P (x + y) ∧ Q F P (x + y) = 2 * P x * P y := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have se : ∀ m, F.B m m ≠ 1 := fun m => by rw [F.self]; decide
  have g : ∀ m, Q F P m = (if F.B m x = 1 then P x * P (m + x) else 0) + (if F.B m y = 1 then P y * P (m + y) else 0) + (if F.B m (x + y) = 1 then P (x + y) * P (m + (x + y)) else 0) := by
    intro m; unfold Q; exact sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [h k h1 h2 h3, zero_mul, ite_self]
  refine ⟨?_, ?_, ?_⟩
  · rw [g, if_neg (se x), if_pos b, if_pos b2, e2]; ring
  · rw [g, if_pos b1, if_neg (se y), if_pos b4, e1, e4]; ring
  · rw [g, if_pos b3, if_pos b5, if_neg (se _), e3, e5]; ring
/-- **From one pair, the count is three angles.** The start weighs x, y and x + y only, with x and y in it. The angles obey three equations, and add up to a
half turn or more. -/
theorem triangle_of_total (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    Real.cos (angle P x) = 2 * w x + Real.cos (angle P y) * Real.cos (angle P (x + y)) ∧
    Real.cos (angle P y) = 2 * w y + Real.cos (angle P x) * Real.cos (angle P (x + y)) ∧
    Real.cos (angle P (x + y)) = 2 * w (x + y) + Real.cos (angle P x) * Real.cos (angle P y) ∧
    Real.pi ≤ angle P x + angle P y + angle P (x + y) := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  have P00 : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0 := fun k a1 a2 a3 => tendsto_nhds_unique (t k) (by simp only [off_line b off _ k a1 a2 a3]; exact tendsto_const_nhds)
  obtain ⟨q1, q2, q3⟩ := Q_line b P00
  have s1 := t.solves x; have s2 := t.solves y; have s3 := t.solves (x + y); rw [q1] at s1; rw [q2] at s2; rw [q3] at s3
  have c1 : Real.cos (angle P x) = 2 * P x := Real.cos_arccos (by linarith) h1.le
  have c2 : Real.cos (angle P y) = 2 * P y := Real.cos_arccos (by linarith) h2.le
  have c3 : Real.cos (angle P (x + y)) = 2 * P (x + y) := Real.cos_arccos (by have := P0 (x + y); linarith) h3.le
  refine ⟨?_, ?_, ?_, h4⟩ <;> rw [c1, c2, c3] <;> nlinarith
/-- **The start is the corners.** Where three angles a, b, c of a half turn or more obey cos a = s + cos b cos c, there is a triangle on a sphere with a, b, c as its
SIDES: the corner A across from a has cos A = s / (sin b sin c). It is a right corner exactly when s = 0. -/
theorem corner {a b c s : ℝ} (b0 : 0 < b) (c0 : 0 < c) (a2 : a ≤ Real.pi / 2) (b2 : b ≤ Real.pi / 2) (c2 : c ≤ Real.pi / 2) (sum : Real.pi ≤ a + b + c)
    (hs : 0 ≤ s) (law : Real.cos a = s + Real.cos b * Real.cos c) :
    ∃ A, 0 ≤ A ∧ A ≤ Real.pi / 2 ∧ Real.cos a = Real.cos b * Real.cos c + Real.sin b * Real.sin c * Real.cos A ∧ (A = Real.pi / 2 ↔ s = 0) := by
  have pi := Real.pi_pos
  have sb : 0 < Real.sin b := Real.sin_pos_of_pos_of_lt_pi b0 (by linarith)
  have sc : 0 < Real.sin c := Real.sin_pos_of_pos_of_lt_pi c0 (by linarith)
  have kb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos c := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  have h := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (b + c)) (by linarith : a ≤ Real.pi) (by linarith)
  rw [Real.cos_pi_sub, Real.cos_add] at h
  have S := mul_pos sb sc; have T := mul_nonneg kb kc
  have le : s / (Real.sin b * Real.sin c) ≤ 1 := by rw [div_le_one S]; linarith
  have ge : 0 ≤ s / (Real.sin b * Real.sin c) := div_nonneg hs S.le
  refine ⟨Real.arccos (s / (Real.sin b * Real.sin c)), Real.arccos_nonneg _, Real.arccos_le_pi_div_two.2 ge, ?_, ?_⟩
  · rw [Real.cos_arccos (by linarith) le, mul_div_cancel₀ _ S.ne', law]; ring
  · rw [Real.arccos_eq_pi_div_two, div_eq_zero_iff]; constructor
    · rintro (h | h); exacts [h, absurd h S.ne']
    · exact Or.inl
/-- for one pair: a triangle whose sides are the three angles of the count, and whose corners are the start -/
theorem corners (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    ∃ A B C, (0 ≤ A ∧ A < Real.pi / 2) ∧ (0 ≤ B ∧ B < Real.pi / 2) ∧ (0 ≤ C ∧ C ≤ Real.pi / 2) ∧
    Real.cos (angle P x) = Real.cos (angle P y) * Real.cos (angle P (x + y)) + Real.sin (angle P y) * Real.sin (angle P (x + y)) * Real.cos A ∧
    Real.cos (angle P y) = Real.cos (angle P x) * Real.cos (angle P (x + y)) + Real.sin (angle P x) * Real.sin (angle P (x + y)) * Real.cos B ∧
    Real.cos (angle P (x + y)) = Real.cos (angle P x) * Real.cos (angle P y) + Real.sin (angle P x) * Real.sin (angle P y) * Real.cos C ∧ (C = Real.pi / 2 ↔ w (x + y) = 0) := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  obtain ⟨l1, l2, l3, _⟩ := triangle_of_total hw t b off wx wy
  have r : ∀ m, angle P m ≤ Real.pi / 2 := fun m => Real.arccos_le_pi_div_two.2 (by have := P0 m; linarith)
  have p : ∀ {m}, 2 * P m < 1 → 0 < angle P m := fun h => Real.arccos_pos.2 h
  obtain ⟨A, a1, a2, a3, a4⟩ := corner (p h2) (p h3) (r x) (r y) (r _) (by linarith) (by linarith : 0 ≤ 2 * w x) l1
  obtain ⟨B, b1, b2, b3, b4⟩ := corner (p h1) (p h3) (r y) (r x) (r _) (by linarith) (by linarith : 0 ≤ 2 * w y) l2
  obtain ⟨C, c1, c2, c3, c4⟩ := corner (p h1) (p h2) (r (x + y)) (r x) (r y) (by linarith) (by have := hw (x + y); linarith : 0 ≤ 2 * w (x + y)) l3
  refine ⟨A, B, C, ⟨a1, lt_of_le_of_ne a2 fun h => ?_⟩, ⟨b1, lt_of_le_of_ne b2 fun h => ?_⟩, ⟨c1, c2⟩, a3, b3, c3, c4.trans ⟨fun h => by linarith, fun h => by rw [h, mul_zero]⟩⟩
  · have := a4.1 h; linarith
  · have := b4.1 h; linarith
/-- **And every three such angles are a count.** -/
theorem total_of_triangle (hw : ∀ m, 0 ≤ w m) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) {α β γ : ℝ}
    (a0 : 0 ≤ α) (b0 : 0 ≤ β) (c0 : 0 ≤ γ) (a2 : α ≤ Real.pi / 2) (b2 : β ≤ Real.pi / 2) (c2 : γ ≤ Real.pi / 2) (sum : Real.pi ≤ α + β + γ)
    (h1 : Real.cos α = 2 * w x + Real.cos β * Real.cos γ) (h2 : Real.cos β = 2 * w y + Real.cos α * Real.cos γ) (h3 : Real.cos γ = 2 * w (x + y) + Real.cos α * Real.cos β) :
    IsTotal F w (at3 x y (x + y) (Real.cos α / 2) (Real.cos β / 2) (Real.cos γ / 2)) := by
  have pi := Real.pi_pos
  have ka : 0 ≤ Real.cos α := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) a2
  have kb : 0 ≤ Real.cos β := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos γ := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  obtain ⟨n1, n2, n3, _⟩ := line b
  set T := at3 x y (x + y) (Real.cos α / 2) (Real.cos β / 2) (Real.cos γ / 2) with hT
  have vx : T x = Real.cos α / 2 := by simp [hT, at3]
  have vy : T y = Real.cos β / 2 := by simp [hT, at3, n1.symm]
  have vz : T (x + y) = Real.cos γ / 2 := by rw [hT]; unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have vo : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → T k = 0 := fun k h1 h2 h3 => by rw [hT]; unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  have T0 : ∀ m, 0 ≤ T m := fun m => by rw [hT]; unfold at3; split_ifs <;> positivity
  obtain ⟨q1, q2, q3⟩ := Q_line b vo
  refine shape_total hw T0 (fun m => ?_) fun z hz => ?_
  · by_cases e1 : m = x
    · subst e1; rw [q1, vx, vy, vz]; linarith
    by_cases e2 : m = y
    · subst e2; rw [q2, vx, vy, vz]; linarith
    by_cases e3 : m = x + y
    · subst e3; rw [q3, vx, vy, vz]; linarith
    have := off_line b vo 1 m e1 e2 e3
    rw [W_succ, vo m e1 e2 e3, zero_add] at this
    rw [vo m e1 e2 e3, off m e1 e2 e3, zero_add, ← this]; congr 1; funext k; exact W_zero T k
  · have : z = at3 x y (x + y) (z x) (z y) (z (x + y)) := by
      funext k; unfold at3; split_ifs with h1 h2 h3; · rw [h1]
      · rw [h2]
      · rw [h3]
      · exact hz k (vo k h1 h2 h3)
    rw [this, E_line b, vx, vy, vz]
    have := gram3' ka kb kc (Real.cos_le_one γ) ((angles' a0 b0 c0 a2 b2 c2).1.2 sum) (z x) (z y) (z (x + y))
    convert this using 2; ring
/-- **The triangle is flat exactly at the edge.** -/
theorem edge_iff_half_turn (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    (∀ r, 1 < r → ¬ Finite F fun m => r * w m) ↔ angle P x + angle P y + angle P (x + y) = Real.pi := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  have P00 : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0 := fun k a1 a2 a3 => tendsto_nhds_unique (t k) (by simp only [off_line b off _ k a1 a2 a3]; exact tendsto_const_nhds)
  have pz : 0 < P (x + y) := by rw [t.solves, (Q_line b P00).2.2]; have := mul_pos px py; have := hw (x + y); nlinarith
  have an := angles (by linarith : 0 ≤ 2 * P x) (by linarith : 0 ≤ 2 * P y) (by linarith : 0 ≤ 2 * P (x + y)) h1.le h2.le h3.le
  rw [edge_iff_flat hw t]; unfold angle; rw [← an.2]
  constructor
  · rintro ⟨z, sup, ⟨k, hk⟩, e⟩
    have ez : z = at3 x y (x + y) (z x) (z y) (z (x + y)) := by
      funext k; unfold at3; split_ifs with h1 h2 h3; · rw [h1]
      · rw [h2]
      · rw [h3]
      · exact sup k (P00 k h1 h2 h3)
    rw [ez, E_line b] at e
    by_contra ne
    have pos := lt_of_le_of_ne (an.1.2 (by unfold angle at h4; exact h4)) (Ne.symm ne)
    obtain ⟨z1, z2, z3⟩ := triple (by linarith : 0 ≤ 2 * P (x + y)) h3 pos e
    rw [ez, z1, z2, z3] at hk; unfold at3 at hk; simp at hk
  · intro h
    refine ⟨at3 x y (x + y) (1 - (2 * P x) ^ 2) (2 * P (x + y) + 2 * P x * (2 * P y)) (2 * P y + 2 * P x * (2 * P (x + y))), fun m hm => ?_, ⟨x, ?_⟩, ?_⟩
    · unfold at3; rw [if_neg (fun e => px.ne' (by rw [← e]; exact hm)), if_neg (fun e => py.ne' (by rw [← e]; exact hm)), if_neg (fun e => pz.ne' (by rw [← e]; exact hm))]
    · unfold at3; rw [if_pos rfl]; nlinarith
    · rw [E_line b]
      have : ∀ p q r : ℝ, (1 - p ^ 2) ^ 2 + (r + p * q) ^ 2 + (q + p * r) ^ 2 - 2 * (r * (1 - p ^ 2) * (r + p * q) + q * (1 - p ^ 2) * (q + p * r) + p * (r + p * q) * (q + p * r)) = (1 - p ^ 2) * (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) := by intros; ring
      rw [this, h, mul_zero]
/-- **One x and one y, weighing s each: everything that can be made has a finite total exactly when s ≤ 1 / (3 √3).** At that edge the three cosines
are 1/√3, 1/√3 and 1/3, and the triangle is flat. -/
theorem one_x_one_y {x y : M} (b : F.B x y = 1) {s : ℝ} (hs : 0 < s) : Finite F (at3 x y (x + y) s s 0) ↔ s ≤ 1 / (3 * √3) := by
  obtain ⟨n1, n2, n3, _⟩ := line b
  have r3 : 0 < √3 := Real.sqrt_pos.2 (by norm_num)
  have sq3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  let c : ℝ := 1 / (3 * √3)
  have c0 : 0 < c := by positivity
  have nn : ∀ {s : ℝ}, 0 ≤ s → ∀ m, 0 ≤ at3 x y (x + y) s s 0 m := fun h m => by unfold at3; split_ifs <;> first | exact h | exact le_rfl
  have v : ∀ s, at3 x y (x + y) s s 0 x = s ∧ at3 x y (x + y) s s 0 y = s ∧ at3 x y (x + y) s s 0 (x + y) = 0 := fun s => by
    refine ⟨by simp [at3], by simp [at3], ?_⟩; unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have off : ∀ s, ∀ k, k ≠ x → k ≠ y → k ≠ x + y → at3 x y (x + y) s s 0 k = 0 := fun s k h1 h2 h3 => by unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  -- the flat triangle
  have p0 : (0 : ℝ) ≤ 1 / √3 := by positivity
  have p1 : 1 / √3 ≤ 1 := by rw [div_le_one r3]; nlinarith
  have psq : (1 / √3) ^ 2 = 1 / 3 := by rw [div_pow, one_pow, sq, sq3]
  have an := angles p0 p0 (by norm_num : (0 : ℝ) ≤ 1 / 3) p1 p1 (by norm_num)
  have H : 1 - (1 / √3) ^ 2 - (1 / √3) ^ 2 - (1 / 3 : ℝ) ^ 2 - 2 * (1 / √3) * (1 / √3) * (1 / 3) = 0 := by
    have : 2 * (1 / √3) * (1 / √3) * (1 / 3) = 2 * (1 / √3) ^ 2 * (1 / 3 : ℝ) := by ring
    rw [this, psq]; norm_num
  have ca : Real.cos (Real.arccos (1 / √3)) = 1 / √3 := Real.cos_arccos (by linarith) p1
  have cc : Real.cos (Real.arccos (1 / 3)) = 1 / 3 := Real.cos_arccos (by norm_num) (by norm_num)
  have law : 1 / √3 = 2 * c + 1 / √3 * (1 / 3) := by show 1 / √3 = 2 * (1 / (3 * √3)) + _; field_simp; ring
  have tot : IsTotal F (at3 x y (x + y) c c 0) (at3 x y (x + y) (Real.cos (Real.arccos (1 / √3)) / 2) (Real.cos (Real.arccos (1 / √3)) / 2) (Real.cos (Real.arccos (1 / 3)) / 2)) := by
    refine total_of_triangle (nn c0.le) b (off c) (Real.arccos_nonneg _) (Real.arccos_nonneg _) (Real.arccos_nonneg _) (Real.arccos_le_pi_div_two.2 p0) (Real.arccos_le_pi_div_two.2 p0) (Real.arccos_le_pi_div_two.2 (by norm_num)) (an.1.1 H.ge) ?_ ?_ ?_
    · rw [ca, cc, (v c).1]; exact law
    · rw [ca, cc, (v c).2.1]; exact law
    · rw [ca, cc, (v c).2.2, ← sq, psq]; norm_num
  constructor
  · intro f; by_contra k; push_neg at k
    have e := (edge_iff_half_turn (nn c0.le) tot b (off c) (by rw [(v c).1]; exact c0) (by rw [(v c).2.1]; exact c0)).2 (by
      unfold angle; rw [ca, cc]
      have w := fun a b' c' => (show at3 x y (x + y) a b' c' x = a ∧ at3 x y (x + y) a b' c' y = b' ∧ at3 x y (x + y) a b' c' (x + y) = c' from ⟨by simp [at3], by simp [at3, n1.symm], by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]⟩)
      rw [(w _ _ _).1, (w _ _ _).2.1, (w _ _ _).2.2, mul_div_cancel₀ _ two_ne_zero, mul_div_cancel₀ _ two_ne_zero]; exact an.2.1 H)
    refine e (s / c) ((one_lt_div c0).2 k) ?_
    convert f using 1; funext m; unfold at3; split_ifs <;> first | exact div_mul_cancel₀ _ c0.ne' | exact mul_zero _
  · intro h; exact finite_mono (nn hs.le) (fun m => by unfold at3; split_ifs <;> first | exact h | exact le_rfl) (tot.finite (nn c0.le))
/-- **For one start there is one triangle with angles of a half turn or more.** Any other solution of the same three equations has less: its triangle is hyperbolic. -/
theorem other_is_hyperbolic (hw : ∀ m, 0 ≤ w m) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) {α β γ α' β' γ' : ℝ}
    (a0 : 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ) (a2 : α ≤ Real.pi / 2 ∧ β ≤ Real.pi / 2 ∧ γ ≤ Real.pi / 2) (sum : Real.pi ≤ α + β + γ)
    (h : Real.cos α = 2 * w x + Real.cos β * Real.cos γ ∧ Real.cos β = 2 * w y + Real.cos α * Real.cos γ ∧ Real.cos γ = 2 * w (x + y) + Real.cos α * Real.cos β)
    (a0' : 0 ≤ α' ∧ 0 ≤ β' ∧ 0 ≤ γ') (a2' : α' ≤ Real.pi / 2 ∧ β' ≤ Real.pi / 2 ∧ γ' ≤ Real.pi / 2)
    (h' : Real.cos α' = 2 * w x + Real.cos β' * Real.cos γ' ∧ Real.cos β' = 2 * w y + Real.cos α' * Real.cos γ' ∧ Real.cos γ' = 2 * w (x + y) + Real.cos α' * Real.cos β')
    (ne : ¬ (α = α' ∧ β = β' ∧ γ = γ')) : α' + β' + γ' < Real.pi := by
  by_contra k; push_neg at k
  have t := total_of_triangle hw b off a0.1 a0.2.1 a0.2.2 a2.1 a2.2.1 a2.2.2 sum h.1 h.2.1 h.2.2
  have t' := total_of_triangle hw b off a0'.1 a0'.2.1 a0'.2.2 a2'.1 a2'.2.1 a2'.2.2 k h'.1 h'.2.1 h'.2.2
  obtain ⟨n1, n2, n3, _⟩ := line b
  have v := fun a b' c' => (show at3 x y (x + y) a b' c' x = a ∧ at3 x y (x + y) a b' c' y = b' ∧ at3 x y (x + y) a b' c' (x + y) = c' from ⟨by simp [at3], by simp [at3, n1.symm], by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]⟩)
  have e : ∀ m, _ := fun m => tendsto_nhds_unique (t m) (t' m)
  have pi := Real.pi_pos
  have inj : ∀ {u v : ℝ}, 0 ≤ u → 0 ≤ v → u ≤ Real.pi / 2 → v ≤ Real.pi / 2 → Real.cos u / 2 = Real.cos v / 2 → u = v := fun h1 h2 h3 h4 h => Real.injOn_cos ⟨h1, by linarith⟩ ⟨h2, by linarith⟩ (by linarith)
  refine ne ⟨inj a0.1 a0'.1 a2.1 a2'.1 ?_, inj a0.2.1 a0'.2.1 a2.2.1 a2'.2.1 ?_, inj a0.2.2 a0'.2.2 a2.2.2 a2'.2.2 ?_⟩
  · have := e x; rwa [(v _ _ _).1, (v _ _ _).1] at this
  · have := e y; rwa [(v _ _ _).2.1, (v _ _ _).2.1] at this
  · have := e (x + y); rwa [(v _ _ _).2.2, (v _ _ _).2.2] at this
end Shape
#print axioms Shape.mem_upTo
#print axioms Shape.pair_other
#print axioms Shape.W_succ
#print axioms Shape.finite_iff_shape
#print axioms Shape.total_shape
#print axioms Shape.shape_total
#print axioms Shape.walls
#print axioms Shape.edge_iff_flat
#print axioms Shape.line_angles
#print axioms Shape.triangle_of_total
#print axioms Shape.total_of_triangle
#print axioms Shape.corners
#print axioms Shape.edge_iff_half_turn
#print axioms Shape.other_is_hyperbolic
#print axioms Shape.one_x_one_y
