import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic
/-! # The mean number of steps from a part to its whole. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 198)
A row. Take all straight things over m + 1 start items, each once. There are 2^m Cat m of them. One item is u; i items lie to the left of it, j to the right, i + j = m. A step is a part that has u in it, the
whole counted in and u itself not. A spread between, with p more items to the left and q to the right, is a part of just 2^m Cat (p + q) Cat (m - p - q) of the wholes: cut the part out, and put one item in its
place. So the mean number of steps, u itself counted in, is the sum over all spreads between (step 186) of Cat (p + q) Cat (m - p - q) / Cat m.
1. `partial`: the sum of the first of these products, by telescoping. 2. `all_between`: the sum over all spreads between is 2 (2i+1) (2j+1) B i B j / ((m+1) (m+2)), with B k = (2k choose k), for all i, j.
3. `mean_steps`: divided by Cat m that is 2 (2i+1) (2j+1) B i B j / ((m+2) B m).
4. `how_often`: cutting out, for the wholes themselves: a spread of s + 1 items is a part of Cat s Cat (m - s) of the Cat m trees. 5. `steps_are_parts`: the steps above an item, and one for the item, are the parts
   that have it in them. 6. `mean_of_wholes`: so the formula of 3 is the mean over all wholes. -/
open Finset Nat
namespace MeanSteps
def B (k : ℕ) : ℚ := centralBinom k
theorem B_pos (k : ℕ) : 0 < B k := by unfold B; exact_mod_cast centralBinom_pos k
theorem B_next (k : ℕ) : B (k + 1) = 2 * (2 * k + 1) * B k / (k + 1) := by
  have h : ((k + 1 : ℕ) : ℚ) * (centralBinom (k + 1) : ℚ) = ((2 * (2 * k + 1) * centralBinom k : ℕ) : ℚ) := by exact_mod_cast succ_mul_centralBinom_succ k
  unfold B; rw [eq_div_iff (by positivity)]; push_cast at h; linarith
theorem cat (k : ℕ) : (catalan k : ℚ) = B k / (k + 1) := by
  have h : ((k + 1 : ℕ) : ℚ) * (catalan k : ℚ) = (centralBinom k : ℚ) := by exact_mod_cast succ_mul_catalan_eq_centralBinom k
  unfold B; rw [eq_div_iff (by positivity)]; push_cast at h; linarith
/-- wholes with a given part of s + 1 items, in units of 2^m -/
def c (m s : ℕ) : ℚ := catalan s * catalan (m - s)
def g (m j : ℕ) : ℚ := B j * B (m + 1 - j) * (2 * j - m - 1) / (2 * (m + 1) * (m + 2))
theorem g_step (i k : ℕ) : g (i + k) (i + 1) - g (i + k) i = c (i + k) i := by
  unfold g c
  rw [show i + k + 1 - (i + 1) = k by omega, show i + k + 1 - i = k + 1 by omega, show i + k - i = k by omega, cat, cat, B_next i, B_next k]
  have h1 : (i : ℚ) + 1 ≠ 0 := by positivity
  have h2 : (k : ℚ) + 1 ≠ 0 := by positivity
  have h3 : (i : ℚ) + k + 1 ≠ 0 := by positivity
  have h4 : (i : ℚ) + k + 2 ≠ 0 := by positivity
  push_cast; field_simp; ring
/-- **1.** -/
theorem partial_sum (m : ℕ) : ∀ i, i ≤ m → ∑ s ∈ range (i + 1), c m s = g m (i + 1) - g m 0
  | 0, _ => by have := g_step 0 m; rw [zero_add] at this; rw [sum_range_one]; exact this.symm
  | i + 1, h => by
    rw [sum_range_succ, partial_sum m i (by omega)]
    obtain ⟨k, rfl⟩ : ∃ k, m = i + 1 + k := ⟨m - (i + 1), by omega⟩
    rw [← g_step (i + 1) k]; ring
theorem c_symm {m s : ℕ} (h : s ≤ m) : c m (m - s) = c m s := by unfold c; rw [show m - (m - s) = s by omega, mul_comm]
/-- all spreads between: p more to the left, q more to the right -/
def E (i j : ℕ) : ℚ := ∑ p ∈ range (i + 1), ∑ q ∈ range (j + 1), c (i + j) (p + q)
theorem shift (i j : ℕ) : E (i + 1) j - E i (j + 1) = ∑ s ∈ range (j + 1), c (i + j + 1) s - ∑ s ∈ range (i + 1), c (i + j + 1) s := by
  have a : E (i + 1) j = ∑ p ∈ range (i + 1), ∑ q ∈ range (j + 1), c (i + j + 1) (p + q) + ∑ q ∈ range (j + 1), c (i + j + 1) (i + 1 + q) := by
    unfold E; rw [show i + 1 + j = i + j + 1 by ring, sum_range_succ]
  have b : E i (j + 1) = ∑ p ∈ range (i + 1), ∑ q ∈ range (j + 1), c (i + j + 1) (p + q) + ∑ p ∈ range (i + 1), c (i + j + 1) (p + (j + 1)) := by
    unfold E; rw [show i + (j + 1) = i + j + 1 by ring, ← sum_add_distrib]; exact sum_congr rfl fun p _ => sum_range_succ _ _
  have e1 : ∑ q ∈ range (j + 1), c (i + j + 1) (i + 1 + q) = ∑ s ∈ range (j + 1), c (i + j + 1) s := by
    rw [← sum_range_reflect]; refine sum_congr rfl fun q hq => ?_
    have := mem_range.1 hq; rw [← c_symm (show q ≤ i + j + 1 by omega)]; congr 1; omega
  have e2 : ∑ p ∈ range (i + 1), c (i + j + 1) (p + (j + 1)) = ∑ s ∈ range (i + 1), c (i + j + 1) s := by
    rw [← sum_range_reflect]; refine sum_congr rfl fun q hq => ?_
    have := mem_range.1 hq; rw [← c_symm (show q ≤ i + j + 1 by omega)]; congr 1; omega
  rw [a, b, e1, e2]; ring
/-- **2.** -/
theorem all_between : ∀ i j : ℕ, E i j = 2 * (2 * i + 1) * (2 * j + 1) * B i * B j / ((i + j + 1) * (i + j + 2))
  | 0, j => by
    have b0 : B 0 = 1 := by unfold B; simp
    have h : E 0 j = ∑ s ∈ range (j + 1), c j s := by unfold E; simp
    rw [h, partial_sum j j le_rfl]; unfold g
    rw [show j + 1 - (j + 1) = 0 by omega, show j + 1 - 0 = j + 1 by omega, b0, B_next j]
    have h1 : (j : ℚ) + 1 ≠ 0 := by positivity
    have h2 : (j : ℚ) + 2 ≠ 0 := by positivity
    push_cast; field_simp; ring
  | i + 1, j => by
    have s := shift i j
    rw [all_between i (j + 1), partial_sum _ j (by omega), partial_sum _ i (by omega)] at s
    have e : E (i + 1) j = 2 * (2 * (i : ℚ) + 1) * (2 * ((j + 1 : ℕ) : ℚ) + 1) * B i * B (j + 1) / ((i + ((j + 1 : ℕ) : ℚ) + 1) * (i + ((j + 1 : ℕ) : ℚ) + 2)) + (g (i + j + 1) (j + 1) - g (i + j + 1) (i + 1)) := by linarith
    rw [e]; unfold g
    rw [show i + j + 1 + 1 - (j + 1) = i + 1 by omega, show i + j + 1 + 1 - (i + 1) = j + 1 by omega, B_next i, B_next j]
    have h1 : (i : ℚ) + 1 ≠ 0 := by positivity
    have h2 : (j : ℚ) + 1 ≠ 0 := by positivity
    have h3 : (i : ℚ) + j + 1 + 1 ≠ 0 := by positivity
    have h4 : (i : ℚ) + j + 1 + 2 ≠ 0 := by positivity
    have h5 : (i : ℚ) + (j + 1) + 1 ≠ 0 := by positivity
    have h6 : (i : ℚ) + (j + 1) + 2 ≠ 0 := by positivity
    have h7 : (i : ℚ) + 1 + j + 1 ≠ 0 := by positivity
    have h8 : (i : ℚ) + 1 + j + 2 ≠ 0 := by positivity
    push_cast; field_simp; ring
/-- **3.** the mean number of steps, u itself counted in -/
theorem mean_steps (i j : ℕ) : E i j / catalan (i + j) = 2 * (2 * i + 1) * (2 * j + 1) * B i * B j / ((i + j + 2) * B (i + j)) := by
  rw [all_between, cat]; have := (B_pos (i + j)).ne'
  have h1 : (i : ℚ) + j + 1 ≠ 0 := by positivity
  have h2 : (i : ℚ) + j + 2 ≠ 0 := by positivity
  push_cast; field_simp; ring
/-! ## The wholes themselves: a tree says which parts were joined; its leaves are the items, from left to right. (Which maker came first gives a factor 2^m, the same for all.) -/
open Tree
/-- steps from the item at place i up to the whole -/
def up : Tree Unit → ℕ → ℕ
  | .nil, _ => 0
  | .node _ l r, i => (if i ≤ l.numNodes then up l i else up r (i - l.numNodes - 1)) + 1
/-- 1 if the whole has a part that goes from the item at place x to the item at place e, and 0 if not -/
def has : Tree Unit → ℕ → ℕ → ℕ
  | .nil, x, e => if x = 0 ∧ e = 0 then 1 else 0
  | .node _ l r, x, e => if x = 0 ∧ e = l.numNodes + r.numNodes + 1 then 1 else if e ≤ l.numNodes then has l x e else if l.numNodes + 1 ≤ x then has r (x - l.numNodes - 1) (e - l.numNodes - 1) else 0
/-- a sum over all wholes, by the last join -/
theorem over (f : Tree Unit → ℕ) (n : ℕ) : ∑ t ∈ treesOfNumNodesEq (n + 1), f t = ∑ ab ∈ antidiagonal n, ∑ l ∈ treesOfNumNodesEq ab.1, ∑ r ∈ treesOfNumNodesEq ab.2, f (.node () l r) := by
  rw [treesOfNumNodesEq_succ, sum_biUnion]
  · refine sum_congr rfl fun ab _ => ?_
    rw [sum_map, sum_product]; rfl
  · intro ab _ ab' _ ne
    rw [Function.onFun, disjoint_left]; intro t h1 h2; apply ne
    simp only [mem_map, mem_product, mem_treesOfNumNodesEq] at h1 h2
    obtain ⟨⟨l, r⟩, ⟨a1, a2⟩, rfl⟩ := h1
    obtain ⟨⟨l', r'⟩, ⟨b1, b2⟩, h⟩ := h2
    simp only [Function.Embedding.coeFn_mk, Tree.node.injEq, true_and] at h
    obtain ⟨rfl, rfl⟩ := h
    exact Prod.ext (a1.symm.trans b1) (a2.symm.trans b2)
theorem glue (n x s : ℕ) (h : x + s ≤ n + 1) (hs : s ≤ n) : ∑ a ∈ range (n + 1), (if x + s ≤ a then catalan (a - s) * catalan (n - a) else if a + 1 ≤ x then catalan a * catalan (n - a - s) else 0) = catalan (n + 1 - s) := by
  rw [show n + 1 - s = (n - s) + 1 by omega, catalan_succ', Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => catalan i * catalan j) (n - s)]
  rw [show n + 1 = x + (s + (n + 1 - s - x)) by omega, sum_range_add, sum_range_add, show (n - s).succ = x + (n + 1 - s - x) by omega, sum_range_add]
  have z : ∑ y ∈ range s, (if x + s ≤ x + y then catalan (x + y - s) * catalan (n - (x + y)) else if x + y + 1 ≤ x then catalan (x + y) * catalan (n - (x + y) - s) else 0) = 0 :=
    sum_eq_zero fun y hy => by have := mem_range.1 hy; rw [if_neg (by omega), if_neg (by omega)]
  rw [z, zero_add]; congr 1
  · refine sum_congr rfl fun a ha => ?_
    have := mem_range.1 ha; rw [if_neg (by omega), if_pos (by omega)]; congr 2; omega
  · refine sum_congr rfl fun y hy => ?_
    rw [if_pos (by omega)]; congr 2 <;> omega
/-- **4. How often a given spread is a part:** cut it out and put one item there. -/
theorem how_often : ∀ m x e : ℕ, x ≤ e → e ≤ m → ∑ t ∈ treesOfNumNodesEq m, has t x e = catalan (e - x) * catalan (m - (e - x)) := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro x e h1 h2
    cases m with
    | zero => obtain rfl : e = 0 := by omega
              obtain rfl : x = 0 := by omega
              simp [has]
    | succ n =>
      rw [over]
      by_cases w : x = 0 ∧ e = n + 1
      · obtain ⟨rfl, rfl⟩ := w
        have : ∀ ab ∈ antidiagonal n, ∑ l ∈ treesOfNumNodesEq ab.1, ∑ r ∈ treesOfNumNodesEq ab.2, has (.node () l r) 0 (n + 1) = catalan ab.1 * catalan ab.2 := fun ab hab => by
          have e1 := mem_antidiagonal.1 hab
          rw [← treesOfNumNodesEq_card_eq_catalan, ← treesOfNumNodesEq_card_eq_catalan, card_eq_sum_ones, sum_mul]
          refine sum_congr rfl fun l hl => ?_
          rw [one_mul, card_eq_sum_ones]; refine sum_congr rfl fun r hr => ?_
          have a := mem_treesOfNumNodesEq.1 hl; have b := mem_treesOfNumNodesEq.1 hr
          exact if_pos (show 0 = 0 ∧ n + 1 = l.numNodes + r.numNodes + 1 from ⟨rfl, by omega⟩)
        rw [sum_congr rfl this, ← catalan_succ']; simp
      · obtain ⟨s, rfl⟩ : ∃ s, e = x + s := ⟨e - x, by omega⟩
        have hs : s ≤ n := by by_contra k; exact w ⟨by omega, by omega⟩
        have : ∀ ab ∈ antidiagonal n, ∑ l ∈ treesOfNumNodesEq ab.1, ∑ r ∈ treesOfNumNodesEq ab.2, has (.node () l r) x (x + s) =
            catalan s * (if x + s ≤ ab.1 then catalan (ab.1 - s) * catalan ab.2 else if ab.1 + 1 ≤ x then catalan ab.1 * catalan (ab.2 - s) else 0) := fun ab hab => by
          have e1 := mem_antidiagonal.1 hab
          have simple : ∀ l ∈ treesOfNumNodesEq ab.1, ∀ r ∈ treesOfNumNodesEq ab.2, has (.node () l r) x (x + s) = if x + s ≤ ab.1 then has l x (x + s) else if ab.1 + 1 ≤ x then has r (x - ab.1 - 1) (x + s - ab.1 - 1) else 0 := fun l hl r hr => by
            have a := mem_treesOfNumNodesEq.1 hl; have b := mem_treesOfNumNodesEq.1 hr
            simp only [has]; rw [if_neg (by omega), a]
          rw [sum_congr rfl fun l hl => sum_congr rfl fun r hr => simple l hl r hr]
          split_ifs with c1 c2
          · simp only [sum_const, smul_eq_mul]
            rw [← mul_sum, ih ab.1 (by omega) x (x + s) h1 c1, treesOfNumNodesEq_card_eq_catalan, show x + s - x = s by omega]; ring
          · rw [sum_const, smul_eq_mul, ih ab.2 (by omega) _ _ (by omega) (by omega), treesOfNumNodesEq_card_eq_catalan, show x + s - ab.1 - 1 - (x - ab.1 - 1) = s by omega]; ring
          · simp
        rw [sum_congr rfl this, ← mul_sum, show x + s - x = s by omega]; congr 1
        rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => if x + s ≤ a then catalan (a - s) * catalan b else if a + 1 ≤ x then catalan a * catalan (b - s) else 0) n]
        exact glue n x s h2 hs
/-- **5.** The steps above an item, and one for the item itself: the parts that have it in them. -/
theorem steps_are_parts : ∀ (t : Tree Unit) (i : ℕ), i ≤ t.numNodes → ∑ x ∈ range (i + 1), ∑ y ∈ range (t.numNodes - i + 1), has t x (i + y) = up t i + 1
  | .nil, i, h => by
    have : i = 0 := by simpa [numNodes] using h
    subst this; simp [has, up, numNodes, Finset.filter_singleton]
  | .node _ l r, i, h => by
    have n1 : (Tree.node () l r).numNodes = l.numNodes + r.numNodes + 1 := rfl
    rw [n1] at h ⊢
    have two : ∀ x y, has (.node () l r) x (i + y) = (if x = 0 ∧ y = l.numNodes + r.numNodes + 1 - i then 1 else 0) + (if i + y ≤ l.numNodes then has l x (i + y) else if l.numNodes + 1 ≤ x then has r (x - l.numNodes - 1) (i + y - l.numNodes - 1) else 0) := fun x y => by
      simp only [has]
      by_cases w : x = 0 ∧ i + y = l.numNodes + r.numNodes + 1
      · rw [if_pos w, if_pos ⟨w.1, by omega⟩, if_neg (by omega), if_neg (by omega)]
      · rw [if_neg w, if_neg (show ¬ (x = 0 ∧ y = l.numNodes + r.numNodes + 1 - i) from fun q => w ⟨q.1, by omega⟩), zero_add]
    have one : ∑ x ∈ range (i + 1), ∑ y ∈ range (l.numNodes + r.numNodes + 1 - i + 1), (if x = 0 ∧ y = l.numNodes + r.numNodes + 1 - i then 1 else 0) = 1 := by
      rw [sum_eq_single 0 (fun x _ hx => sum_eq_zero fun y _ => if_neg fun q => hx q.1) (fun q => absurd (mem_range.2 (by omega)) q),
        sum_eq_single (l.numNodes + r.numNodes + 1 - i) (fun y _ hy => if_neg fun q => hy q.2) (fun q => absurd (mem_range.2 (by omega)) q), if_pos ⟨rfl, rfl⟩]
    simp only [two, sum_add_distrib]; rw [one]
    by_cases c : i ≤ l.numNodes
    · have := steps_are_parts l i c
      have e : ∑ x ∈ range (i + 1), ∑ y ∈ range (l.numNodes + r.numNodes + 1 - i + 1), (if i + y ≤ l.numNodes then has l x (i + y) else if l.numNodes + 1 ≤ x then has r (x - l.numNodes - 1) (i + y - l.numNodes - 1) else 0) = up l i + 1 := by
        rw [← this]; refine sum_congr rfl fun x hx => ?_
        have hx := mem_range.1 hx
        rw [show l.numNodes + r.numNodes + 1 - i + 1 = (l.numNodes - i + 1) + (r.numNodes + 1) by omega, sum_range_add]
        rw [sum_congr rfl fun y hy => if_pos (show i + y ≤ l.numNodes by have := mem_range.1 hy; omega)]
        rw [sum_eq_zero fun y _ => (if_neg (show ¬ i + (l.numNodes - i + 1 + y) ≤ l.numNodes by omega)).trans (if_neg (by omega)), add_zero]
      rw [e]; simp only [up]; rw [if_pos c]; ring
    · have := steps_are_parts r (i - l.numNodes - 1) (by omega)
      have e : ∑ x ∈ range (i + 1), ∑ y ∈ range (l.numNodes + r.numNodes + 1 - i + 1), (if i + y ≤ l.numNodes then has l x (i + y) else if l.numNodes + 1 ≤ x then has r (x - l.numNodes - 1) (i + y - l.numNodes - 1) else 0) = up r (i - l.numNodes - 1) + 1 := by
        rw [← this, show i + 1 = (l.numNodes + 1) + (i - l.numNodes - 1 + 1) by omega, sum_range_add]
        rw [sum_eq_zero fun x hx => sum_eq_zero fun y _ => (if_neg (show ¬ i + y ≤ l.numNodes by omega)).trans (if_neg (show ¬ l.numNodes + 1 ≤ x by have := mem_range.1 hx; omega)), zero_add]
        refine sum_congr rfl fun x _ => ?_
        rw [show l.numNodes + r.numNodes + 1 - i + 1 = r.numNodes - (i - l.numNodes - 1) + 1 by omega]
        refine sum_congr rfl fun y _ => ?_
        rw [if_neg (by omega), if_pos (by omega)]; congr 1 <;> omega
      rw [e]; simp only [up]; rw [if_neg c]; ring
/-- **6. All together, for the wholes themselves:** the mean, over all wholes with i items to the left and j to the right of u, of the steps from u, and one for u itself. -/
theorem mean_of_wholes (i j : ℕ) : (∑ t ∈ treesOfNumNodesEq (i + j), ((up t i : ℚ) + 1)) / ((treesOfNumNodesEq (i + j)).card : ℚ) = 2 * (2 * i + 1) * (2 * j + 1) * B i * B j / ((i + j + 2) * B (i + j)) := by
  rw [← mean_steps, treesOfNumNodesEq_card_eq_catalan]; congr 1
  have a : ∑ t ∈ treesOfNumNodesEq (i + j), (up t i + 1) = ∑ x ∈ range (i + 1), ∑ y ∈ range (j + 1), catalan (i + y - x) * catalan (i + j - (i + y - x)) := by
    have : ∀ t ∈ treesOfNumNodesEq (i + j), up t i + 1 = ∑ x ∈ range (i + 1), ∑ y ∈ range (j + 1), has t x (i + y) := fun t ht => by
      have n := mem_treesOfNumNodesEq.1 ht
      rw [← steps_are_parts t i (by omega), n, show i + j - i = j by omega]
    rw [sum_congr rfl this, sum_comm]; refine sum_congr rfl fun x hx => ?_
    rw [sum_comm]; refine sum_congr rfl fun y hy => ?_
    have := mem_range.1 hx; have := mem_range.1 hy; exact how_often _ _ _ (by omega) (by omega)
  have b : ((∑ t ∈ treesOfNumNodesEq (i + j), (up t i + 1) : ℕ) : ℚ) = E i j := by
    rw [a]; unfold E c; push_cast; rw [← sum_range_reflect]
    refine sum_congr rfl fun p hp => sum_congr rfl fun q _ => ?_
    have := mem_range.1 hp; rw [show i + q - (i + 1 - 1 - p) = p + q by omega]
  rw [← b]; push_cast; rfl
end MeanSteps
#print axioms MeanSteps.partial_sum
#print axioms MeanSteps.all_between
#print axioms MeanSteps.mean_steps
#print axioms MeanSteps.how_often
#print axioms MeanSteps.steps_are_parts
#print axioms MeanSteps.mean_of_wholes
