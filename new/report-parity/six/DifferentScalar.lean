import Mathlib

/-! Constant triples. These hypotheses are the two normalizations and
    three gap equations after Different.full_support has been applied. -/
namespace DifferentScalar
set_option autoImplicit false
set_option maxHeartbeats 3000000

theorem reduce (z w a b c d : ℝ) :
    (z*c+w*a+2*a*c = a*d+b*c ∧ z*d+w*b+2*b*d = a*d+b*c) ↔
    ((z+(a+b))*(c-d)+(w+(c+d))*(a-b) = 0 ∧
     z*(c+d)+w*(a+b) = -2*(a-b)*(c-d)) := by
  constructor
  · rintro ⟨h,j⟩
    constructor
    · linear_combination h - j
    · linear_combination h + j
  · rintro ⟨h,j⟩
    constructor
    · linear_combination (h+j)/2
    · linear_combination (j-h)/2

variable {z w a b c d k : ℝ}

theorem weight (p : z+3*(a+b)=1) (q : w+3*(c+d)=1)
    (mix : a*d+b*c=k) (i : z*c+w*a+2*a*c=k) (j : z*d+w*b+2*b*d=k) :
    36*k = 2+z+w-4*z*w := by
  have e : 36*k = 18*(a+b)*(c+d) + 9*(z*(c+d)+w*(a+b)) := by
    linear_combination -18*mix - 9*i - 9*j
  rw [e,show a+b=(1-z)/3 by linarith,show c+d=(1-w)/3 by linarith]
  ring

theorem endpoint (p : z+3*(a+b)=1) (q : w+3*(c+d)=1)
    (mix : a*d+b*c=k) (i : z*c+w*a+2*a*c=k) (j : z*d+w*b+2*b*d=k) :
    (1-4*z)*k = 2*(1+2*w)*a*b := by
  have e : ((a+b)-z)*k = 2*a*b*((c+d)+w) := by
    linear_combination z*mix - a*j - b*i
  linear_combination 3*e - k*p + (2*a*b)*q

theorem centre_lt (p : z+3*(a+b)=1) (q : w+3*(c+d)=1)
    (mix : a*d+b*c=k) (i : z*c+w*a+2*a*c=k) (j : z*d+w*b+2*b*d=k)
    (ha : 0 < a) (hb : 0 < b) (hw : 0 < w) (hk : 0 < k) :
    z < 1/4 := by
  have pos : 0 < (1-4*z)*k := by rw [endpoint p q mix i j]; positivity
  by_contra! h
  exact (mul_nonpos_of_nonpos_of_nonneg (show 1-4*z ≤ 0 by linarith) hk.le).not_gt pos

theorem full_support_bounds (p : z+3*(a+b)=1) (q : w+3*(c+d)=1)
    (mix : a*d+b*c=k) (i : z*c+w*a+2*a*c=k) (j : z*d+w*b+2*b*d=k)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hz : 0 < z) (hw : 0 < w) (hk : 0 < k) :
    z < 1/4 ∧ w < 1/4 ∧ 1/16 < 1-15*k ∧ 1-15*k < 1/6 := by
  have h := centre_lt p q mix i j ha hb hw hk
  have g := centre_lt q p (a:=c) (b:=d) (c:=a) (d:=b)
    (by linear_combination mix) (by linear_combination i) (by linear_combination j) hc hd hz hk
  have e := weight p q mix i j
  have u : 0 < 1-4*z := by linarith
  have v : 0 < 1-4*w := by linarith
  refine ⟨h,g,?_,?_⟩
  · linarith [mul_pos u v]
  · linarith [mul_pos u hw]

#print axioms reduce
#print axioms weight
#print axioms endpoint
#print axioms centre_lt
#print axioms full_support_bounds
end DifferentScalar
