import Mathlib
/-!
PastBounds -- two bounds on pasts in a world whose meetings are mutual (round 59). Lean 4.15.0, Mathlib v4.15.0.
A line u has a past: the start things that went into its tip. Each round u may meet one partner; then its past is its past
together with the partner's (`step`). This is the agreeing world of steps 406 and 410, seen through the start things only.
1. `count_le_pow`   after n rounds a past holds at most 2^n start things, whoever meets whom.
2. `reach_next`     if partners always began at places next to each other (distance 1 on the grid of places), every start thing in
                    a past after n rounds is at most n steps from the line's own place.
3. `count_le_box`   so then a past holds at most (2n+1)^3 start things: it grows at most as the cube of the rounds, not as 2^n.
So without a rule that keeps meetings to next places, nothing in these rules stops a past from doubling each round; with it,
the past is held in a ball that grows by one step a round.
-/
namespace PastBounds
variable {ι : Type*} [DecidableEq ι]
/-- pasts after n rounds: `partner n u = some v` if u met v in round n -/
def past (home : ι → Finset ι) (partner : ℕ → ι → Option ι) : ℕ → ι → Finset ι
  | 0, u => home u
  | n + 1, u => match partner n u with
    | some v => past home partner n u ∪ past home partner n v
    | none => past home partner n u
/-- **1.** -/
theorem count_le_pow (home : ι → Finset ι) (partner : ℕ → ι → Option ι) (one : ∀ u, (home u).card ≤ 1) :
    ∀ n u, (past home partner n u).card ≤ 2 ^ n
  | 0, u => by simpa [past] using one u
  | n + 1, u => by
    simp only [past]
    cases h : partner n u with
    | none => exact (count_le_pow home partner one n u).trans (Nat.pow_le_pow_right (by norm_num) (Nat.le_succ n))
    | some v =>
      calc (past home partner n u ∪ past home partner n v).card
          ≤ (past home partner n u).card + (past home partner n v).card := Finset.card_union_le _ _
        _ ≤ 2 ^ n + 2 ^ n := Nat.add_le_add (count_le_pow home partner one n u) (count_le_pow home partner one n v)
        _ = 2 ^ (n + 1) := by ring
/-- distance on the grid of places, taken in steps -/
def dist (a b : ℤ × ℤ × ℤ) : ℕ := (a.1 - b.1).natAbs + (a.2.1 - b.2.1).natAbs + (a.2.2 - b.2.2).natAbs
theorem dist_tri (a b c : ℤ × ℤ × ℤ) : dist a c ≤ dist a b + dist b c := by
  simp only [dist]; omega
/-- **2.** lines are places here: line u began at place u -/
theorem reach_next (partner : ℕ → ℤ × ℤ × ℤ → Option (ℤ × ℤ × ℤ))
    (next : ∀ n u v, partner n u = some v → dist v u ≤ 1) :
    ∀ n u x, x ∈ past (fun u => {u}) partner n u → dist x u ≤ n
  | 0, u, x, h => by simp [past] at h; subst h; simp [dist]
  | n + 1, u, x, h => by
    simp only [past] at h
    cases hp : partner n u with
    | none => rw [hp] at h; exact Nat.le_succ_of_le (reach_next partner next n u x h)
    | some v =>
      rw [hp] at h
      rcases Finset.mem_union.1 h with h | h
      · exact Nat.le_succ_of_le (reach_next partner next n u x h)
      · have := reach_next partner next n v x h; have := next n u v hp; have := dist_tri x v u; omega
/-- the box of side 2n+1 round u -/
def box (u : ℤ × ℤ × ℤ) (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  Finset.Icc (u.1 - n) (u.1 + n) ×ˢ (Finset.Icc (u.2.1 - n) (u.2.1 + n) ×ˢ Finset.Icc (u.2.2 - n) (u.2.2 + n))
theorem box_card (u : ℤ × ℤ × ℤ) (n : ℕ) : (box u n).card = (2 * n + 1) ^ 3 := by
  have h : ∀ a : ℤ, (a + n + 1 - (a - n)).toNat = 2 * n + 1 := fun a => by omega
  simp only [box, Finset.card_product, Int.card_Icc, h]; ring
/-- **3.** -/
theorem count_le_box (partner : ℕ → ℤ × ℤ × ℤ → Option (ℤ × ℤ × ℤ))
    (next : ∀ n u v, partner n u = some v → dist v u ≤ 1) (n : ℕ) (u : ℤ × ℤ × ℤ) :
    (past (fun u => {u}) partner n u).card ≤ (2 * n + 1) ^ 3 := by
  rw [← box_card u n]; apply Finset.card_le_card; intro x hx
  have := reach_next partner next n u x hx
  simp only [box, Finset.mem_product, Finset.mem_Icc, dist] at this ⊢; omega
end PastBounds
#print axioms PastBounds.count_le_pow
#print axioms PastBounds.reach_next
#print axioms PastBounds.count_le_box
