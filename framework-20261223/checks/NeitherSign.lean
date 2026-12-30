import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
/-! # Neither sign stays ahead. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 138)
The process of step 132: things stay; at each act one ready comparison of two others is done, any of them as likely as any other. Here in every finite frame, and with signs. All that is
used of the sign: for two others, [u, v] and [v, u] have opposite signs.
1. `ledger`: at every act, for each meaning: the net of what is there and the net of what is ready add up to the net of the start. (Net: how many of one sign, less how many of the other.)
2. `mean_net`: the mean of the net is that of the start, after any number of acts.
3. `mean_square`: the mean square of the difference from the start is the mean number of comparisons done in one order and not yet in the other.
4. `neither_ahead`: as a share of all things, the net goes to nothing.
8. `full_beat`: after a beat in which all that is ready goes, the net of each meaning is exactly that of the start, whatever went before.
9. `passed_over`, `lead_le`: after any beat the net is that of the start less the net of what was passed over; so no lead is greater than the number of comparisons passed over. -/
open Finset Filter Topology
namespace NeitherSign
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
structure Frame (V : Type) where
  add : V → V → V
  other : V → V → Bool
  sg : V → V → Bool
  comm : ∀ p r, add p r = add r p
  symm : ∀ p r, other p r = other r p
  anti : ∀ p r, other p r = true → sg r p = !sg p r
variable {V : Type} [DecidableEq V] [Fintype V] (F : Frame V)
/-- things: start item j with meaning m and sign e; and [u, v] -/
inductive Item (V : Type) | start (m : V) (e : Bool) (j : ℕ) | made (u v : Item V)
deriving DecidableEq
open Item
def mean : Item V → V | start m _ _ => m | made u v => F.add (mean u) (mean v)
def sign : Item V → Bool | start _ e _ => e | made u v => xor (xor (sign u) (sign v)) (F.sg (mean F u) (mean F v))
def val (i : Item V) : ℝ := if sign F i then -1 else 1
def isMade : Item V → Bool | start _ _ _ => false | made _ _ => true
abbrev Rec (V : Type) := Finset (Item V)
abbrev mk (p : Item V × Item V) : Item V := made p.1 p.2
def ready (R : Rec V) : Finset (Item V × Item V) := (R ×ˢ R).filter fun p => F.other (mean F p.1) (mean F p.2) = true ∧ mk p ∉ R
def act (R : Rec V) (p : Item V × Item V) : Rec V := insert (mk p) R
/-- the mean of f after n acts, where each act is any of the ready ones, all alike -/
noncomputable def Ex (f : Rec V → ℝ) : ℕ → Rec V → ℝ
  | 0, R => f R
  | n + 1, R => (∑ p ∈ ready F R, Ex f n (act R p)) / (ready F R).card
/-- the things with meaning m -/
def at' (R : Rec V) (m : V) : Rec V := R.filter fun i => mean F i = m
def k (R : Rec V) (m : V) : ℕ := (at' F R m).card
/-- the net of meaning m -/
def net (R : Rec V) (m : V) : ℝ := ∑ i ∈ at' F R m, val F i
def readyAt (R : Rec V) (m : V) := (ready F R).filter fun p => mean F (mk p) = m
/-- N and s: the net and the number of the start items, for each meaning -/
structure Good (N : V → ℝ) (s : V → ℕ) (R : Rec V) : Prop where
  net0 : ∀ m, ∑ i ∈ (at' F R m).filter (fun i => isMade i = false), val F i = N m
  num0 : ∀ m, ((at' F R m).filter fun i => isMade i = false).card = s m
  closed : ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ F.other (mean F u) (mean F v) = true
variable {F} {N : V → ℝ} {s : V → ℕ} {R : Rec V}
theorem mem_ready {p : Item V × Item V} : p ∈ ready F R ↔ (p.1 ∈ R ∧ p.2 ∈ R) ∧ F.other (mean F p.1) (mean F p.2) = true ∧ mk p ∉ R := by unfold ready; rw [mem_filter, mem_product]
theorem Good.act (g : Good F N s R) {p : Item V × Item V} (hp : p ∈ ready F R) : Good F N s (act R p) := by
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_ready.1 hp
  have e : ∀ m, (at' F (NeitherSign.act R p) m).filter (fun i => isMade i = false) = (at' F R m).filter fun i => isMade i = false := by
    intro m; unfold at' NeitherSign.act; ext i; simp only [mem_filter, mem_insert]
    constructor
    · rintro ⟨⟨rfl | h, a⟩, b⟩
      · exact Bool.noConfusion b
      · exact ⟨⟨h, a⟩, b⟩
    · rintro ⟨⟨h, a⟩, b⟩; exact ⟨⟨Or.inr h, a⟩, b⟩
  refine ⟨fun m => by rw [e, g.net0], fun m => by rw [e, g.num0], fun u v h => ?_⟩
  rcases mem_insert.1 h with h | h
  · injection h with e1 e2; rw [e1, e2]; exact ⟨mem_insert_of_mem h1, mem_insert_of_mem h2, h3⟩
  · obtain ⟨a, b, c⟩ := g.closed u v h; exact ⟨mem_insert_of_mem a, mem_insert_of_mem b, c⟩
/-- all ordered pairs of others that make m, done or not -/
def pairs (F : Frame V) (R : Rec V) (m : V) := (R ×ˢ R).filter fun p => F.other (mean F p.1) (mean F p.2) = true ∧ mean F (mk p) = m
/-- each pair is ready, or is there as a made thing -/
theorem split (g : Good F N s R) (m : V) (f : Item V → ℝ) :
    ∑ p ∈ pairs F R m, f (mk p) = ∑ p ∈ readyAt F R m, f (mk p) + ∑ i ∈ (at' F R m).filter (fun i => isMade i = true), f i := by
  rw [← sum_filter_add_sum_filter_not (pairs F R m) (fun p => mk p ∉ R)]; congr 1
  · apply sum_congr _ fun _ _ => rfl
    ext p; unfold pairs readyAt ready; simp only [mem_filter]; tauto
  · refine sum_bij (fun p _ => mk p) (fun p hp => ?_) (fun p _ q _ h => ?_) (fun i hi => ?_) fun _ _ => rfl
    · obtain ⟨h1, h2⟩ := mem_filter.1 hp; exact mem_filter.2 ⟨mem_filter.2 ⟨not_not.1 h2, (mem_filter.1 h1).2.2⟩, rfl⟩
    · injection h with h1 h2; exact Prod.ext h1 h2
    · obtain ⟨h1, h2⟩ := mem_filter.1 hi; obtain ⟨h3, h4⟩ := mem_filter.1 h1
      cases i with
      | start => exact Bool.noConfusion h2
      | made u v => obtain ⟨a, b, c⟩ := g.closed u v h3; exact ⟨(u, v), mem_filter.2 ⟨mem_filter.2 ⟨mem_product.2 ⟨a, b⟩, c, h4⟩, not_not.2 h3⟩, rfl⟩
theorem parts (R : Rec V) (m : V) (f : Item V → ℝ) :
    ∑ i ∈ at' F R m, f i = ∑ i ∈ (at' F R m).filter (fun i => isMade i = false), f i + ∑ i ∈ (at' F R m).filter (fun i => isMade i = true), f i := by
  rw [← sum_filter_add_sum_filter_not (at' F R m) (fun i => isMade i = false)]; simp only [Bool.not_eq_false]
theorem val_swap (u v : Item V) (o : F.other (mean F u) (mean F v) = true) : val F (made v u) = - val F (made u v) := by
  have a := F.anti _ _ o
  have key : ∀ a b c : Bool, (if xor (xor b a) (!c) = true then (-1 : ℝ) else 1) = -(if xor (xor a b) c = true then (-1 : ℝ) else 1) := by
    intro a b c; cases a <;> cases b <;> cases c <;> simp
  unfold val; simp only [sign, a]; exact key _ _ _
theorem pairs_cancel (R : Rec V) (m : V) : ∑ p ∈ pairs F R m, val F (mk p) = 0 := by
  have h : ∑ p ∈ pairs F R m, val F (mk p) = ∑ p ∈ pairs F R m, - val F (mk p) := by
    refine sum_bij (fun p _ => p.swap) (fun p hp => ?_) (fun p _ q _ h => Prod.swap_injective h) (fun p hp => ⟨p.swap, ?_, Prod.swap_swap p⟩) fun p hp => ?_
    all_goals obtain ⟨h1, h2, h3⟩ := mem_filter.1 hp; obtain ⟨a, b⟩ := mem_product.1 h1
    · exact mem_filter.2 ⟨mem_product.2 ⟨b, a⟩, by rw [F.symm]; exact h2, by show F.add _ _ = m; rw [F.comm]; exact h3⟩
    · exact mem_filter.2 ⟨mem_product.2 ⟨b, a⟩, by rw [F.symm]; exact h2, by show F.add _ _ = m; rw [F.comm]; exact h3⟩
    · show val F (made p.1 p.2) = - val F (made p.2 p.1); rw [val_swap _ _ h2, neg_neg]
  rw [sum_neg_distrib] at h; linarith
/-- **1. The ledger.** What is there and what is ready add up to the start, at every act. -/
theorem ledger (g : Good F N s R) (m : V) : net F R m + ∑ p ∈ readyAt F R m, val F (mk p) = N m := by
  have a := split g m (val F); rw [pairs_cancel] at a
  unfold net; rw [parts, g.net0]; linarith
/-! ## How many are ready depends only on how many there are of each meaning -/
theorem sum_mean (R : Rec V) (f : V → ℝ) : ∑ u ∈ R, f (mean F u) = ∑ m, (k F R m : ℝ) * f m := by
  rw [← sum_fiberwise R (mean F)]; refine sum_congr rfl fun m _ => ?_
  rw [sum_congr rfl fun i hi => by rw [(mem_filter.1 hi).2], sum_const, nsmul_eq_mul]; rfl
def rate (F : Frame V) (s : V → ℕ) (κ : V → ℕ) (m : V) : ℝ := ∑ p, (κ p : ℝ) * ∑ r, (κ r : ℝ) * (if F.other p r = true ∧ F.add p r = m then 1 else 0) + s m - κ m
theorem ready_count (g : Good F N s R) (m : V) : ((readyAt F R m).card : ℝ) = rate F s (k F R) m := by
  have a := split g m fun _ => 1
  have b := parts (F := F) R m fun _ => 1
  have c : ∑ p ∈ pairs F R m, (1 : ℝ) = ∑ p, (k F R p : ℝ) * ∑ r, (k F R r : ℝ) * (if F.other p r = true ∧ F.add p r = m then 1 else 0) := by
    unfold pairs; rw [sum_filter, sum_product, ← sum_mean R fun p => ∑ r, (k F R r : ℝ) * (if F.other p r = true ∧ F.add p r = m then 1 else 0)]
    exact sum_congr rfl fun u _ => sum_mean R fun r => if F.other (mean F u) r = true ∧ F.add (mean F u) r = m then (1 : ℝ) else 0
  have d : ∑ i ∈ (at' F R m).filter (fun i => isMade i = false), (1 : ℝ) = s m := by rw [sum_const, nsmul_eq_mul, mul_one, g.num0]
  have e : ∑ i ∈ at' F R m, (1 : ℝ) = k F R m := by rw [sum_const, nsmul_eq_mul, mul_one]; rfl
  have f : ∑ p ∈ readyAt F R m, (1 : ℝ) = (readyAt F R m).card := by rw [sum_const, nsmul_eq_mul, mul_one]
  unfold rate; rw [← c]; linarith
def up (κ : V → ℕ) (m : V) : V → ℕ := fun q => κ q + if m = q then 1 else 0
theorem at_act {p : Item V × Item V} (m : V) : at' F (act R p) m = if mean F (mk p) = m then insert (mk p) (at' F R m) else at' F R m := by
  unfold at' act; rw [filter_insert]
theorem not_at {p : Item V × Item V} (hp : p ∈ ready F R) (m : V) : mk p ∉ at' F R m := fun q => (mem_ready.1 hp).2.2 (mem_filter.1 q).1
theorem k_act {p : Item V × Item V} (hp : p ∈ ready F R) : k F (act R p) = up (k F R) (mean F (mk p)) := by
  funext m; unfold up k; rw [at_act]; split_ifs
  · rw [card_insert_of_not_mem (not_at hp m)]
  · rfl
/-- X is pulled back: over the acts that make m', it adds up to (their number, less c if m' = m) times X -/
def Pulled (F : Frame V) (N : V → ℝ) (s : V → ℕ) (X : Rec V → ℝ) (m : V) (c : ℝ) : Prop :=
  ∀ R, Good F N s R → ∀ m', ∑ p ∈ readyAt F R m', X (act R p) = ((readyAt F R m').card - if m' = m then c else 0) * X R
/-- then its mean is X at the beginning, times something that depends only on how many things there are -/
theorem pulled {X : Rec V → ℝ} {m : V} {c : ℝ} (h : Pulled F N s X m c) : ∀ n, ∃ G : (V → ℕ) → ℝ, ∀ R, Good F N s R → Ex F X n R = X R * G (k F R)
  | 0 => ⟨fun _ => 1, fun R _ => by simp [Ex]⟩
  | n + 1 => by
    obtain ⟨G, hG⟩ := pulled h n
    refine ⟨fun κ => (∑ m', (rate F s κ m' - if m' = m then c else 0) * G (up κ m')) / ∑ m', rate F s κ m', fun R g => ?_⟩
    have num : ((ready F R).card : ℝ) = ∑ m', rate F s (k F R) m' := by
      rw [← sum_congr rfl fun m' _ => ready_count g m', card_eq_sum_card_fiberwise (f := fun p => mean F (mk p)) (t := univ) fun _ _ => mem_univ _]
      push_cast; rfl
    show (∑ p ∈ ready F R, Ex F X n (act R p)) / _ = _
    rw [num, ← mul_div_assoc]; congr 1
    rw [← sum_fiberwise (ready F R) (fun p => mean F (mk p)), mul_sum]
    refine sum_congr rfl fun m' _ => ?_
    have e : ∀ p ∈ (ready F R).filter (fun p => mean F (mk p) = m'), Ex F X n (act R p) = X (act R p) * G (up (k F R) m') := by
      intro p hp; obtain ⟨h1, h2⟩ := mem_filter.1 hp; rw [hG _ (g.act h1), k_act h1, h2]
    rw [sum_congr rfl e, ← sum_mul]
    have := h R g m'; unfold readyAt at this; rw [this, ← ready_count g m']; unfold readyAt; ring
theorem net_act {p : Item V × Item V} (hp : p ∈ ready F R) (m : V) : net F (act R p) m = net F R m + if mean F (mk p) = m then val F (mk p) else 0 := by
  unfold net; rw [at_act]; split_ifs
  · rw [sum_insert (not_at hp m), add_comm]
  · rw [add_zero]
theorem val_sq (i : Item V) : val F i ^ 2 = 1 := by unfold val; split_ifs <;> norm_num
/-- **2. The mean of the net is that of the start,** in every finite frame, for each meaning, after any number of acts. -/
theorem net_pulled (m : V) : Pulled F N s (fun R => net F R m - N m) m 1 := by
  intro R g m'
  have e : ∀ p ∈ readyAt F R m', net F (act R p) m - N m = (net F R m - N m) + if m' = m then val F (mk p) else 0 := by
    intro p hp; obtain ⟨h1, h2⟩ := mem_filter.1 hp; rw [net_act h1, h2]; ring
  simp only; rw [sum_congr rfl e, sum_add_distrib, sum_const, nsmul_eq_mul]
  by_cases h : m' = m
  · subst h; have := ledger g m'; simp only [if_true]; linarith
  · simp [h]
theorem mean_net (g : Good F N s R) (m : V) (h : net F R m = N m) (n : ℕ) : Ex F (fun R => net F R m - N m) n R = 0 := by
  obtain ⟨G, hG⟩ := pulled (net_pulled (F := F) (N := N) (s := s) m) n; rw [hG R g]; simp [h]
/-! ## The square -/
def swap : Item V → Item V | start m e j => start m e j | made u v => made v u
/-- things with meaning m made in one order, while the other order is not done yet -/
def half (F : Frame V) (R : Rec V) (m : V) : Rec V := (at' F R m).filter fun i => isMade i = true ∧ swap i ∉ R
theorem swap_mk (p : Item V × Item V) : swap (mk p) = mk p.swap := rfl
theorem half_act (g : Good F N s R) {p : Item V × Item V} (hp : p ∈ ready F R) (m : V) :
    ((half F (act R p) m).card : ℝ) = (half F R m).card + if mean F (mk p) = m then (1 - if mk p.swap ∈ R then 2 else 0) else 0 := by
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_ready.1 hp
  have ne : mk p.swap ≠ mk p := by
    intro e; injection e with e1 e2
    have a := F.anti _ _ h3; have : p.1 = p.2 := e2; rw [this] at a; cases h : F.sg (mean F p.2) (mean F p.2) <;> rw [h] at a <;> exact Bool.noConfusion a
  have ss : ∀ i : Item V, swap (swap i) = i := fun i => by cases i <;> rfl
  have ms : mean F (mk p.swap) = mean F (mk p) := F.comm _ _
  by_cases e : mean F (mk p) = m
  · rw [if_pos e]
    by_cases q : mk p.swap ∈ R
    · rw [if_pos q]
      have : half F R m = insert (mk p.swap) (half F (act R p) m) := by
        ext i; unfold half at' act; simp only [mem_filter, mem_insert]
        constructor
        · rintro ⟨⟨a, b⟩, c, d⟩
          by_cases x : i = mk p.swap
          · exact Or.inl x
          · refine Or.inr ⟨⟨Or.inr a, b⟩, c, fun z => ?_⟩
            rcases z with z | z
            · exact x (by rw [← ss i, z]; rfl)
            · exact d z
        · rintro (rfl | ⟨⟨a, b⟩, c, d⟩)
          · exact ⟨⟨q, ms.trans e⟩, rfl, h4⟩
          · push_neg at d
            rcases a with rfl | a
            · exact absurd q d.2
            · exact ⟨⟨a, b⟩, c, d.2⟩
      rw [this, card_insert_of_not_mem]
      · push_cast; ring
      · intro z; unfold half at' act at z; simp only [mem_filter, mem_insert] at z; exact z.2.2 (Or.inl rfl)
    · rw [if_neg q]
      have : half F (act R p) m = insert (mk p) (half F R m) := by
        ext i; unfold half at' act; simp only [mem_filter, mem_insert]
        constructor
        · rintro ⟨⟨rfl | a, b⟩, c, d⟩
          · exact Or.inl rfl
          · push_neg at d; exact Or.inr ⟨⟨a, b⟩, c, d.2⟩
        · rintro (rfl | ⟨⟨a, b⟩, c, d⟩)
          · refine ⟨⟨Or.inl rfl, e⟩, rfl, ?_⟩; push_neg; exact ⟨ne, q⟩
          · refine ⟨⟨Or.inr a, b⟩, c, ?_⟩; push_neg; refine ⟨fun z => q ?_, d⟩
            have : i = mk p.swap := by rw [← ss i, z]; rfl
            rwa [← this]
      rw [this, card_insert_of_not_mem]
      · push_cast; ring
      · intro z; exact h4 (mem_filter.1 (mem_filter.1 z).1).1
  · rw [if_neg e, add_zero]; congr 2
    ext i; unfold half at' act; simp only [mem_filter, mem_insert]
    constructor
    · rintro ⟨⟨rfl | a, b⟩, c, d⟩
      · exact absurd b e
      · push_neg at d; exact ⟨⟨a, b⟩, c, d.2⟩
    · rintro ⟨⟨a, b⟩, c, d⟩; refine ⟨⟨Or.inr a, b⟩, c, ?_⟩; push_neg; refine ⟨fun z => e ?_, d⟩
      have : i = mk p.swap := by rw [← ss i, z]; rfl
      rw [← ms, ← this, b]
theorem half_ready (g : Good F N s R) (m : V) : ((readyAt F R m).filter fun p => mk p.swap ∈ R).card = (half F R m).card := by
  refine card_bij (fun p _ => mk p.swap) (fun p hp => ?_) (fun p _ q _ h => ?_) fun i hi => ?_
  · obtain ⟨h1, h2⟩ := mem_filter.1 hp; obtain ⟨h3, h4⟩ := mem_filter.1 h1
    exact mem_filter.2 ⟨mem_filter.2 ⟨h2, (F.comm _ _).trans h4⟩, rfl, (mem_ready.1 h3).2.2⟩
  · injection h with h1 h2; exact Prod.ext h2 h1
  · obtain ⟨h1, h2, h3⟩ := mem_filter.1 hi; obtain ⟨h4, h5⟩ := mem_filter.1 h1
    cases i with
    | start => exact Bool.noConfusion h2
    | made u v =>
      obtain ⟨a, b, c⟩ := g.closed u v h4
      exact ⟨(v, u), mem_filter.2 ⟨mem_filter.2 ⟨mem_ready.2 ⟨⟨b, a⟩, by rw [F.symm]; exact c, h3⟩, (F.comm _ _).trans h5⟩, h4⟩, rfl⟩
theorem square_pulled (m : V) : Pulled F N s (fun R => (net F R m - N m) ^ 2 - (half F R m).card) m 2 := by
  intro R g m'
  by_cases h : m' = m
  · subst h
    have e : ∀ p ∈ readyAt F R m', (net F (act R p) m' - N m') ^ 2 - ((half F (act R p) m').card : ℝ) =
        ((net F R m' - N m') ^ 2 - (half F R m').card) + 2 * (net F R m' - N m') * val F (mk p) + if mk p.swap ∈ R then 2 else 0 := by
      intro p hp; obtain ⟨h1, h2⟩ := mem_filter.1 hp
      rw [net_act h1, half_act g h1, if_pos h2, if_pos h2]; have := val_sq (F := F) (mk p); nlinarith
    simp only [if_true]; rw [sum_congr rfl e, sum_add_distrib, sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_sum, ← sum_filter, sum_const, nsmul_eq_mul, half_ready g]
    have := ledger g m'; rw [show ∑ p ∈ readyAt F R m', val F (mk p) = N m' - net F R m' by linarith]; ring
  · have e : ∀ p ∈ readyAt F R m', (net F (act R p) m - N m) ^ 2 - ((half F (act R p) m).card : ℝ) = (net F R m - N m) ^ 2 - (half F R m).card := by
      intro p hp; obtain ⟨h1, h2⟩ := mem_filter.1 hp
      rw [net_act h1, half_act g h1, h2, if_neg h, if_neg h, add_zero, add_zero]
    simp only [if_neg h]; rw [sum_congr rfl e, sum_const, nsmul_eq_mul, sub_zero]
theorem Ex_sub (f h : Rec V → ℝ) : ∀ n (R : Rec V), Ex F (fun R => f R - h R) n R = Ex F f n R - Ex F h n R
  | 0, _ => rfl
  | n + 1, R => by show (∑ p ∈ _, _) / _ = (∑ p ∈ _, _) / _ - (∑ p ∈ _, _) / _; rw [sum_congr rfl fun p _ => Ex_sub f h n _, sum_sub_distrib, sub_div]
/-- **3. The mean square.** From a start: the mean square of the difference from the start is the mean number of comparisons done in one order only. -/
theorem mean_square (g : Good F N s R) (m : V) (h : net F R m = N m) (h' : (half F R m).card = 0) (n : ℕ) :
    Ex F (fun R => (net F R m - N m) ^ 2) n R = Ex F (fun R => ((half F R m).card : ℝ)) n R := by
  obtain ⟨G, hG⟩ := pulled (square_pulled (F := F) (N := N) (s := s) m) n
  have := hG R g; rw [Ex_sub] at this; simp only [h, h', sub_self] at this; norm_num at this; linarith
/-! ## Neither sign stays ahead -/
theorem Ex_le {f : Rec V → ℝ} : ∀ (n : ℕ) (R : Rec V) (C : ℝ), 0 ≤ C → (∀ R', R'.card = R.card + n → f R' ≤ C) → Ex F f n R ≤ C
  | 0, R, C, _, h => h R rfl
  | n + 1, R, C, c, h => by
    show (∑ p ∈ ready F R, Ex F f n (act R p)) / _ ≤ C
    have a : ∑ p ∈ ready F R, Ex F f n (act R p) ≤ ∑ _p ∈ ready F R, C := sum_le_sum fun p hp =>
      Ex_le n _ C c fun R' e => h R' (by rw [e]; unfold act; rw [card_insert_of_not_mem (mem_ready.1 hp).2.2]; ring)
    rw [sum_const, nsmul_eq_mul] at a
    by_cases z : ((ready F R).card : ℝ) = 0
    · rw [z, div_zero]; exact c
    · rw [div_le_iff₀ (lt_of_le_of_ne (Nat.cast_nonneg _) (Ne.symm z))]; linarith
/-- the start: any finite set of start items -/
def IsStart (R : Rec V) : Prop := ∀ i ∈ R, isMade i = false
theorem good_start (h : IsStart R) : Good F (net F R) (k F R) R := by
  have e : ∀ m, (at' F R m).filter (fun i => isMade i = false) = at' F R m := fun m => filter_true_of_mem fun i hi => h i (mem_filter.1 hi).1
  exact ⟨fun m => by rw [e]; rfl, fun m => by rw [e]; rfl, fun u v q => Bool.noConfusion (h _ q)⟩
theorem half_start (h : IsStart R) (m : V) : (half F R m).card = 0 := by
  rw [card_eq_zero]; unfold half; exact filter_false_of_mem fun i hi q => by rw [h i (mem_filter.1 hi).1] at q; exact Bool.noConfusion q.1
/-- after n acts the mean square is at most n and what there was -/
theorem square_le (h : IsStart R) (m : V) (n : ℕ) : Ex F (fun R' => (net F R' m - net F R m) ^ 2) n R ≤ R.card + n := by
  rw [mean_square (good_start h) m rfl (half_start h m) n]
  refine Ex_le n R _ (by positivity) fun R' e => ?_
  have : (half F R' m).card ≤ R'.card := card_le_card fun i hi => (mem_filter.1 (mem_filter.1 hi).1).1
  exact_mod_cast e ▸ this
theorem Ex_div (f : Rec V → ℝ) : ∀ (n : ℕ) (R : Rec V), Ex F (fun R' => f R' / (R'.card : ℝ) ^ 2) n R = Ex F f n R / ((R.card : ℝ) + n) ^ 2
  | 0, R => by simp [Ex]
  | n + 1, R => by
    show (∑ p ∈ ready F R, _) / _ = (∑ p ∈ ready F R, _) / _ / _
    rw [sum_congr rfl fun p hp => by rw [Ex_div f n, show (act R p).card = R.card + 1 from card_insert_of_not_mem (mem_ready.1 hp).2.2], ← sum_div, div_right_comm]
    push_cast; congr 2; ring
/-- **4. Neither sign stays ahead.** Every finite frame, any start: the mean square of (net less that of the start), as a share of all things, goes to nothing. -/
theorem neither_ahead (h : IsStart R) (m : V) : Tendsto (fun n => Ex F (fun R' => (net F R' m - net F R m) ^ 2 / (R'.card : ℝ) ^ 2) n R) atTop (𝓝 0) := by
  have pos : ∀ n R₁, 0 ≤ Ex F (fun R' => (net F R' m - net F R m) ^ 2) n R₁ := by
    intro n; induction n with
    | zero => intro R₁; exact sq_nonneg _
    | succ n ih => intro R₁; exact div_nonneg (sum_nonneg fun p _ => ih _) (Nat.cast_nonneg _)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (tendsto_const_div_atTop_nhds_zero_nat 1) (Eventually.of_forall fun n => ?_) ?_
  · rw [Ex_div]; exact div_nonneg (pos _ _) (sq_nonneg _)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have n1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have c0 : (0 : ℝ) ≤ R.card := Nat.cast_nonneg _
    rw [Ex_div, div_le_div_iff₀ (by positivity) (by linarith)]
    have := square_le (F := F) h m n
    nlinarith [mul_le_mul_of_nonneg_right this (by linarith : (0 : ℝ) ≤ n), mul_nonneg c0 (by linarith : (0 : ℝ) ≤ n)]
/-- **5. Lots** (CHAIN step 148). Let several ready comparisons go together, by any chance ch on the lots, so that each ready one has the same chance c to be in the lot. Then on the mean the
difference from the start shrinks by the part c. All together is c = 1: nothing is left. One at a time is c = 1 / (how many are ready). -/
theorem lots (g : Good F N s R) (m : V) (Ls : Finset (Finset (Item V × Item V))) (ch : Finset (Item V × Item V) → ℝ) (c : ℝ)
    (fair : ∀ p ∈ ready F R, ∑ L ∈ Ls, (if p ∈ L then ch L else 0) = c) (one : ∑ L ∈ Ls, ch L = 1) :
    ∑ L ∈ Ls, ch L * (net F R m - N m + ∑ p ∈ readyAt F R m, if p ∈ L then val F (mk p) else 0) = (1 - c) * (net F R m - N m) := by
  have e : ∑ L ∈ Ls, ch L * ∑ p ∈ readyAt F R m, (if p ∈ L then val F (mk p) else 0) = c * ∑ p ∈ readyAt F R m, val F (mk p) := by
    simp only [mul_sum]; rw [sum_comm]; refine sum_congr rfl fun p hp => ?_
    rw [← fair p (mem_filter.1 hp).1, sum_mul]; refine sum_congr rfl fun L _ => ?_; split_ifs <;> ring
  simp only [mul_add, sum_add_distrib]; rw [← sum_mul, one, e]; have := ledger g m; linear_combination c * this
/-! ## No chance: count the runs (CHAIN step 152) -/
/-- the sum of f over all runs of n acts, each run once -/
def Runs (F : Frame V) (f : Rec V → ℝ) : ℕ → Rec V → ℝ
  | 0, R => f R
  | n + 1, R => ∑ p ∈ ready F R, Runs F f n (act R p)
theorem pulled_runs {X : Rec V → ℝ} {m : V} {c : ℝ} (h : Pulled F N s X m c) : ∀ n, ∃ G : (V → ℕ) → ℝ, ∀ R, Good F N s R → Runs F X n R = X R * G (k F R)
  | 0 => ⟨fun _ => 1, fun R _ => by simp [Runs]⟩
  | n + 1 => by
    obtain ⟨G, hG⟩ := pulled_runs h n
    refine ⟨fun κ => ∑ m', (rate F s κ m' - if m' = m then c else 0) * G (up κ m'), fun R g => ?_⟩
    show ∑ p ∈ ready F R, Runs F X n (act R p) = _
    rw [← sum_fiberwise (ready F R) (fun p => mean F (mk p)), mul_sum]
    refine sum_congr rfl fun m' _ => ?_
    have e : ∀ p ∈ (ready F R).filter (fun p => mean F (mk p) = m'), Runs F X n (act R p) = X (act R p) * G (up (k F R) m') := by
      intro p hp; obtain ⟨h1, h2⟩ := mem_filter.1 hp; rw [hG _ (g.act h1), k_act h1, h2]
    rw [sum_congr rfl e, ← sum_mul]
    have := h R g m'; unfold readyAt at this; rw [this, ← ready_count g m']; unfold readyAt; ring
/-- **6. Over all runs of n acts, each counted once, the net differs from the start by nothing in sum.** -/
theorem runs_net (g : Good F N s R) (m : V) (h : net F R m = N m) (n : ℕ) : Runs F (fun R => net F R m - N m) n R = 0 := by
  obtain ⟨G, hG⟩ := pulled_runs (net_pulled (F := F) (N := N) (s := s) m) n; rw [hG R g]; simp [h]
theorem Runs_sub (f h : Rec V → ℝ) : ∀ n (R : Rec V), Runs F (fun R => f R - h R) n R = Runs F f n R - Runs F h n R
  | 0, _ => rfl
  | n + 1, R => by show ∑ p ∈ _, _ = ∑ p ∈ _, _ - ∑ p ∈ _, _; rw [sum_congr rfl fun p _ => Runs_sub f h n _, sum_sub_distrib]
/-- **7.** and the squares of the difference add up to the numbers of half done comparisons -/
theorem runs_square (g : Good F N s R) (m : V) (h : net F R m = N m) (h' : (half F R m).card = 0) (n : ℕ) :
    Runs F (fun R => (net F R m - N m) ^ 2) n R = Runs F (fun R => ((half F R m).card : ℝ)) n R := by
  obtain ⟨G, hG⟩ := pulled_runs (square_pulled (F := F) (N := N) (s := s) m) n
  have := hG R g; rw [Runs_sub] at this; simp only [h, h', sub_self] at this; norm_num at this; linarith
/-! ## A beat in which all that is ready goes -/
/-- every ready comparison goes at once -/
def fullBeat (F : Frame V) (R : Rec V) : Rec V := R ∪ (ready F R).image mk
/-- **8. After such a beat the net of each meaning is that of the start, whatever went before.** No chance is used, and no order. -/
theorem full_beat (g : Good F N s R) (m : V) : net F (fullBeat F R) m = N m := by
  have a : at' F (fullBeat F R) m = at' F R m ∪ (readyAt F R m).image mk := by
    unfold at' fullBeat readyAt; ext i; simp only [mem_filter, mem_union, mem_image]
    constructor
    · rintro ⟨h | ⟨p, hp, rfl⟩, e⟩
      · exact Or.inl ⟨h, e⟩
      · exact Or.inr ⟨p, ⟨hp, e⟩, rfl⟩
    · rintro (⟨h, e⟩ | ⟨p, ⟨hp, e⟩, rfl⟩)
      · exact ⟨Or.inl h, e⟩
      · exact ⟨Or.inr ⟨p, hp, rfl⟩, e⟩
  have d : Disjoint (at' F R m) ((readyAt F R m).image mk) := by
    rw [disjoint_left]; intro i hi hj
    obtain ⟨p, hp, rfl⟩ := mem_image.1 hj
    exact (mem_ready.1 (mem_filter.1 hp).1).2.2 (mem_filter.1 hi).1
  unfold net; rw [a, sum_union d, sum_image fun p _ q _ h => by injection h with h1 h2; exact Prod.ext h1 h2]
  exact ledger g m
/-- some of the ready comparisons go at once; the others are passed over -/
def someBeat (R : Rec V) (L : Finset (Item V × Item V)) : Rec V := R ∪ L.image mk
/-- **9. After any beat the net is that of the start, less the net of what was passed over.** So one sign is ahead only by what was passed over. -/
theorem passed_over (g : Good F N s R) (m : V) {L : Finset (Item V × Item V)} (hL : L ⊆ ready F R) :
    net F (someBeat R L) m = N m - ∑ p ∈ (readyAt F R m).filter (fun p => p ∉ L), val F (mk p) := by
  have a : at' F (someBeat R L) m = at' F R m ∪ ((readyAt F R m).filter fun p => p ∈ L).image mk := by
    unfold at' someBeat readyAt; ext i; simp only [mem_filter, mem_union, mem_image]
    constructor
    · rintro ⟨h | ⟨p, hp, rfl⟩, e⟩
      · exact Or.inl ⟨h, e⟩
      · exact Or.inr ⟨p, ⟨⟨hL hp, e⟩, hp⟩, rfl⟩
    · rintro (⟨h, e⟩ | ⟨p, ⟨⟨_, e⟩, hp⟩, rfl⟩)
      · exact ⟨Or.inl h, e⟩
      · exact ⟨Or.inr ⟨p, hp, rfl⟩, e⟩
  have d : Disjoint (at' F R m) (((readyAt F R m).filter fun p => p ∈ L).image mk) := by
    rw [disjoint_left]; intro i hi hj
    obtain ⟨p, hp, rfl⟩ := mem_image.1 hj
    exact (mem_ready.1 (mem_filter.1 (mem_filter.1 hp).1).1).2.2 (mem_filter.1 hi).1
  have l := ledger g m
  rw [← sum_filter_add_sum_filter_not (readyAt F R m) (fun p => p ∈ L)] at l
  unfold net at l ⊢; rw [a, sum_union d, sum_image fun p _ q _ h => by injection h with h1 h2; exact Prod.ext h1 h2]
  linarith
/-- so no lead is greater than the number passed over -/
theorem lead_le (g : Good F N s R) (m : V) {L : Finset (Item V × Item V)} (hL : L ⊆ ready F R) :
    |net F (someBeat R L) m - N m| ≤ (((readyAt F R m).filter fun p => p ∉ L).card : ℝ) := by
  rw [passed_over g m hL, sub_sub_cancel_left, abs_neg]
  refine (abs_sum_le_sum_abs _ _).trans (le_of_eq ?_)
  rw [sum_congr rfl fun p _ => show |val F (mk p)| = 1 by unfold val; split_ifs <;> simp, sum_const, nsmul_eq_mul, mul_one]
/-- and such a beat may be done again and again: what holds of the start still holds -/
theorem Good.full (g : Good F N s R) : Good F N s (fullBeat F R) := by
  have e : ∀ m, (at' F (fullBeat F R) m).filter (fun i => isMade i = false) = (at' F R m).filter fun i => isMade i = false := by
    intro m; unfold at' fullBeat; ext i; simp only [mem_filter, mem_union, mem_image]
    constructor
    · rintro ⟨⟨h | ⟨p, _, rfl⟩, a⟩, b⟩
      · exact ⟨⟨h, a⟩, b⟩
      · exact Bool.noConfusion b
    · rintro ⟨⟨h, a⟩, b⟩; exact ⟨⟨Or.inl h, a⟩, b⟩
  refine ⟨fun m => by rw [e, g.net0], fun m => by rw [e, g.num0], fun u v h => ?_⟩
  unfold fullBeat at h ⊢
  rcases mem_union.1 h with h | h
  · obtain ⟨a, b, c⟩ := g.closed u v h; exact ⟨mem_union_left _ a, mem_union_left _ b, c⟩
  · obtain ⟨p, hp, h⟩ := mem_image.1 h
    injection h with e1 e2; obtain ⟨⟨a, b⟩, c, _⟩ := mem_ready.1 hp
    rw [← e1, ← e2]; exact ⟨mem_union_left _ a, mem_union_left _ b, c⟩
end NeitherSign
#print axioms NeitherSign.ledger
#print axioms NeitherSign.mean_net
#print axioms NeitherSign.mean_square
#print axioms NeitherSign.neither_ahead
#print axioms NeitherSign.lots
#print axioms NeitherSign.runs_net
#print axioms NeitherSign.runs_square
#print axioms NeitherSign.full_beat
#print axioms NeitherSign.Good.full
#print axioms NeitherSign.passed_over
#print axioms NeitherSign.lead_le
