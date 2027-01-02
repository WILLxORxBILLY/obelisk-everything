import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Tactic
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
end Shape
