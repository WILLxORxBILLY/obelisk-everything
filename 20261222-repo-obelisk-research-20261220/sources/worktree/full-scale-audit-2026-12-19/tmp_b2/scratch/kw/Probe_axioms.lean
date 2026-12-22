import Obelisk
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false
open scoped BigOperators

namespace MobileGap

/-- Scalar path estimate used after telescoping an endpoint difference. -/
theorem scalar_path_cauchy {ι : Type} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (x i)^2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) x

/-- Sum the local trace-norm budget against the norms of the local terms. -/
theorem local_energy_budget {ι : Type} (s : Finset ι) (cost diff : ι → ℝ) {b J L : ℝ}
    (hb : 0 ≤ b) (hs : (∑ i ∈ s, cost i) ≤ J*L)
    (hp : ∀ i ∈ s, |diff i| ≤ cost i*b) :
    |∑ i ∈ s, diff i| ≤ (J*L)*b := by
  calc
    |∑ i ∈ s, diff i| ≤ ∑ i ∈ s, |diff i| := Finset.abs_sum_le_sum_abs diff s
    _ ≤ ∑ i ∈ s, cost i*b := Finset.sum_le_sum hp
    _ = (∑ i ∈ s, cost i)*b := by rw [Finset.sum_mul]
    _ ≤ (J*L)*b := mul_le_mul_of_nonneg_right hs hb

/-- The mixture of one- and two-step Laplacians minimizes at the largest
nontrivial cosine once that cosine is at least one half. -/
theorem mixed_dispersion_min {c x : ℝ} (hc : 1/2 ≤ c) (hx : -1 ≤ x) (hx' : x ≤ c) :
    3/2-c/2-c^2 ≤ 3/2-x/2-x^2 := by
  have hp : 0 ≤ c+x+1/2 := by linarith only [hc,hx]
  have h := mul_nonneg (sub_nonneg.mpr hx') hp
  nlinarith only [h]

/-- Apply the exact rational cosine intervals provided by the finite certificate. -/
theorem finite_gap_separation {a b : ℝ}
    (au : a ≤ 121/88200) (bl : 23983/7680000 ≤ b) :
    a < 1/400 ∧ 1/400 < b := by
  constructor <;> linarith only [au,bl]

abbrev Case := Bool

def record (_ : Case) : Unit := ()
def verdict (x : Case) : Bool := x
def firstTwistProbe (x : Case) : Bool := x

abbrev Decodes {Y : Type} (f : Case → Y) :=
  ∃ dec : {y // ∃ x, f x = y} → Bool, ∀ x, dec ⟨f x,x,rfl⟩ = verdict x

theorem gap_collision : ¬ Decodes record := by
  intro h
  have hh := (Obelisk.recovery_iff_constant_on_fibres record verdict).mp h false true rfl
  exact (by decide : verdict false ≠ verdict true) hh

theorem one_probe_attains : Decodes firstTwistProbe := by
  apply (Obelisk.recovery_iff_constant_on_fibres firstTwistProbe verdict).mpr
  intro x y h
  exact h

/-- The exact ranks from the routed six-spin contractions at eight sites. -/
def intervalRank (i : Fin 8) : Nat := ([64,58,58,64,64,64,64,64] : List Nat)[i.val]!
def rankVerdict (i : Fin 8) : Bool := intervalRank i == 64
def seesAnchor (i : Fin 8) : Bool := decide (∃ j : Fin 6, (i.val+j.val)%8 = 0)
def sizeRecord (_ : Fin 8) : Unit := ()

theorem interval_rank_collision :
    ¬ ∃ g : {y // ∃ x, sizeRecord x = y} → Bool,
       ∀ x, g ⟨sizeRecord x,x,rfl⟩ = rankVerdict x := by
  intro h
  have h01 := (Obelisk.recovery_iff_constant_on_fibres sizeRecord rankVerdict).mp h 0 1 rfl
  exact (by decide : rankVerdict 0 ≠ rankVerdict 1) h01

theorem anchor_recovers_interval_rank :
    ∃ g : {y // ∃ x, seesAnchor x = y} → Bool,
       ∀ x, g ⟨seesAnchor x,x,rfl⟩ = rankVerdict x := by
  have h : ∀ x, seesAnchor x = rankVerdict x := by decide
  exact ⟨fun y => y.val, h⟩

end MobileGap

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms MobileGap.scalar_path_cauchy
#print axioms MobileGap.local_energy_budget
#print axioms MobileGap.mixed_dispersion_min
#print axioms MobileGap.finite_gap_separation
#print axioms MobileGap.gap_collision
#print axioms MobileGap.one_probe_attains
#print axioms MobileGap.interval_rank_collision
#print axioms MobileGap.anchor_recovers_interval_rank


#print axioms MobileGap.scalar_path_cauchy
#print axioms MobileGap.local_energy_budget
#print axioms MobileGap.mixed_dispersion_min
#print axioms MobileGap.finite_gap_separation
#print axioms MobileGap.gap_collision
#print axioms MobileGap.one_probe_attains
#print axioms MobileGap.interval_rank_collision
#print axioms MobileGap.anchor_recovers_interval_rank
