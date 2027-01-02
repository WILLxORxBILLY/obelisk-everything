import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.Abs
import Mathlib.Tactic
/-! # Why nobody sees both. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 566)
A thing is at two places at once, and each of some charges has been turned by where it is (steps 558 and 562). o j is how much the charge j, as it is in the one way, still has of itself as it is in the other: 1 if it was told nothing, 0 if it was told all.
Who wants to see that the thing is at both has to compare the one way with the other. Who acts on the charges in T, and on no others, finds the others as they are, so a factor o j for each that is left out.
1. `misses_one`  if just one that was told all is left out, nothing of it can be seen.
2. `misses_some` if all that are left out still have at most the part r, what can be seen is at most r to the power of how many are left out.
3. `how_many`    acts that take in two charges each, as the light between two does: to take in m charges there have to be m / 2 of them at least.
4. `nothing_picks` if the two places are alike, in the start and in the law, no rule that the law allows picks one of them. -/
open Finset
namespace SeesBoth
variable {C : Type*} [Fintype C] [DecidableEq C]
/-- what can be seen of being at both by who acts on T: seen is what that one makes of it, at most 1 -/
noncomputable def left (o : C → ℂ) (T : Finset C) (seen : ℂ) : ℂ := seen * ∏ j ∈ Tᶜ, o j
theorem misses_one (o : C → ℂ) (T : Finset C) (seen : ℂ) {j : C} (out : j ∉ T) (told : o j = 0) : left o T seen = 0 := by
  unfold left; rw [prod_eq_zero (mem_compl.2 out) told, mul_zero]
theorem misses_some (o : C → ℂ) (T : Finset C) (seen : ℂ) (s : Complex.abs seen ≤ 1) {r : ℝ} (h : ∀ j ∉ T, Complex.abs (o j) ≤ r) : Complex.abs (left o T seen) ≤ r ^ (Tᶜ).card := by
  unfold left
  rw [map_mul, map_prod]
  have a : ∏ j ∈ Tᶜ, Complex.abs (o j) ≤ ∏ _j ∈ Tᶜ, r := prod_le_prod (fun j _ => Complex.abs.nonneg _) fun j hj => h j (mem_compl.1 hj)
  rw [prod_const] at a
  have b : 0 ≤ ∏ j ∈ Tᶜ, Complex.abs (o j) := prod_nonneg fun j _ => Complex.abs.nonneg _
  calc _ ≤ 1 * ∏ j ∈ Tᶜ, Complex.abs (o j) := mul_le_mul_of_nonneg_right s b
    _ ≤ _ := by rw [one_mul]; exact a
theorem how_many {ι : Type*} (acts : Finset ι) (reads : ι → Finset C) (two : ∀ a ∈ acts, (reads a).card ≤ 2) (all : univ ⊆ acts.biUnion reads) : Fintype.card C ≤ 2 * acts.card := by
  calc Fintype.card C = (univ : Finset C).card := card_univ.symm
    _ ≤ (acts.biUnion reads).card := card_le_card all
    _ ≤ ∑ a ∈ acts, (reads a).card := card_biUnion_le
    _ ≤ ∑ _a ∈ acts, 2 := sum_le_sum two
    _ = 2 * acts.card := by rw [sum_const, smul_eq_mul, mul_comm]
theorem nothing_picks {World Place : Type*} (swap : World → World) (over : Place → Place) (other : ∀ p, over p ≠ p) (rule : World → Place) (law : ∀ w, rule (swap w) = over (rule w)) (start : World) : swap start ≠ start := fun alike => by
  have := law start; rw [alike] at this; exact other _ this.symm
end SeesBoth
#print axioms SeesBoth.misses_one
#print axioms SeesBoth.misses_some
#print axioms SeesBoth.how_many
#print axioms SeesBoth.nothing_picks
