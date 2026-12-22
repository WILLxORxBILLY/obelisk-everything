import Port
/-! This module uses the v6 matrices and the exact glides of gravity-cells. -/
set_option autoImplicit false
namespace RecordUnits
open Port ObeliskV6.Forms.Gauss ObeliskV6.Forms.Hermitian
open ObeliskV6.Bridges.LorentzCone (lorentz)
open ObeliskV6.Forms.HarmonicQuadruple (M2)

def independent (A : MC) : MC :=
  smulM (rq (1/2)) (addM (lorentz (glide 1) A) (lorentz (glide (-1)) A))

def repeated : Nat → MC → MC
  | 0, A => A
  | k+1, A => independent (repeated k A)

theorem unit (A : MC) : independent A = Φ 1 A := by
  unfold independent
  rw [sign_average,show (1:Rat)*1=1 by grind]

theorem independent_gain (k : Nat) (a b p q : Rat) :
    repeated k (H a b p q) = H (a+(k:Rat)*b) b p q := by
  induction k with
  | zero => simp [repeated]; grind
  | succ k ih =>
    rw [repeated,unit,ih,update]
    congr 1
    push_cast
    grind

theorem measured_independent (k : Nat) :
    detM (repeated k (H 0 1 0 0)) = rq (k:Rat) := by
  rw [independent_gain,determinant]
  simp; congr 1; grind

def shared (k : Nat) (A : MC) : MC :=
  smulM (rq (1/2)) (addM (lorentz (glide k) A) (lorentz (glide (-(k:Rat))) A))

theorem measured_shared (k : Nat) :
    detM (shared k (H 0 1 0 0)) = rq ((k:Rat)*(k:Rat)) := by
  unfold shared
  rw [sign_average,update,determinant]
  simp; congr 1; grind

#print axioms measured_independent
#print axioms measured_shared
end RecordUnits
