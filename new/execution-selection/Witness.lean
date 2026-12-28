import WhichTurns
import Execution

/-! Connect the actual machine and query lists emitted by the .obl compiler.
The two wires enumerate alternatives. Neither is installed as a policy. -/
open ObeliskFundamental ObeliskDictionary Execution Cert_WhichTurns
namespace Witness

-- case_live is [a,b,p]. mach_5 has [turn(a),turn(b)] in that order.
abbrev X := Fin 3
abbrev A := Fin 2
abbrev M := mach_5
abbrev R := rec_5
def wire (bits : List Nat) (z : Nat) : A :=
  if bits.getD (rec_5_list.idxOf z) 0 = 0 then 0 else 1
abbrev L := wire read_left
abbrev U := wire read_right

-- Only the earlier choice of turn(a) on b is fixed.
def observed (z : Nat) (i : A) := z = R 1 ∧ i = 0

theorem labels : Reusable M R id :=
  fun x y a b e h => j_5_reuse_proved x y a b e (congrArg lab_5 h)

theorem calls :
    (∀ x i, M.enabled x i = true) ∧
    (∀ x, L (R x) = (if x = 0 then 1 else 0)) ∧
    (∀ x, U (R x) = (if x = 1 then 0 else 1)) ∧
    M.apply 1 0 = 2 ∧ R 0 ≠ R 1 ∧ R 1 ≠ R 2 ∧ R 0 ≠ R 2 := by decide

theorem valid : Valid M R observed L ∧ Valid M R observed U := by
  constructor
  · refine ⟨fun x => calls.1 x _, ?_⟩
    rintro z i ⟨rfl,rfl⟩
    decide
  · refine ⟨fun x => calls.1 x _, ?_⟩
    rintro z i ⟨rfl,rfl⟩
    decide

/-- A1. The whole earlier observed prefix is preserved for *every* subset of
the two actions at p. This is a family of countermodels, not a default guard. -/
theorem any_subset (keep : A → Bool) :
    ∃ m : Machine X A, m.step = M.step ∧ Reusable m R id ∧
      m.enabled 1 0 = true ∧ m.apply 1 0 = 2 ∧ ∀ i, m.enabled 2 i = keep i := by
  let mask := fun (x : X) i => if R x = R 2 then keep i else true
  refine ⟨restrictTo M mask, rfl, (permission_iff M R labels mask).2 ?_, ?_, ?_, ?_⟩
  · intro x y a e _
    simp [mask,e]
  · simp [restrictTo,mask,calls.1,calls.2.2.2.2.2.1]
  · have step : M.step 1 0 = 2 := by decide
    simp [Machine.apply,restrictTo,mask,calls.1,calls.2.2.2.2.2.1,step]
  · intro i
    simp [restrictTo,mask,calls.1]

abbrev positive (x : X) (i : A) :=
  pairD modelD (atomProfile i) (case_live.getD x.val (fun _ => false)) = true

/-- This is a stronger challenge to ambiguity than mere permission.
Both alternatives work even if only positive actions are considered. -/
theorem both_positive : (∀ x, positive x (L (R x))) ∧ (∀ x, positive x (U (R x))) := by
  decide

/-- Completeness on attained records. No assumption of definability of f. -/
theorem exactly_two (f : Nat → A) (h : ∀ x, positive x (f (R x))) :
    (∀ x, f (R x) = L (R x)) ∨ (∀ x, f (R x) = U (R x)) := by
  have h0 : f (R 0) = 1 := (by decide : ∀ i, positive 0 i → i = 1) _ (h 0)
  have h1 : f (R 1) = 0 := (by decide : ∀ i, positive 1 i → i = 0) _ (h 1)
  have tr : ∀ x : X, x = 0 ∨ x = 1 ∨ x = 2 := by decide
  rcases (by decide : ∀ i : A, i = 0 ∨ i = 1) (f (R 2)) with hl | hu
  · left; intro x
    rcases tr x with rfl | rfl | rfl <;> rw [calls.2.1] <;> simp [h0,h1,hl]
  · right; intro x
    rcases tr x with rfl | rfl | rfl <;> rw [calls.2.2.1] <;> simp [h0,h1,hu]

/-- Same machine, observations, positive first call and returned profile.
Different second choices AND next joint records. n counts actual invocations. -/
theorem same_prefix :
    after M R L 1 1 = 2 ∧ after M R U 1 1 = 2 ∧
    after M R L 1 2 = 1 ∧ after M R U 1 2 = 0 ∧
    R (after M R L 1 2) ≠ R (after M R U 1 2) := by decide

def swap (x : X) : X := if x = 2 then 2 else if x = 0 then 1 else 0
def flip (i : A) : A := if i = 0 then 1 else 0

/-- If the present data used for the choice must respect swapping a and b,
the machine has that symmetry but no single-valued selector can have it.
The earlier ordered call or a named port, if used, can break this symmetry. -/
theorem symmetry :
    (∀ x i, swap (M.apply x i) = M.apply (swap x) (flip i) ∧
      M.enabled x i = M.enabled (swap x) (flip i) ∧
      (positive x i ↔ positive (swap x) (flip i))) ∧
    ¬ ∃ f : Nat → A, ∀ x, f (R (swap x)) = flip (f (R x)) := by
  refine ⟨by decide, ?_⟩
  rintro ⟨f,h⟩
  exact (by decide : ∀ i : A, i ≠ flip i) (f (R 2)) (h 2)

end Witness
#print axioms Witness.labels
#print axioms Witness.calls
#print axioms Witness.valid
#print axioms Witness.any_subset
#print axioms Witness.both_positive
#print axioms Witness.exactly_two
#print axioms Witness.same_prefix
#print axioms Witness.symmetry

namespace Witness

/- Exact observations across all lengths for THIS emitted machine.
Select no preferred f. Compare all fixed functions of the same joint reading. -/
variable {Y : Type}
def agrees (P : (Nat → A) → Prop) (q : X → Y) : Prop :=
  ∀ f g, P f → P g → ∀ n, q (after M R f 1 n) = q (after M R g 1 n)

def Pos (f : Nat → A) : Prop := ∀ x, positive x (f (R x))
def bitP (x : X) : Nat := read_rp.getD x.val 0

theorem flip_on_positive : ∀ x i, positive x i →
    bitP (M.apply x i) = 1 - bitP x := by decide

/-- All positive selections, begun at b, give the same stream of p-readings.
A counting index represents length of a sequence of calls only. -/
theorem bitP_forced : agrees Pos bitP := by
  intro f g hf hg n
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [after, flip_on_positive _ _ (hf _), flip_on_positive _ _ (hg _), ih]

theorem positive_observations (q : X → Y) :
    agrees Pos q ↔ q 0 = q 1 := by
  constructor
  · intro h
    have e := h U L both_positive.2 both_positive.1 2
    rw [same_prefix.2.2.1,same_prefix.2.2.2.1] at e
    exact e
  · intro h f g hf hg n
    have factor : ∀ x y : X, bitP x = bitP y → x = y ∨ (x = 0 ∧ y = 1) ∨
        (x = 1 ∧ y = 0) := by decide
    rcases factor _ _ (bitP_forced f g hf hg n) with e | ⟨e,d⟩ | ⟨e,d⟩
    · exact congrArg q e
    · rw [e,d,h]
    · rw [e,d,h]

/-- On the original supplied total turns, a silent turn is also allowed.
The third witness uses the already generated 'both' reading as a wire. -/
theorem total_observations (q : X → Y) :
    agrees (Valid M R observed) q ↔ ∀ x y, q x = q y := by
  constructor
  · intro h
    have h01 := h U L valid.2 valid.1 2
    rw [same_prefix.2.2.1,same_prefix.2.2.2.1] at h01
    have hB : Valid M R observed (wire read_both) := by
      refine ⟨fun x => calls.1 x _, ?_⟩
      rintro z i ⟨rfl,rfl⟩
      decide
    have h02 := h (wire read_both) L hB valid.1 3
    rw [show after M R (wire read_both) 1 3 = 0 by decide,
        show after M R L 1 3 = 2 by decide] at h02
    have all : ∀ x : X, q 0 = q x := by
      intro x
      rcases (by decide : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2) x with rfl | rfl | rfl
      · rfl
      · exact h01
      · exact h02
    exact fun x y => (all x).symm.trans (all y)
  · exact fun h _ _ _ _ _ => h _ _

end Witness
#print axioms Witness.flip_on_positive
#print axioms Witness.bitP_forced
#print axioms Witness.positive_observations
#print axioms Witness.total_observations
