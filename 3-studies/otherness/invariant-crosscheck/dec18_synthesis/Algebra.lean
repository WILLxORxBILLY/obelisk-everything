import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.Ring.CharZero
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum

namespace FixedTests
variable {D : Type} [DivisionRing D]

def Exclusion (D : Type) [DivisionRing D] := ∀ a b : D, a*a + b*b ≠ -1

theorem obstruction (gap : Exclusion D) {a b z : D} (az : Commute a z)
    (bz : Commute b z) (eq : a*a + b*b + z*z = 0) : z = 0 := by
  by_contra nz
  apply gap (a*z⁻¹) (b*z⁻¹)
  rw [az.inv_right₀.symm.mul_mul_mul_comm, bz.inv_right₀.symm.mul_mul_mul_comm,
    ← add_mul,eq_neg_of_add_eq_zero_left eq,neg_mul,mul_assoc,← mul_assoc z z⁻¹,
    mul_inv_cancel₀ nz,one_mul,mul_inv_cancel₀ nz]

theorem symmetric_test (gap : Exclusion D) {a b d : D} (ha : Commute a d)
    (hb : Commute b d) (ea : a*a + (1+d)*(1+d) = 1) (eb : b*b + (1-d)*(1-d) = 1) :
    d = 0 := by
  have k : (a+b)*(a+b) + (a-b)*(a-b) + (d+d)*(d+d) = 0 := by
    calc
      _ = 2*(a*a + (1+d)*(1+d) + (b*b + (1-d)*(1-d)) - (1+1)) := by noncomm_ring
      _ = 0 := by rw [ea,eb]; noncomm_ring
  have t := obstruction gap ((ha.add_left hb).add_right (ha.add_left hb))
    ((ha.sub_left hb).add_right (ha.sub_left hb)) k
  by_contra h
  exact gap (1:D) 0 (by
    have e : (1:D)+1 = 0 := by
      apply mul_right_cancel₀ h
      rw [add_mul,one_mul,zero_mul,t]
    rw [mul_one,zero_mul,add_zero]
    exact eq_neg_of_add_eq_zero_left e)

theorem left (n : ℕ) (a b : D) : (n • a)*b = n • (a*b) := by
  induction n with
  | zero => simp
  | succ n ih => rw [succ_nsmul,add_mul,ih,succ_nsmul]

theorem right (n : ℕ) (a b : D) : a*(n • b) = n • (a*b) := by
  induction n with
  | zero => simp
  | succ n ih => rw [succ_nsmul,mul_add,ih,succ_nsmul]

variable [CharZero D]

theorem first_scale (gap : Exclusion D) (h r : D)
    (c : Commute r (625+144*(h*h))) :
    r*r + (625+144*(h*h))*(625+144*(h*h)) ≠ 600*600 := by
  intro eq
  have t0 : (625+144*(h*h)) - 450 = 0 := by
    have cz : Commute r ((625+144*(h*h)) - 450) := by
      apply c.sub_right
      show r*450 = 450*r
      noncomm_ring
    apply obstruction gap cz (b := 360*h)
    · show 360*h*((625+144*(h*h)) - 450) = ((625+144*(h*h)) - 450)*(360*h)
      noncomm_ring [left, right]
    calc
      _ = (r*r + (625+144*(h*h))*(625+144*(h*h))) - 600*600 := by
        simp only [show (625 : D) = (625 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (144 : D) = (144 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (600 : D) = (600 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (450 : D) = (450 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (360 : D) = (360 : ℕ) • (1 : D) by simp [nsmul_eq_mul]]
        noncomm_ring [left, right]
      _ = 0 := sub_eq_zero.mpr eq
  have t1 : (625+144*(h*h)) - 800 = 0 := by
    have cz : Commute r ((625+144*(h*h)) - 800) := by
      apply c.sub_right
      show r*800 = 800*r
      noncomm_ring
    apply obstruction gap cz (b := 480*h)
    · show 480*h*((625+144*(h*h)) - 800) = ((625+144*(h*h)) - 800)*(480*h)
      noncomm_ring [left, right]
    calc
      _ = (r*r + (625+144*(h*h))*(625+144*(h*h))) - 600*600 := by
        simp only [show (625 : D) = (625 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (144 : D) = (144 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (600 : D) = (600 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (800 : D) = (800 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (480 : D) = (480 : ℕ) • (1 : D) by simp [nsmul_eq_mul]]
        noncomm_ring [left, right]
      _ = 0 := sub_eq_zero.mpr eq
  have bad := (sub_eq_zero.mp t0).symm.trans (sub_eq_zero.mp t1)
  norm_num at bad

theorem second_scale (gap : Exclusion D) (h r : D)
    (c : Commute r (28561+3600*(h*h))) :
    r*r + (28561+3600*(h*h))*(28561+3600*(h*h)) ≠ 20280*20280 := by
  intro eq
  have t0 : (28561+3600*(h*h)) - 8450 = 0 := by
    have cz : Commute r ((28561+3600*(h*h)) - 8450) := by
      apply c.sub_right
      show r*8450 = 8450*r
      noncomm_ring
    apply obstruction gap cz (b := 7800*h)
    · show 7800*h*((28561+3600*(h*h)) - 8450) = ((28561+3600*(h*h)) - 8450)*(7800*h)
      noncomm_ring [left, right]
    calc
      _ = (r*r + (28561+3600*(h*h))*(28561+3600*(h*h))) - 20280*20280 := by
        simp only [show (28561 : D) = (28561 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (3600 : D) = (3600 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (20280 : D) = (20280 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (8450 : D) = (8450 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (7800 : D) = (7800 : ℕ) • (1 : D) by simp [nsmul_eq_mul]]
        noncomm_ring [left, right]
      _ = 0 := sub_eq_zero.mpr eq
  have t1 : (28561+3600*(h*h)) - 48672 = 0 := by
    have cz : Commute r ((28561+3600*(h*h)) - 48672) := by
      apply c.sub_right
      show r*48672 = 48672*r
      noncomm_ring
    apply obstruction gap cz (b := 18720*h)
    · show 18720*h*((28561+3600*(h*h)) - 48672) = ((28561+3600*(h*h)) - 48672)*(18720*h)
      noncomm_ring [left, right]
    calc
      _ = (r*r + (28561+3600*(h*h))*(28561+3600*(h*h))) - 20280*20280 := by
        simp only [show (28561 : D) = (28561 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (3600 : D) = (3600 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (20280 : D) = (20280 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (48672 : D) = (48672 : ℕ) • (1 : D) by simp [nsmul_eq_mul], show (18720 : D) = (18720 : ℕ) • (1 : D) by simp [nsmul_eq_mul]]
        noncomm_ring [left, right]
      _ = 0 := sub_eq_zero.mpr eq
  have bad := (sub_eq_zero.mp t0).symm.trans (sub_eq_zero.mp t1)
  norm_num at bad
end FixedTests
#print axioms FixedTests.obstruction
#print axioms FixedTests.symmetric_test
#print axioms FixedTests.first_scale
#print axioms FixedTests.second_scale
#print axioms FixedTests.left
#print axioms FixedTests.right
