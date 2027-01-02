import R3
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
variable {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}
/-- **Any lot.** Keep α of each thing and do the part θ of what is ready, any α and θ not below 0: the worst pair does not get worse. -/
theorem any_lot (sh : Shut F K) (o : On F K x) (k0 : 0 ≤ κ) (w : Within F K κ x) {α θ : ℝ} (a : 0 ≤ α) (t : 0 ≤ θ) : Within F K κ fun m => α * x m + θ * Q F x m := fun m hm n hn b => by
  have p := mul_le_mul_of_nonneg_left (w m hm n hn b) a
  have q := mul_le_mul_of_nonneg_left (w.round sh o k0 m hm n hn b) t
  show α * x m + θ * Q F x m ≤ κ * (α * x n + θ * Q F x n); linarith
/-- one pair, as numbers by two -/
def pair : Frame (ZMod 2 × ZMod 2) where
  B m n := m.1 * n.2 + m.2 * n.1
  add a m n := by simp only [Prod.fst_add, Prod.snd_add]; ring
  self := by decide
  symm a b := by ring
  two := by decide
/-- one x and one y -/
def oneEach : ZMod 2 × ZMod 2 → ℕ := fun m => if m = (1, 0) ∨ m = (0, 1) then 1 else 0
theorem pair_rounds (t : ℕ) : run pair oneEach (t + 1) (1, 0) = 1 + 2 * (run pair oneEach t (0, 1) * run pair oneEach t (1, 1)) ∧
    run pair oneEach (t + 1) (0, 1) = 1 + 2 * (run pair oneEach t (1, 0) * run pair oneEach t (1, 1)) ∧ run pair oneEach (t + 1) (1, 1) = 2 * (run pair oneEach t (1, 0) * run pair oneEach t (0, 1)) := by
  have u : (univ : Finset (ZMod 2 × ZMod 2)) = {(0, 0), (1, 0), (0, 1), (1, 1)} := by decide
  -- one round, for any numbers r
  have go : ∀ r : ZMod 2 × ZMod 2 → ℕ, ∀ m, (∑ n, if pair.B m n = 1 then r n * r (m + n) else 0) = (if pair.B m (0, 0) = 1 then r (0, 0) * r (m + (0, 0)) else 0) + ((if pair.B m (1, 0) = 1 then r (1, 0) * r (m + (1, 0)) else 0) +
      ((if pair.B m (0, 1) = 1 then r (0, 1) * r (m + (0, 1)) else 0) + (if pair.B m (1, 1) = 1 then r (1, 1) * r (m + (1, 1)) else 0))) := fun r m => by
    rw [u, sum_insert (by decide), sum_insert (by decide), sum_insert (by decide), sum_singleton]
  have s1 : oneEach (1, 0) = 1 := by decide
  have s2 : oneEach (0, 1) = 1 := by decide
  have s3 : oneEach (1, 1) = 0 := by decide
  refine ⟨?_, ?_, ?_⟩
  · show oneEach (1, 0) + _ = _
    rw [go, s1, if_neg (by decide), if_neg (by decide), if_pos (by decide), if_pos (by decide), show ((1, 0) + (0, 1) : ZMod 2 × ZMod 2) = (1, 1) by decide, show ((1, 0) + (1, 1) : ZMod 2 × ZMod 2) = (0, 1) by decide]; ring
  · show oneEach (0, 1) + _ = _
    rw [go, s2, if_neg (by decide), if_pos (by decide), if_neg (by decide), if_pos (by decide), show ((0, 1) + (1, 0) : ZMod 2 × ZMod 2) = (1, 1) by decide, show ((0, 1) + (1, 1) : ZMod 2 × ZMod 2) = (1, 0) by decide]; ring
  · show oneEach (1, 1) + _ = _
    rw [go, s3, if_neg (by decide), if_pos (by decide), if_pos (by decide), if_neg (by decide), show ((1, 1) + (1, 0) : ZMod 2 × ZMod 2) = (0, 1) by decide, show ((1, 1) + (0, 1) : ZMod 2 × ZMod 2) = (1, 0) by decide]; ring
/-- **One pair never settles.** From one x and one y, x + y is at least twice as common as x after rounds 1, 3, 5, ... and at most half as common after rounds 2, 4, 6, ... -/
theorem one_pair_swings (t : ℕ) : 2 * run pair oneEach (2 * t + 1) (1, 0) ≤ run pair oneEach (2 * t + 1) (1, 1) ∧ 2 * run pair oneEach (2 * t + 2) (1, 1) ≤ run pair oneEach (2 * t + 2) (1, 0) := by
  have same : ∀ t, run pair oneEach t (1, 0) = run pair oneEach t (0, 1) := by
    intro t; induction t with
    | zero => decide
    | succ t ih => rw [(pair_rounds t).1, (pair_rounds t).2.1, ih]
  -- x + y ahead, then behind with one to spare
  have fall : ∀ t, 2 * run pair oneEach t (1, 0) ≤ run pair oneEach t (1, 1) → 2 * run pair oneEach (t + 1) (1, 1) + 1 ≤ run pair oneEach (t + 1) (1, 0) := fun t h => by
    rw [(pair_rounds t).1, (pair_rounds t).2.2, ← same]; nlinarith [Nat.zero_le (run pair oneEach t (1, 0))]
  have rise : ∀ t, 2 * run pair oneEach t (1, 1) + 1 ≤ run pair oneEach t (1, 0) → 2 * run pair oneEach (t + 1) (1, 0) ≤ run pair oneEach (t + 1) (1, 1) := fun t h => by
    rw [(pair_rounds t).1, (pair_rounds t).2.2, ← same]
    have := Nat.mul_le_mul_left (run pair oneEach t (1, 0)) h
    nlinarith
  have odd : ∀ t, 2 * run pair oneEach (2 * t + 1) (1, 0) ≤ run pair oneEach (2 * t + 1) (1, 1) := by
    intro t; induction t with
    | zero => rw [(pair_rounds 0).1, (pair_rounds 0).2.2]; decide
    | succ t ih => exact rise _ (fall _ ih)
  exact ⟨odd t, (Nat.le_succ _).trans (fall _ (odd t))⟩
end Rounds
