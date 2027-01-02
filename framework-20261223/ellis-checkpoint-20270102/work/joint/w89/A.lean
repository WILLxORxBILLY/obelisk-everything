import Mathlib
/-! # Why four directions. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 89. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Four
/-! ## Two pasts without a touch are silent, in all that they hold -/
section silent
inductive Thing (S : Type*) | start (s : S) | made (u v : Thing S)
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
def mean : Thing S → V | .start s => m s | .made u v => mean u + B (mean v) (mean u) • mean v
/-- the start things behind a thing -/
def behind : Thing S → Set S | .start s => {s} | .made u v => behind u ∪ behind v
/-- **1.** If no start thing of the one past is other to a start thing of the other, then nothing that is made in the one is other to anything that is made in the other. -/
theorem silent (x y : Thing S) (h : ∀ s ∈ behind x, ∀ t ∈ behind y, B (m s) (m t) = 0) : B (mean B m x) (mean B m y) = 0 := by
  induction x with
  | start s =>
    have hs := fun t ht => h s rfl t ht
    clear h
    induction y with
    | start t => exact hs t rfl
    | made u v hu hv => simp only [mean, map_add, map_smul, hu fun t ht => hs t (.inl ht), hv fun t ht => hs t (.inr ht), smul_zero, add_zero]
  | made u v hu hv => simp only [mean, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, hu fun s hs => h s (.inl hs), hv fun s hs => h s (.inr hs), smul_zero, add_zero]
end silent
/-! ## How often do two pasts have a place in common? G: the places of a closed grid. b is moved to every place, each once. -/
section meet
variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]
/-- how many places p and the moved q have in common -/
def common (p q : Finset G) (s : G) : ℕ := (p.filter fun x => x - s ∈ q).card
/-- **2.** Over all moves the places in common add up to just the product of the two sizes. -/
theorem common_mean (p q : Finset G) : ∑ s, common p q s = p.card * q.card := by
  simp only [common, card_filter]; rw [sum_comm]
  have : ∀ x ∈ p, ∑ s, (if x - s ∈ q then 1 else 0) = q.card := fun x _ => by
    rw [← card_filter]
    refine card_bij' (fun s _ => x - s) (fun y _ => x - y) ?_ ?_ ?_ ?_ <;> intro a ha <;> simp_all
  rw [sum_congr rfl this, sum_const, smul_eq_mul]
/-- **3. Thin pasts miss each other.** They meet in no more moves than that product. -/
theorem seldom (p q : Finset G) : (univ.filter fun s => common p q s ≠ 0).card ≤ p.card * q.card := by
  rw [← common_mean, card_filter]
  exact sum_le_sum fun s _ => by split_ifs with h <;> omega
/-- **4. And they do meet if what they have in common is spread.** At least (the sum) squared, over the sum of the squares. -/
theorem often (p q : Finset G) : (p.card * q.card) ^ 2 ≤ (univ.filter fun s => common p q s ≠ 0).card * ∑ s, common p q s ^ 2 := by
  rw [← common_mean]
  have e : ∑ s, common p q s = ∑ s ∈ univ.filter (fun s => common p q s ≠ 0), 1 * common p q s := by
    rw [sum_filter]; exact sum_congr rfl fun s _ => by split_ifs with h <;> omega
  rw [e]
  refine (sum_mul_sq_le_sq_mul_sq _ _ _).trans ?_
  simp only [one_pow, sum_const, smul_eq_mul, mul_one]
  exact Nat.mul_le_mul_left _ (sum_le_sum_of_subset (filter_subset _ _))
end meet
end Four
