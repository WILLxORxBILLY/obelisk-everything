import Ends
import OnePort
import Scores
open ObeliskUnified Obelisk.ExteriorField Obelisk.Games
namespace Sight
-- A participant can know its own normalized line a. The direction sampled
-- on the product determines exactly which of the partner labels can be seen.
theorem observation (a b c : Rat) (v : Ends.V) :
    Ends.meeting a b v = Ends.meeting a c v ↔ v.2 = 0 ∨ b = c := by
  rw [(Ends.difference _ _ _).1,(Ends.difference _ _ _).1]
  simp only [Prod.mk.injEq]
  constructor
  · intro eq
    have e : (b-c)*v.2 = 0 := by grind
    rcases Rat.mul_eq_zero.mp e with h|h <;> grind
  · grind

theorem port_fixed (a b : Rat) (x : Rat) : Ends.meeting a b (x,0) = (x,0) := by
  rw [(Ends.difference _ _ _).1]
  simp only [Prod.mk.injEq]
  grind

theorem on_own_line (a b : Rat) :
    2*b = 3*a - (Ends.meeting a b (a,1)).1 := by
  rw [(Ends.difference _ _ _).1]
  grind

-- No normalization of the outer vectors is implicit here.
def omega (H : Excitation Rat) (q p r : Port Rat) := triple (el H) (el ⟨p,q⟩) (el ⟨q,r⟩)
def score (H : Excitation Rat) (q p r : Port Rat) :=
  tlSq (comm (el H) (comm (el ⟨p,q⟩) (el ⟨q,r⟩)))

theorem verdict (H : Excitation Rat) (q p r : Port Rat) (h : bracket p r ≠ 0) :
    score H q p r = 0 ↔ Wired H q := by
  unfold score Wired
  rw [(commring_witness_shared_port_discriminant H p q r).2]
  simp only [Rat.mul_eq_zero]
  grind

theorem signed (H : Excitation Rat) (q p r s : Port Rat) (h : ¬ Wired H q) :
    omega H q p r = omega H q p s ↔ bracket p r = bracket p s := by
  unfold omega
  rw [(commring_witness_shared_port_discriminant H p q r).1,
      (commring_witness_shared_port_discriminant H p q s).1]
  unfold Wired at h
  constructor
  · intro eq
    have e : (bracket p r - bracket p s)*form H q = 0 := by grind
    have z := (Rat.mul_eq_zero.mp e).resolve_right h
    grind
  · intro eq; rw [eq]

-- Two independent linear tests of the same unchanged, consistently scaled partner.
theorem independent (p e r s : Port Rat) (h : bracket p e ≠ 0)
    (a : bracket p r = bracket p s) (b : bracket e r = bracket e s) : r = s := by
  have x : r.u = s.u := by
    apply Ends.cancel h
    unfold bracket at *
    grind
  have y : r.v = s.v := by
    apply Ends.cancel h
    unfold bracket at *
    grind
  cases r; cases s; grind

theorem two_exposures (H : Excitation Rat) (q p e : Port Rat) (h : ¬ Wired H q)
    (d : bracket p e ≠ 0) :
    Covers (fun r => (omega H q p r,omega H q e r)) id := by
  intro r s eq
  exact independent p e r s d ((signed H q p r s h).mp (congrArg Prod.fst eq))
    ((signed H q e r s h).mp (congrArg Prod.snd eq))

-- With [q,r] fixed by normalization, one signed score already suffices.
theorem normalized (H : Excitation Rat) (q p r s : Port Rat) (h : ¬ Wired H q)
    (d : bracket p q ≠ 0) (same : bracket q r = bracket q s)
    (eq : omega H q p r = omega H q p s) : r = s :=
  independent p q r s d ((signed H q p r s h).mp eq) same

-- Exact link from the generated integer excitations to the separate
-- numeric reading audit. No run-time score accessor is postulated.
open Cert_OnePort
def n0 := comm (el excA_0) (el excB_0)
def n1 := comm (el excA_1) (el excB_1)
theorem same_comm : n0 = n1 := by rfl

theorem all_first_tests (H : Excitation Int) :
    trMul (el H) n0 = trMul (el H) n1 ∧
    tlSq (comm (el H) n0) = tlSq (comm (el H) n1) := by rw [same_comm]; exact ⟨rfl,rfl⟩

def sqZ (H L R : Excitation Int) :=
  (tlSq (comm (el H) (comm (el L) (el R)))).toNat
theorem receipt :
    Cert_Scores.r_0_list = [sqZ excC_0 excA_0 excB_0,sqZ excC_1 excA_1 excB_1] ∧
    Cert_Scores.r_1_list = [sqZ excC_2 excA_2 excB_2,sqZ excC_3 excA_3 excB_3] ∧
    Cert_Scores.q_0_list = read_need ∧ Cert_Scores.q_1_list = read_need ∧
    [triple (el excC_0) (el excA_0) (el excB_0),triple (el excC_1) (el excA_1) (el excB_1),
     triple (el excC_2) (el excA_2) (el excB_2),triple (el excC_3) (el excA_3) (el excB_3)] =
    [-16,-16,-16,-48] := by decide

#print axioms observation
#print axioms port_fixed
#print axioms on_own_line
#print axioms verdict
#print axioms signed
#print axioms independent
#print axioms two_exposures
#print axioms normalized
#print axioms same_comm
#print axioms all_first_tests
#print axioms receipt
end Sight
