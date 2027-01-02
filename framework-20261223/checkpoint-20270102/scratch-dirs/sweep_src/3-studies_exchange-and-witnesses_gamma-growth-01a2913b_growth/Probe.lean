import Obelisk

namespace GrowthStudy

/-- The ordered-line fragment of the current interpreter. -/
def rightCompose [DecidableEq P] (left right : P × P) : Option (P × P) :=
  if left.2 = right.1 ∧ left.1 ≠ right.2 then some (left.1, right.2) else none

theorem right_origin [DecidableEq P] (left right next : P × P)
    (ok : rightCompose left right = some next) : left.1 = next.1 := by
  unfold rightCompose at ok
  split at ok <;> simp_all
  have h := congrArg (fun x : P × P => x.1) ok
  exact h

theorem equal_future (step : S → A → S) (obs : S → O) (w : List A)
    (x y : S) (same : x = y) : obs (w.foldl step x) = obs (w.foldl step y) := by
  rw [same]

def peel (n : Nat) : Nat := n.pred

theorem peel_iter (k n : Nat) : (List.replicate k ()).foldl (fun s _ => peel s) n = n - k := by
  induction k generalizing n with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.foldl_cons, ih]
    unfold peel
    rw [Nat.pred_eq_sub_one, Nat.sub_sub, Nat.add_comm]

theorem peel_min_separation (i j : Nat) (ordered : i < j) :
    ((List.replicate i ()).foldl (fun s _ => peel s) i = 0) ∧
    ((List.replicate i ()).foldl (fun s _ => peel s) j ≠ 0) ∧
    (∀ k < i, ((List.replicate k ()).foldl (fun s _ => peel s) i ≠ 0) ∧
      ((List.replicate k ()).foldl (fun s _ => peel s) j ≠ 0)) := by
  simp only [peel_iter]
  exact ⟨Nat.sub_self i, Nat.ne_of_gt (Nat.sub_pos_of_lt ordered),
    fun k hk => ⟨Nat.ne_of_gt (Nat.sub_pos_of_lt hk),
      Nat.ne_of_gt (Nat.sub_pos_of_lt (Nat.lt_trans hk ordered))⟩⟩

def pulse (n : Nat) : Prop := ∃ k : Nat, n = 2 ^ k

theorem distinct_pulse_futures (i j : Nat) (ordered : i < j) :
    ∃ t : Nat, pulse (i + t) ∧ ¬ pulse (j + t) := by
  let k := max i (j - i)
  have hi : i ≤ k := Nat.le_max_left _ _
  have hd : j - i ≤ k := Nat.le_max_right _ _
  have openBound : k < 2 ^ k := Nat.lt_two_pow_self
  let t := 2 ^ k - i
  have leftHit : i + t = 2 ^ k := by dsimp [t]; omega
  have rightLower : 2 ^ k < j + t := by omega
  have rightUpper : j + t < 2 ^ (k + 1) := by
    rw [Nat.pow_succ]
    omega
  refine ⟨t, ⟨k, leftHit⟩, ?_⟩
  rintro ⟨l, hl⟩
  by_cases h : l ≤ k
  · have bound := Nat.pow_le_pow_right (by decide : 0 < 2) h
    omega
  · have bound := Nat.pow_le_pow_right (by decide : 0 < 2) (show k + 1 ≤ l by omega)
    omega

end GrowthStudy

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms GrowthStudy.right_origin
#print axioms GrowthStudy.equal_future
#print axioms GrowthStudy.peel_min_separation

#print axioms GrowthStudy.distinct_pulse_futures
