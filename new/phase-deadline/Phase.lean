import Std

/- A prefix simulation carries at most 2^n phase choices.
   Units below are scaled by the number of surviving phases.
   Free balancing across split outcomes keeps the bound.
   Each raw call costs at most a factor four. -/
namespace Phase
open Lean.Grind

-- Orthogonal target and its sharp-pair translate have equal weights.
theorem paired_half (target translated total : Nat)
    (sharp : translated = target) (orth : target + translated ≤ total) :
    2 * target ≤ total := by omega

-- Counts scaled to common dyadic denominators. Good outcomes alone
-- must carry a deficit of at least half of one phase weight.
theorem deficit (n good weight goodHit allHit : Nat)
    (majority : n < 2 * good)
    (paired : 2 * allHit ≤ n * weight)
    (subset : goodHit ≤ allHit) (cap : goodHit ≤ good * weight) :
    weight ≤ 2 * (good * weight - goodHit) := by
  have h := Nat.mul_le_mul_right weight majority
  rw [Nat.succ_mul n weight, Nat.mul_assoc 2 good weight] at h
  omega

-- Loss in simulation units times the fixed remaining cost.
-- A selected child of a balanced free split weighs 1/2, raw continuation
-- selecting one report weighs 1/2 and can double the phase count.
theorem freeSplit (a child parent unit : Nat)
    (balance : child ≤ 2 * parent) (lower : unit ≤ a * child) :
    unit ≤ (2*a) * parent := by
  have h := Nat.mul_le_mul_left a balance
  grind

theorem rawStep (a child parent unit : Nat)
    (balance : child ≤ 2 * parent) (lower : unit ≤ (2*a) * child) :
    unit ≤ (4*a) * parent := by
  have h := Nat.mul_le_mul_left (2*a) balance
  grind

-- Linear extension of a signed equality across a row space.
variable {R : Type} [CommRing R]
def lin (rows : List (R × (Nat → R))) (t : Nat) : R :=
  match rows with
  | [] => 0
  | (w, f)::ys => w * f t + lin ys t

theorem transfer (rows : List (R × (Nat → R))) (x y : Nat) (s : R)
    (agree : ∀ z ∈ rows, z.2 x = s * z.2 y) :
    lin rows x = s * lin rows y := by
  induction rows with
  | nil => simp only [lin]; grind
  | cons z zs ih =>
    have first := agree z (by simp)
    have rest := ih (fun v hv => agree v (by simp [hv]))
    cases z
    simp only [lin] at *
    grind

-- Closure of any finite decision tree under unary or binary transitions.
-- A true node has at least one true successor for every allowed move.
inductive Escapes {S : Type} (endOK : S → Prop) (single : S → S → Prop)
    (fork : S → S → S → Prop) : S → Prop where
  | done {x} : endOK x → Escapes endOK single fork x
  | step {x y} : single x y → Escapes endOK single fork y → Escapes endOK single fork x
  | split {x y z} : fork x y z → Escapes endOK single fork y →
      Escapes endOK single fork z → Escapes endOK single fork x

theorem obstruction {S : Type} {endOK W : S → Prop} {single : S → S → Prop}
    {fork : S → S → S → Prop}
    (leaf : ∀ x, W x → ¬endOK x)
    (step : ∀ x y, single x y → W x → W y)
    (both : ∀ x y z, fork x y z → W x → W y ∨ W z)
    {x} (e : Escapes endOK single fork x) : ¬W x := by
  induction e with
  | done h => exact fun w => leaf _ w h
  | step h _ ih => exact fun w => ih (step _ _ h w)
  | split h _ _ a b => exact fun w => (both _ _ _ h w).elim a b

#print axioms freeSplit
#print axioms rawStep
#print axioms paired_half
#print axioms transfer
#print axioms deficit
#print axioms obstruction
end Phase
