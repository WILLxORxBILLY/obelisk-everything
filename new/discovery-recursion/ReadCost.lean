import Std
namespace ReadCost
theorem count (n m : Nat) (f : Fin n → Fin m)
    (inj : ∀ a b, f a = f b → a = b) : n ≤ m := by
  induction n generalizing m with
  | zero => omega
  | succ n ih =>
    cases m with
    | zero => have := (f 0).isLt; omega
    | succ m =>
      let z := (f 0).val
      let g : Fin n → Fin m := fun i =>
        have h : (f i.succ).val ≠ z := by
          intro e
          have bad := inj i.succ 0 (Fin.ext e)
          exact Fin.succ_ne_zero i bad
        ⟨if (f i.succ).val < z then (f i.succ).val else (f i.succ).val - 1, by
          have hz : z < m+1 := (f 0).isLt
          split <;> omega⟩
      apply Nat.succ_le_succ
      apply ih m g
      intro a b h
      have h' := congrArg Fin.val h
      dsimp [g] at h'
      have ha : (f a.succ).val ≠ z := fun e => Fin.succ_ne_zero a (inj a.succ 0 (Fin.ext e))
      have hb : (f b.succ).val ≠ z := fun e => Fin.succ_ne_zero b (inj b.succ 0 (Fin.ext e))
      have eq : (f a.succ).val = (f b.succ).val := by
        split at h' <;> split at h' <;> omega
      have e := inj a.succ b.succ (Fin.ext eq)
      simpa using e

/-- On a fixed true support, store the index of the first zero that excludes
each adjacent support. A zero can exclude at most one. -/
theorem uniqueCost (hits zeros r n : Nat)
    (needed : r ≤ hits)
    (first : Fin n → Fin zeros)
    (distinct : ∀ a b, first a = first b → a = b) : r+n ≤ hits+zeros :=
  Nat.add_le_add needed (count n zeros first distinct)

/-- Removing an unhit point costs at most one neighbor, no matter which
previous exclusions have already been paid for. -/
theorem charge (initial final negatives : Nat)
    (e : initial ≤ final + negatives) (left : Nat) (lost : final ≤ left+1) :
    initial ≤ left + (negatives+1) := by omega

theorem mean (total misses signs : Nat)
    (parts : total = signs+misses)
    (edges : 270*15*16 ≤ 2*misses)
    (full : 4*4320 ≤ signs) : 49680 ≤ total := by omega

theorem lift (r : Nat) :
    10 * 2^(r+1) = 2 * (10*2^r) := by rw [Nat.pow_succ];omega

end ReadCost
#print axioms ReadCost.uniqueCost
#print axioms ReadCost.mean
