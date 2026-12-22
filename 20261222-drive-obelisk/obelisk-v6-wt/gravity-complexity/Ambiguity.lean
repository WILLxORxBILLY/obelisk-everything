import Port

/-!
# Two readings of identical rational port data

All operations come from the same two signed glides. On two ticks even the
four ordered branch outputs agree as input data to both rules. One rule takes
the determinant after averaging both signs. The other retains the final sign
until after the determinant. Both effective determinant laws have nonzero
positive gains. The last result concerns a predictor with access to a common
answer function and the entire branch map, without the choice of rule.

These are algebraic and identifiability statements. No hypothesis about
complexity classes, spacetime or a physical choice of readout is used.
-/

set_option autoImplicit false
namespace Ambiguity

universe u

open Port
open ObeliskV6.Forms.Gauss
open ObeliskV6.Forms.HarmonicQuadruple (M2)
open ObeliskV6.Forms.Hermitian
open ObeliskV6.Bridges.LorentzCone (lorentz dagger)

def mean (A B : MC) : MC := smulM (rq (1/2)) (addM A B)
def scalarMean (a b : GQ) : GQ := rq (1/2) * (a+b)
def arm (t : Rat) (A : MC) : MC := lorentz (glide t) A

theorem one_tick (A : MC) :
    mean (arm 1 A) (arm (-1) A) = Φ 1 A := by
  unfold mean arm
  rw [sign_average, show (1:Rat)*1 = 1 by grind]

theorem determinant_first (A : MC) :
    scalarMean (detM (arm 1 A)) (detM (arm (-1) A)) = detM A := by
  unfold scalarMean arm
  rw [glide_preserves_det, glide_preserves_det]
  ext <;> simp [rq] <;> grind

theorem one_tick_gap (a b p q : Rat) :
    let A := H a b p q
    detM (mean (arm 1 A) (arm (-1) A)) -
      scalarMean (detM (arm 1 A)) (detM (arm (-1) A)) = rq (b*b) := by
  dsimp only
  rw [one_tick, determinant_first, determinant_shift]
  ext <;> simp [rq] <;> grind

/-- Index the four raw outputs by the last sign, then the first sign. -/
abbrev Record := Bool → Bool → MC
def sign (b : Bool) : Rat := if b then 1 else -1
def raw (A : MC) : Record := fun i j => arm (sign i) (arm (sign j) A)
def row (table : Record) (i : Bool) : MC := mean (table i true) (table i false)

def retained (table : Record) : GQ :=
  scalarMean (detM (row table true)) (detM (row table false))

def merged (table : Record) : GQ :=
  detM (mean (row table true) (row table false))

theorem arm_linear_mean (t : Rat) (A B : MC) :
    mean (arm t A) (arm t B) = arm t (mean A B) := by
  simp only [mean, arm, glide_form, lorentz, dagger, addM, smulM, M2.mul, rq, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem row_formula (A : MC) (i : Bool) :
    row (raw A) i = arm (sign i) (Φ 1 A) := by
  change mean (arm (sign i) (arm 1 A)) (arm (sign i) (arm (-1) A)) = _
  rw [arm_linear_mean, one_tick]

/-- Only the placement of the determinant changes. -/
theorem same_data (A : MC) :
    retained (raw A) = detM (Φ 1 A) ∧ merged (raw A) = detM (Φ 2 A) := by
  unfold retained merged
  rw [row_formula, row_formula]
  refine ⟨determinant_first (Φ 1 A), ?_⟩
  change detM (mean (arm 1 (Φ 1 A)) (arm (-1) (Φ 1 A))) = _
  rw [one_tick, compose, show (1:Rat)+1 = 2 by grind]

/-- The two representative updates are positive on the Obelisk cone.
Each retains the original lower entry and both transverse coordinates. -/
theorem positive_updates (a b p q : Rat) (h : Cone a b p q) :
    (Φ 1 (H a b p q) = H (a+1*b) b p q ∧ Cone (a+1*b) b p q) ∧
    (Φ 2 (H a b p q) = H (a+2*b) b p q ∧ Cone (a+2*b) b p q) := by
  exact ⟨⟨update _ _ _ _ _, (positive_iff 1).mpr (by grind) _ _ _ _ h⟩,
         ⟨update _ _ _ _ _, (positive_iff 2).mpr (by grind) _ _ _ _ h⟩⟩

theorem two_tick_gap (a b p q : Rat) :
    let data := raw (H a b p q)
    merged data - retained data = rq (b*b) := by
  dsimp only
  rw [(same_data _).1, (same_data _).2, determinant_shift, determinant_shift]
  ext <;> simp [rq] <;> grind

/-- On the same advanced-coordinate input the R² coefficients are 0 and -1. -/
theorem characteristic (V R p q : Rat) :
    let data := raw (herm V p q (R+V));
    -retained data = rq (2*V*R + p*p + q*q) ∧
    -merged data = rq (2*V*R - R*R + p*p + q*q) := by
  dsimp only
  rw [(same_data _).1, (same_data _).2, advanced_form, advanced_form]
  constructor <;> ext <;> simp [rq] <;> grind

/-- A single positive input suffices. Its two target determinants are 1 and 2. -/
def probe : MC := H 0 1 0 0

theorem witness :
    Cone 0 1 0 0 ∧ retained (raw probe) = rq 1 ∧ merged (raw probe) = rq 2 := by
  refine ⟨(cone_iff _ _ _ _).mpr (by grind), ?_⟩
  rw [(same_data _).1, (same_data _).2]
  unfold probe
  rw [determinant_shift, determinant_shift, determinant]
  constructor <;> ext <;> simp [rq] <;> grind

/-- Fix any shared oracle answers. Even a predictor given the complete
raw response function and the probe cannot match both determinant readings. -/
theorem shared_answers {Query : Type u} (answers : Query → Bool)
    (predict : (Query → Bool) → (MC → Record) → MC → GQ) :
    ¬ (predict answers raw probe = retained (raw probe) ∧
       predict answers raw probe = merged (raw probe)) := by
  rw [witness.2.1, witness.2.2]
  rintro ⟨e, f⟩
  have bad := congrArg GQ.re (e.symm.trans f)
  simp only [rq] at bad
  grind

/-- The worst absolute error on these two real outputs is at least 1/2.
The midpoint attains that radius. -/
theorem sharp_radius (z : Rat) :
    let a := (retained (raw probe)).re
    let b := (merged (raw probe)).re
    (1/2 ≤ z-a ∨ 1/2 ≤ b-z) ∧ 3/2-a = 1/2 ∧ b-3/2 = 1/2 := by
  dsimp only
  rw [witness.2.1, witness.2.2]
  simp only [rq]
  grind

#print axioms one_tick
#print axioms determinant_first
#print axioms one_tick_gap
#print axioms arm_linear_mean
#print axioms row_formula
#print axioms same_data
#print axioms positive_updates
#print axioms two_tick_gap
#print axioms characteristic
#print axioms witness
#print axioms shared_answers
#print axioms sharp_radius

end Ambiguity
