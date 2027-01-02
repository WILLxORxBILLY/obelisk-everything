import Mathlib
/-! # How must the pull of a near thing fall off with distance? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
P = the places. N p = the neighbours of p (those that are linked with it). F p = how slow the clocks are at p, as a logarithm: a clock at p goes at the rate exp (- F p). -/
open Finset
namespace Fall
/-! ## A fall-off without a scale -/
/-- **1. Halving asks for a power.** All distances halve in each round. If a fall-off g looks the same after that, up to one factor, then along the doublings it is a power, -/
theorem halving_gives_a_power (g : ℕ → ℝ) (k : ℝ) (h : ∀ d, 1 ≤ d → g (2 * d) = k * g d) (n : ℕ) : g (2 ^ n) = k ^ n * g 1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [show 2 ^ (n + 1) = 2 * 2 ^ n by ring, h _ Nat.one_le_two_pow, ih]; ring
/-- and in between it stays between two powers, if it never rises. -/
theorem between (g : ℕ → ℝ) (k : ℝ) (h : ∀ d, 1 ≤ d → g (2 * d) = k * g d) (down : ∀ a b, 1 ≤ a → a ≤ b → g b ≤ g a) (n d : ℕ) (l : 2 ^ n ≤ d) (u : d ≤ 2 ^ (n + 1)) :
    k ^ (n + 1) * g 1 ≤ g d ∧ g d ≤ k ^ n * g 1 := by
  rw [← halving_gives_a_power g k h, ← halving_gives_a_power g k h]
  exact ⟨down _ _ (le_trans Nat.one_le_two_pow l) u, down _ _ Nat.one_le_two_pow l⟩
/-! ## The rule of neighbours -/
variable {P : Type*} [DecidableEq P] (N : P → Finset P)
/-- **2. The rule is forced.** Let F p be s times the sum over the neighbours, where there is no matter (the sum: crowds add up, and no neighbour is favoured). Only ratios of clocks are seen, so to add one number to F everywhere must change nothing: an even F is allowed. Then s is 1 / (the number of neighbours): F p is the mean of its neighbours. -/
theorem rule_forced (p : P) (s : ℝ) (even : ∀ c : ℝ, c = s * ∑ _q ∈ N p, c) : s * (N p).card = 1 := by
  have := even 1; simp at this; linarith
/-- how far p stands out from its neighbours: 0 where the rule holds; the matter at p otherwise -/
def pull (F : P → ℝ) (p : P) : ℝ := ∑ q ∈ N p, (F p - F q)
theorem mean_iff (F : P → ℝ) (p : P) : pull N F p = 0 ↔ (N p).card * F p = ∑ q ∈ N p, F q := by
  unfold pull; rw [sum_sub_distrib, sum_const, nsmul_eq_mul, sub_eq_zero]
/-- **3. The flow is the same through every shell.** Add up the matter in A: it is what flows out over the links that leave A. So round one piece of matter the flow through each closed shell is the same, however far out. -/
theorem flow (sym : ∀ p q, q ∈ N p ↔ p ∈ N q) (F : P → ℝ) (A : Finset P) :
    ∑ p ∈ A, pull N F p = ∑ p ∈ A, ∑ q ∈ N p \ A, (F p - F q) := by
  have inner : ∑ p ∈ A, ∑ q ∈ A, (if q ∈ N p then F p - F q else 0) = 0 := by
    have a : ∑ p ∈ A, ∑ q ∈ A, (if q ∈ N p then F p - F q else 0) = - ∑ p ∈ A, ∑ q ∈ A, (if q ∈ N p then F p - F q else 0) := by
      conv_lhs => rw [sum_comm]
      rw [← sum_neg_distrib]; apply sum_congr rfl; intro p _; rw [← sum_neg_distrib]; apply sum_congr rfl; intro q _
      by_cases h : q ∈ N p
      · rw [if_pos h, if_pos ((sym p q).1 h)]; ring
      · rw [if_neg h, if_neg (fun x => h ((sym p q).2 x))]; ring
    linarith
  have split : ∀ p ∈ A, pull N F p = ∑ q ∈ N p \ A, (F p - F q) + ∑ q ∈ A, (if q ∈ N p then F p - F q else 0) := by
    intro p _; unfold pull
    rw [← sum_sdiff (inter_subset_left : N p ∩ A ⊆ N p), sdiff_inter_self_left, ← sum_filter]
    congr 1; apply sum_congr _ (fun _ _ => rfl); ext q; simp [and_comm]
  rw [sum_congr rfl split, sum_add_distrib, inner, add_zero]
/-- **4. In a closed net the matter adds up to nothing.** So only what is more or less than the mean can pull. -/
theorem closed_net [Fintype P] (sym : ∀ p q, q ∈ N p ↔ p ∈ N q) (F : P → ℝ) : ∑ p, pull N F p = 0 := by
  rw [flow N sym]; apply sum_eq_zero; intro p _; apply sum_eq_zero; intro q hq; simp at hq
/-- there is a way from p over neighbours in A to a place outside A -/
inductive Out (A : Finset P) : P → Prop
  | edge {p q} : q ∈ N p → q ∉ A → Out A p
  | step {p q} : q ∈ N p → q ∈ A → Out A q → Out A p
/-- where the rule holds, F is nowhere higher than on the outside -/
theorem top (A : Finset P) (F : P → ℝ) (rule : ∀ p ∈ A, pull N F p = 0) (c : ℝ) (outside : ∀ q, q ∉ A → F q ≤ c) (way : ∀ p ∈ A, Out N A p) : ∀ p ∈ A, F p ≤ c := by
  intro p hp; by_contra hc; push_neg at hc
  obtain ⟨m, hm, mx⟩ := exists_max_image A F ⟨p, hp⟩
  have big : c < F m := lt_of_lt_of_le hc (mx p hp)
  have all : ∀ q, F q ≤ F m := fun q => by by_cases h : q ∈ A; exact mx q h; exact (outside q h).trans big.le
  have no : ∀ r, Out N A r → r ∈ A → F r = F m → False := by
    intro r o; induction o with
    | @edge r q hq ho =>
      intro hr e
      have z := rule r hr; unfold pull at z
      have nn : ∀ x ∈ N r, 0 ≤ F r - F x := fun x _ => by rw [e]; linarith [all x]
      have := (sum_eq_zero_iff_of_nonneg nn).1 z q hq
      linarith [outside q ho]
    | @step r q hq hA _ ih =>
      intro hr e
      have z := rule r hr; unfold pull at z
      have nn : ∀ x ∈ N r, 0 ≤ F r - F x := fun x _ => by rw [e]; linarith [all x]
      have := (sum_eq_zero_iff_of_nonneg nn).1 z q hq
      exact ih hA (by linarith)
  exact no m (way m hm) hm rfl
/-- **5. The net leaves one fall-off only.** Two F with the same matter in A and the same values outside A are the same. So nothing about the fall-off is left to choose. -/
theorem only_one (A : Finset P) (F G : P → ℝ) (same : ∀ p ∈ A, pull N F p = pull N G p) (outside : ∀ q, q ∉ A → F q = G q) (way : ∀ p ∈ A, Out N A p) : ∀ p ∈ A, F p = G p := by
  have lin : ∀ (X Y : P → ℝ) p, pull N (fun x => X x - Y x) p = pull N X p - pull N Y p := by
    intro X Y p; unfold pull; rw [← sum_sub_distrib]; apply sum_congr rfl; intros; ring
  intro p hp
  have a := top N A (fun x => F x - G x) (fun p hp => by rw [lin, same p hp, sub_self]) 0 (fun q hq => by simp [outside q hq]) way p hp
  have b := top N A (fun x => G x - F x) (fun p hp => by rw [lin, same p hp, sub_self]) 0 (fun q hq => by simp [outside q hq]) way p hp
  simp only at a b; linarith
/-- **6. What is even all round does nothing inside.** If F is one number c on all of the outside, and there is no matter in A, then F is c in A as well: no clock in there differs from another. -/
theorem even_round (A : Finset P) (F : P → ℝ) (c : ℝ) (rule : ∀ p ∈ A, pull N F p = 0) (outside : ∀ q, q ∉ A → F q = c) (way : ∀ p ∈ A, Out N A p) : ∀ p ∈ A, F p = c :=
  only_one N A F (fun _ => c) (fun p hp => by rw [rule p hp]; simp [pull]) outside way
end Fall
#print axioms Fall.halving_gives_a_power
#print axioms Fall.between
#print axioms Fall.rule_forced
#print axioms Fall.flow
#print axioms Fall.closed_net
#print axioms Fall.only_one
#print axioms Fall.even_round
