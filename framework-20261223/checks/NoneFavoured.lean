import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
/-! # None favoured, none ahead

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 132. Which comparison goes next is open (F20's A2). By step 93 every
comparison of two others is allowed, and each is done once (decision 2). Suppose none is favoured: at each act, every ready comparison is as likely as
any other. That chance is supplied. This file says what follows on one pair, for the process itself, with real things in a real record.
1. `ready_count`: how many comparisons are ready depends only on how many things there are of each meaning.
2. `near_balance`: V is the sum of the squared differences of the three numbers. From any start with an x and a y, its mean after n acts is at most
   V(start) + n (2 + V(start)/2). The numbers themselves grow like n, and so their differences only like the square root of n.
3. `balance`: so the shares become equal: the mean of the squared differences of the shares goes to nothing.
For large starts the numbers follow x' = 2 y z, y' = 2 z x, z' = 2 x y (`Grows`; that they do is Kurtz's theorem, not proved here).
4. `squares`: then x², y² and z² all grow by one and the same amount.
5. `quarter_turn`: from equally many x and y, a of each, x = y = a / cos(2at) and z = a tan(2at), and it is over at 2at = a quarter turn. -/
open Finset Filter Topology
namespace NoneFavoured
/-- things on one pair: the meanings 0, 1, 2 stand for x, y, x + y -/
inductive Item | start (m : Fin 3) (j : ℕ) | made (u v : Item)
deriving DecidableEq
open Item
/-- two others make the third meaning -/
def mean : Item → Fin 3 | start m _ => m | made u v => -(mean u + mean v)
def isMade : Item → Bool | start _ _ => false | made _ _ => true
abbrev Rec := Finset Item
/-- the comparisons that are ready: both there, other, and not yet done -/
def ready (R : Rec) : Finset (Item × Item) := (R ×ˢ R).filter fun p => mean p.1 ≠ mean p.2 ∧ made p.1 p.2 ∉ R
def act (R : Rec) (p : Item × Item) : Rec := insert (made p.1 p.2) R
/-- **None favoured.** The mean of f after n acts, where each act is any of the ready ones, all alike -/
noncomputable def Ex (f : Rec → ℝ) : ℕ → Rec → ℝ
  | 0, R => f R
  | n + 1, R => (∑ p ∈ ready R, Ex f n (act R p)) / (ready R).card
/-- how many things of meaning m there are -/
def k (R : Rec) (m : Fin 3) : ℕ := (R.filter fun i => mean i = m).card
/-- a record of the process: s m start items of meaning m, and every made thing made of two others that are there -/
structure Good (s : Fin 3 → ℕ) (R : Rec) : Prop where
  starts : ∀ m, (R.filter fun i => mean i = m ∧ isMade i = false).card = s m
  closed : ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ mean u ≠ mean v
theorem mem_ready {R : Rec} {p : Item × Item} : p ∈ ready R ↔ (p.1 ∈ R ∧ p.2 ∈ R) ∧ mean p.1 ≠ mean p.2 ∧ made p.1 p.2 ∉ R := by unfold ready; rw [mem_filter, mem_product]
theorem Good.act {s : Fin 3 → ℕ} {R : Rec} (g : Good s R) {p : Item × Item} (hp : p ∈ ready R) : Good s (act R p) := by
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_ready.1 hp
  refine ⟨fun m => ?_, fun u v h => ?_⟩
  · rw [← g.starts m]; unfold NoneFavoured.act; rw [filter_insert, if_neg (by rintro ⟨_, h⟩; exact Bool.noConfusion h)]
  · rcases mem_insert.1 h with h | h
    · injection h with e1 e2; rw [e1, e2]; exact ⟨mem_insert_of_mem h1, mem_insert_of_mem h2, h3⟩
    · obtain ⟨a, b, c⟩ := g.closed u v h; exact ⟨mem_insert_of_mem a, mem_insert_of_mem b, c⟩
theorem k_act {R : Rec} {p : Item × Item} (hp : p ∈ ready R) (m : Fin 3) : k (act R p) m = k R m + if -(mean p.1 + mean p.2) = m then 1 else 0 := by
  obtain ⟨_, _, h4⟩ := mem_ready.1 hp
  unfold k act; rw [filter_insert]; split_ifs with h h' h'
  · rw [card_insert_of_not_mem fun q => h4 (mem_filter.1 q).1]
  · exact absurd h h'
  · exact absurd h' h
  · rfl
theorem card_act {R : Rec} {p : Item × Item} (hp : p ∈ ready R) : (act R p).card = R.card + 1 := card_insert_of_not_mem (mem_ready.1 hp).2.2
/-- how many ready comparisons make meaning m -/
def r (R : Rec) (m : Fin 3) : ℕ := ((ready R).filter fun p => -(mean p.1 + mean p.2) = m).card
/-- **The number of ready comparisons is fixed by how many things there are.** -/
theorem ready_count {s : Fin 3 → ℕ} {R : Rec} (g : Good s R) (m : Fin 3) : r R m + k R m = 2 * (k R (m + 1) * k R (m + 2)) + s m := by
  classical
  let A := (R ×ˢ R).filter fun p => mean p.1 ≠ mean p.2 ∧ -(mean p.1 + mean p.2) = m
  have hA : A.card = 2 * (k R (m + 1) * k R (m + 2)) := by
    have e : A = ((R.filter fun i => mean i = m + 1) ×ˢ (R.filter fun i => mean i = m + 2)) ∪ ((R.filter fun i => mean i = m + 2) ×ˢ (R.filter fun i => mean i = m + 1)) := by
      have key : ∀ a b m : Fin 3, (a ≠ b ∧ -(a + b) = m) ↔ (a = m + 1 ∧ b = m + 2) ∨ (a = m + 2 ∧ b = m + 1) := by decide
      ext p; simp only [A, mem_filter, mem_product, mem_union, key]; tauto
    have d : Disjoint ((R.filter fun i => mean i = m + 1) ×ˢ (R.filter fun i => mean i = m + 2)) ((R.filter fun i => mean i = m + 2) ×ˢ (R.filter fun i => mean i = m + 1)) := by
      rw [disjoint_left]; intro p h1 h2
      have a := (mem_filter.1 (mem_product.1 h1).1).2; have b := (mem_filter.1 (mem_product.1 h2).1).2
      have : ∀ m : Fin 3, m + 1 ≠ m + 2 := by decide
      exact this m (a.symm.trans b)
    rw [e, card_union_of_disjoint d, card_product, card_product]; unfold k; ring
  have split : A.card = r R m + (A.filter fun p => made p.1 p.2 ∈ R).card := by
    rw [← filter_card_add_filter_neg_card_eq_card (s := A) (fun p => made p.1 p.2 ∉ R)]; congr 1
    · unfold r ready; congr 1; ext p; simp only [A, mem_filter]; tauto
    · congr 1; ext p; simp only [mem_filter, not_not]
  have done : (A.filter fun p => made p.1 p.2 ∈ R).card = (R.filter fun i => mean i = m ∧ isMade i = true).card := by
    refine card_bij (fun p _ => made p.1 p.2) (fun p hp => ?_) (fun p _ q _ h => ?_) fun i hi => ?_
    · have h := mem_filter.1 hp; exact mem_filter.2 ⟨h.2, (mem_filter.1 h.1).2.2, rfl⟩
    · injection h with h1 h2; exact Prod.ext h1 h2
    · obtain ⟨h1, h2, h3⟩ := mem_filter.1 hi
      cases i with
      | start m j => exact Bool.noConfusion h3
      | made u v =>
        obtain ⟨a, b, c⟩ := g.closed u v h1
        exact ⟨(u, v), mem_filter.2 ⟨mem_filter.2 ⟨mem_product.2 ⟨a, b⟩, c, h2⟩, h1⟩, rfl⟩
  have parts : k R m = s m + (R.filter fun i => mean i = m ∧ isMade i = true).card := by
    rw [← g.starts m]; unfold k
    rw [← filter_card_add_filter_neg_card_eq_card (s := R.filter fun i => mean i = m) (fun i => isMade i = false), filter_filter, filter_filter]
    simp only [Bool.not_eq_false]
  omega
/-- how far the three numbers are from being the same -/
def V (R : Rec) : ℝ := ((k R 0 : ℝ) - k R 1) ^ 2 + ((k R 1 : ℝ) - k R 2) ^ 2 + ((k R 2 : ℝ) - k R 0) ^ 2
def V0 (s : Fin 3 → ℕ) : ℝ := ((s 0 : ℝ) - s 1) ^ 2 + ((s 1 : ℝ) - s 2) ^ 2 + ((s 2 : ℝ) - s 0) ^ 2
theorem V0_nonneg (s : Fin 3 → ℕ) : 0 ≤ V0 s := by unfold V0; positivity
theorem k_ge {s : Fin 3 → ℕ} {R : Rec} (g : Good s R) (m : Fin 3) : s m ≤ k R m := by
  rw [← g.starts m]; unfold k; exact card_le_card fun i hi => mem_filter.2 ⟨(mem_filter.1 hi).1, (mem_filter.1 hi).2.1⟩
theorem sum_ready (R : Rec) (f : Fin 3 → ℝ) : ∑ p ∈ ready R, f (-(mean p.1 + mean p.2)) = r R 0 * f 0 + r R 1 * f 1 + r R 2 * f 2 := by
  rw [← sum_fiberwise (ready R) (fun p => -(mean p.1 + mean p.2)) fun p => f (-(mean p.1 + mean p.2)), Fin.sum_univ_three]
  have : ∀ m, ∑ p ∈ (ready R).filter (fun p => -(mean p.1 + mean p.2) = m), f (-(mean p.1 + mean p.2)) = r R m * f m := by
    intro m; rw [sum_congr rfl fun p hp => by rw [(mem_filter.1 hp).2], sum_const, nsmul_eq_mul]; rfl
  rw [this, this, this]
theorem card_ready (R : Rec) : ((ready R).card : ℝ) = r R 0 + r R 1 + r R 2 := by have := sum_ready R fun _ => 1; simpa using this
/-- there is always a next act, if x and y are in the start -/
theorem ready_pos {s : Fin 3 → ℕ} {R : Rec} (g : Good s R) (h0 : 1 ≤ s 0) (h1 : 1 ≤ s 1) : 1 ≤ (ready R).card := by
  have e : (ready R).card = r R 0 + r R 1 + r R 2 := by exact_mod_cast card_ready R
  have a := ready_count g 0; have b := ready_count g 1; have c := ready_count g 2
  have x := le_trans h0 (k_ge g 0); have y := le_trans h1 (k_ge g 1)
  simp only [show (0 : Fin 3) + 1 = 1 from rfl, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl, show (2 : Fin 3) + 1 = 0 from rfl, show (2 : Fin 3) + 2 = 1 from rfl] at a b c
  obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le x; obtain ⟨v, hv⟩ := Nat.exists_eq_add_of_le y
  rw [hu, hv] at a b c; rw [e]; ring_nf at a b c ⊢; nlinarith [Nat.zero_le (u * v), Nat.zero_le (u * k R 2), Nat.zero_le (v * k R 2)]
/-- **One act.** On the mean, the distance from balance grows by no more than a fixed amount, however far away the record is. -/
theorem one_act {s : Fin 3 → ℕ} {R : Rec} (g : Good s R) (h0 : 1 ≤ s 0) (h1 : 1 ≤ s 1) : ∑ p ∈ ready R, V (act R p) ≤ (ready R).card * (V R + (2 + V0 s / 2)) := by
  have c1 : (1 : ℝ) ≤ (ready R).card := by exact_mod_cast ready_pos g h0 h1
  let S : ℝ := k R 0 + k R 1 + k R 2
  have step : ∀ p ∈ ready R, V (act R p) = V R + 2 + 2 * (3 * (k R (-(mean p.1 + mean p.2)) : ℝ) - S) := by
    intro p hp
    have key : ∀ m : Fin 3, m = 0 ∨ m = 1 ∨ m = 2 := by decide
    unfold V; simp only [k_act hp]
    rcases key (-(mean p.1 + mean p.2)) with h | h | h <;> rw [h] <;> simp [S] <;> ring
  rw [sum_congr rfl step, sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_sum, sum_ready R fun m => 3 * (k R m : ℝ) - S]
  have a := ready_count g 0; have b := ready_count g 1; have c := ready_count g 2
  simp only [show (0 : Fin 3) + 1 = 1 from rfl, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl, show (2 : Fin 3) + 1 = 0 from rfl, show (2 : Fin 3) + 2 = 1 from rfl] at a b c
  have a' : (r R 0 : ℝ) = 2 * (k R 1 * k R 2) + s 0 - k R 0 := by have : (r R 0 : ℝ) + k R 0 = 2 * (k R 1 * k R 2) + s 0 := (by exact_mod_cast a); linarith
  have b' : (r R 1 : ℝ) = 2 * (k R 2 * k R 0) + s 1 - k R 1 := by have : (r R 1 : ℝ) + k R 1 = 2 * (k R 2 * k R 0) + s 1 := (by exact_mod_cast b); linarith
  have c' : (r R 2 : ℝ) = 2 * (k R 0 * k R 1) + s 2 - k R 2 := by have : (r R 2 : ℝ) + k R 2 = 2 * (k R 0 * k R 1) + s 2 := (by exact_mod_cast c); linarith
  have x0 : (0 : ℝ) ≤ k R 0 := Nat.cast_nonneg _; have y0 : (0 : ℝ) ≤ k R 1 := Nat.cast_nonneg _; have z0 : (0 : ℝ) ≤ k R 2 := Nat.cast_nonneg _
  have main : 2 * (r R 0 * (3 * (k R 0 : ℝ) - S) + r R 1 * (3 * (k R 1 : ℝ) - S) + r R 2 * (3 * (k R 2 : ℝ) - S)) ≤ V0 s / 2 := by
    rw [a', b', c']; show 2 * (_ * (3 * (k R 0 : ℝ) - (k R 0 + k R 1 + k R 2)) + _ * (3 * (k R 1 : ℝ) - (k R 0 + k R 1 + k R 2)) + _ * (3 * (k R 2 : ℝ) - (k R 0 + k R 1 + k R 2))) ≤ _
    unfold V0
    generalize (k R 0 : ℝ) = x at *; generalize (k R 1 : ℝ) = y at *; generalize (k R 2 : ℝ) = z at *; generalize (s 0 : ℝ) = p; generalize (s 1 : ℝ) = q; generalize (s 2 : ℝ) = w
    have t1 := mul_nonneg x0 (sq_nonneg (y - z)); have t2 := mul_nonneg y0 (sq_nonneg (z - x)); have t3 := mul_nonneg z0 (sq_nonneg (x - y))
    have u1 := sq_nonneg ((x - y) - (p - q) / 2); have u2 := sq_nonneg ((y - z) - (q - w) / 2); have u3 := sq_nonneg ((z - x) - (w - p) / 2)
    nlinarith
  have v0 := V0_nonneg s
  nlinarith [mul_le_mul_of_nonneg_right c1 (by linarith : 0 ≤ V0 s / 2)]
/-- **None favoured, so none ahead.** After n acts the mean distance from balance is at most in proportion to n. -/
theorem near_balance {s : Fin 3 → ℕ} (h0 : 1 ≤ s 0) (h1 : 1 ≤ s 1) : ∀ (n : ℕ) {R : Rec}, Good s R → Ex V n R ≤ V R + n * (2 + V0 s / 2)
  | 0, R, _ => by simp [Ex]
  | n + 1, R, g => by
    have c1 : (0 : ℝ) < (ready R).card := by exact_mod_cast ready_pos g h0 h1
    show (∑ p ∈ ready R, Ex V n (act R p)) / _ ≤ _
    rw [div_le_iff₀ c1]
    calc _ ≤ ∑ p ∈ ready R, (V (act R p) + n * (2 + V0 s / 2)) := sum_le_sum fun p hp => near_balance h0 h1 n (g.act hp)
      _ = ∑ p ∈ ready R, V (act R p) + (ready R).card * (n * (2 + V0 s / 2)) := by rw [sum_add_distrib, sum_const, nsmul_eq_mul]
      _ ≤ (ready R).card * (V R + (2 + V0 s / 2)) + (ready R).card * (n * (2 + V0 s / 2)) := add_le_add_right (one_act g h0 h1) _
      _ = _ := by push_cast; ring
/-- the start: s m items of meaning m -/
def S (s : Fin 3 → ℕ) : Rec := univ.biUnion fun m => (range (s m)).image (start m)
theorem mem_S {s : Fin 3 → ℕ} {i : Item} : i ∈ S s ↔ ∃ m j, j < s m ∧ i = start m j := by
  unfold S; simp only [mem_biUnion, mem_univ, true_and, mem_image, mem_range]
  constructor
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
theorem starts_S (s : Fin 3 → ℕ) (m : Fin 3) : (S s).filter (fun i => mean i = m) = (range (s m)).image (start m) := by
  ext i; simp only [mem_filter, mem_S, mem_image, mem_range]
  constructor
  · rintro ⟨⟨m', j, h, rfl⟩, e⟩; have e : m' = m := e; subst e; exact ⟨j, h, rfl⟩
  · rintro ⟨j, h, rfl⟩; exact ⟨⟨m, j, h, rfl⟩, rfl⟩
theorem k_S (s : Fin 3 → ℕ) (m : Fin 3) : k (S s) m = s m := by
  unfold k; rw [starts_S, card_image_of_injective _ fun a b h => by injection h, card_range]
theorem good_S (s : Fin 3 → ℕ) : Good s (S s) := by
  refine ⟨fun m => ?_, fun u v h => ?_⟩
  · rw [← k_S s m]; unfold k; congr 1; ext i; simp only [mem_filter, mem_S]
    constructor
    · rintro ⟨h, e, _⟩; exact ⟨h, e⟩
    · rintro ⟨h, e⟩; refine ⟨h, e, ?_⟩; obtain ⟨_, _, _, rfl⟩ := h; rfl
  · obtain ⟨_, _, _, e⟩ := mem_S.1 h; exact Item.noConfusion e
/-- the same distance, for shares of the whole -/
noncomputable def share (R : Rec) : ℝ := V R / (R.card : ℝ) ^ 2
theorem share_eq (n : ℕ) : ∀ R : Rec, Ex share n R = Ex V n R / ((R.card : ℝ) + n) ^ 2 := by
  induction n with
  | zero => intro R; simp [Ex, share]
  | succ n ih =>
    intro R; show (∑ p ∈ ready R, Ex share n (act R p)) / _ = (∑ p ∈ ready R, Ex V n (act R p)) / _ / _
    rw [sum_congr rfl fun p hp => by rw [ih, card_act hp], ← sum_div, div_right_comm]; push_cast; congr 2; ring
/-- **In the end every kind is equally common,** from any start with an x and a y: the mean of the squared differences of their shares goes to nothing. -/
theorem balance {s : Fin 3 → ℕ} (h0 : 1 ≤ s 0) (h1 : 1 ≤ s 1) : Tendsto (fun n => Ex share n (S s)) atTop (𝓝 0) := by
  have pos : ∀ n R, 0 ≤ Ex V n R := by
    intro n; induction n with
    | zero => intro R; show 0 ≤ V R; unfold V; positivity
    | succ n ih => intro R; exact div_nonneg (sum_nonneg fun p _ => ih _) (Nat.cast_nonneg _)
  let C : ℝ := V (S s) + (2 + V0 s / 2)
  have v0 := V0_nonneg s
  have vS : 0 ≤ V (S s) := pos 0 (S s)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (tendsto_const_div_atTop_nhds_zero_nat C) (Eventually.of_forall fun n => ?_) ?_
  · rw [share_eq]; exact div_nonneg (pos _ _) (sq_nonneg _)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have n1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have h := near_balance h0 h1 n (good_S s)
    have cc : (0 : ℝ) ≤ (S s).card := Nat.cast_nonneg _
    rw [share_eq, div_le_div_iff₀ (by positivity) (by linarith)]
    have h2 : Ex V n (S s) ≤ C * n := by show _ ≤ (V (S s) + (2 + V0 s / 2)) * n; nlinarith
    have h3 : (n : ℝ) ^ 2 ≤ ((S s).card + n) ^ 2 := by nlinarith
    calc _ ≤ C * n * n := mul_le_mul_of_nonneg_right h2 (by linarith)
      _ = C * n ^ 2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h3 (by show 0 ≤ V (S s) + (2 + V0 s / 2); linarith)

/-! ## Large starts: the law of growth -/
/-- Each meaning grows by what the two others make: x' = 2 y z, y' = 2 z x, z' = 2 x y, for times from 0 up to T. -/
structure Grows (x y z : ℝ → ℝ) (T : ℝ) : Prop where
  cx : ContinuousOn x (Set.Ico 0 T)
  cy : ContinuousOn y (Set.Ico 0 T)
  cz : ContinuousOn z (Set.Ico 0 T)
  dx : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt x (2 * (y t * z t)) (Set.Ici t) t
  dy : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt y (2 * (z t * x t)) (Set.Ici t) t
  dz : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt z (2 * (x t * y t)) (Set.Ici t) t
theorem still {f : ℝ → ℝ} {T t : ℝ} (c : ContinuousOn f (Set.Ico 0 T)) (d : ∀ u ∈ Set.Ico 0 T, HasDerivWithinAt f 0 (Set.Ici u) u) (h0 : 0 ≤ t) (h1 : t < T) : f t = f 0 :=
  constant_of_has_deriv_right_zero (c.mono fun _ hu => ⟨hu.1, lt_of_le_of_lt hu.2 h1⟩) (fun u hu => d u ⟨hu.1, lt_trans hu.2 h1⟩) t ⟨h0, le_rfl⟩
/-- **The squares grow together.** One number a(t) is added to all three squares, so the three stand on ellipsoids with the same foci. -/
theorem squares {x y z : ℝ → ℝ} {T : ℝ} (g : Grows x y z T) {t : ℝ} (h0 : 0 ≤ t) (h1 : t < T) :
    ∃ a, x t ^ 2 = x 0 ^ 2 + a ∧ y t ^ 2 = y 0 ^ 2 + a ∧ z t ^ 2 = z 0 ^ 2 + a := by
  have e1 := still (f := fun t => x t ^ 2 - y t ^ 2) ((g.cx.pow 2).sub (g.cy.pow 2)) (fun u hu => by
    have := ((g.dx u hu).pow 2).sub ((g.dy u hu).pow 2); convert this using 1; push_cast; ring) h0 h1
  have e2 := still (f := fun t => x t ^ 2 - z t ^ 2) ((g.cx.pow 2).sub (g.cz.pow 2)) (fun u hu => by
    have := ((g.dx u hu).pow 2).sub ((g.dz u hu).pow 2); convert this using 1; push_cast; ring) h0 h1
  simp only at e1 e2
  exact ⟨x t ^ 2 - x 0 ^ 2, by ring, by linarith, by linarith⟩
/-- the added number grows at the rate 4 x y z -/
theorem square_rate {x y z : ℝ → ℝ} {T : ℝ} (g : Grows x y z T) {t : ℝ} (ht : t ∈ Set.Ico 0 T) : HasDerivWithinAt (fun t => x t ^ 2) (4 * (x t * y t * z t)) (Set.Ici t) t := by
  have := (g.dx t ht).pow 2; convert this using 1; push_cast; ring
/-- **From as many x as y, and no x + y: a quarter turn.** With a of each, x = y = a / cos(2at) and x + y = a tan(2at), and the growth is over by the time
2at is a quarter turn. -/
theorem quarter_turn {x y z : ℝ → ℝ} {T a : ℝ} (g : Grows x y z T) (ha : 0 < a) (x0 : x 0 = a) (y0 : y 0 = a) (z0 : z 0 = 0) (px : ∀ t ∈ Set.Ico 0 T, 0 ≤ x t) (py : ∀ t ∈ Set.Ico 0 T, 0 ≤ y t) :
    (∀ t ∈ Set.Ico 0 T, 2 * a * t < Real.pi / 2 ∧ z t = a * Real.tan (2 * a * t) ∧ x t = a / Real.cos (2 * a * t) ∧ y t = x t) ∧ T ≤ Real.pi / (4 * a) := by
  have sq : ∀ t ∈ Set.Ico 0 T, y t = x t ∧ x t ^ 2 = a ^ 2 + z t ^ 2 := by
    intro t ht; obtain ⟨b, h1, h2, h3⟩ := squares g ht.1 ht.2; rw [x0] at h1; rw [y0] at h2; rw [z0] at h3
    exact ⟨by rw [← abs_of_nonneg (py t ht), ← abs_of_nonneg (px t ht)]; exact (sq_eq_sq_iff_abs_eq_abs _ _).1 (by linarith), by linarith⟩
  have arc : ∀ t ∈ Set.Ico 0 T, Real.arctan (z t / a) = 2 * a * t := by
    intro t ht
    have := still (f := fun t => Real.arctan (z t / a) - 2 * a * t) ((Real.continuous_arctan.comp_continuousOn (g.cz.div_const a)).sub (continuous_const.mul continuous_id).continuousOn) (fun u hu => by
      have d := ((g.dz u hu).div_const a).arctan.sub (((hasDerivAt_id u).const_mul (2 * a)).hasDerivWithinAt (s := Set.Ici u))
      obtain ⟨e1, e2⟩ := sq u hu
      convert d using 1
      rw [e1, show x u * x u = a ^ 2 + z u ^ 2 by rw [← e2]; ring]
      have : 0 < a ^ 2 + z u ^ 2 := by positivity
      field_simp; ring) ht.1 ht.2
    simp only [z0, zero_div, Real.arctan_zero, mul_zero, sub_zero] at this; linarith
  have lt : ∀ t ∈ Set.Ico 0 T, 2 * a * t < Real.pi / 2 := fun t ht => by rw [← arc t ht]; exact Real.arctan_lt_pi_div_two _
  refine ⟨fun t ht => ?_, ?_⟩
  · have zt : z t = a * Real.tan (2 * a * t) := by rw [← arc t ht, Real.tan_arctan]; field_simp
    have cp : 0 < Real.cos (2 * a * t) := Real.cos_pos_of_mem_Ioo ⟨by have := mul_nonneg (mul_nonneg zero_le_two ha.le) ht.1; linarith [Real.pi_pos], lt t ht⟩
    refine ⟨lt t ht, zt, ?_, (sq t ht).1⟩
    have h := (sq t ht).2; rw [zt, Real.tan_eq_sin_div_cos] at h
    have s := Real.sin_sq_add_cos_sq (2 * a * t)
    have : x t ^ 2 = (a / Real.cos (2 * a * t)) ^ 2 := by
      rw [h]; field_simp; nlinarith
    exact (pow_left_inj₀ (px t ht) (by positivity) two_ne_zero).1 this
  · by_contra k; push_neg at k
    have p : 0 < Real.pi / (4 * a) := by have := Real.pi_pos; positivity
    have := lt _ ⟨p.le, k⟩
    have e : 2 * a * (Real.pi / (4 * a)) = Real.pi / 2 := by field_simp; ring
    linarith
end NoneFavoured
#print axioms NoneFavoured.ready_count
#print axioms NoneFavoured.near_balance
#print axioms NoneFavoured.balance
#print axioms NoneFavoured.squares
#print axioms NoneFavoured.quarter_turn
#print axioms NoneFavoured.one_act
