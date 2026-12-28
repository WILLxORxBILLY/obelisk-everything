import Mathlib

/-! Full-support independent preparations exist for any two centre
    probabilities strictly between zero and a quarter. Here each marginal
    is described by its centre and its two constant triples. -/
namespace DifferentAttain
set_option autoImplicit false
set_option maxHeartbeats 3000000

theorem attainable (z w : ℝ) (hz : 0 < z) (hw : 0 < w)
    (hZ : z < 1/4) (hW : w < 1/4) :
    ∃ a b c d k : ℝ, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < k ∧
      b < a ∧ c < d ∧ z+3*(a+b)=1 ∧ w+3*(c+d)=1 ∧
      a*d+b*c=k ∧ z*c+w*a+2*a*c=k ∧ z*d+w*b+2*b*d=k := by
  let s := (1-z)/3
  let t := (1-w)/3
  have zs : z < s := by unfold s; linarith
  have wt : w < t := by unfold t; linarith
  have hs := hz.trans zs
  have ht := hw.trans wt
  let u := Real.sqrt ((z*t+w*s)/(2*(s+z)*(t+w)))
  have pos : 0 < (z*t+w*s)/(2*(s+z)*(t+w)) := by positivity
  have hu : 0 < u := Real.sqrt_pos.2 pos
  have sq : u^2 = (z*t+w*s)/(2*(s+z)*(t+w)) := Real.sq_sqrt pos.le
  have eq : u^2 * (2*(s+z)*(t+w)) = z*t+w*s :=
    (eq_div_iff (by positivity)).mp sq
  have bound : u < 1/2 := by
    have lt : u^2 < 1/4 := by
      rw [sq,div_lt_iff₀ (by positivity)]
      linarith [mul_pos (sub_pos.mpr zs) (sub_pos.mpr wt)]
    nlinarith
  let A := (s+z)*u
  let D := (t+w)*u
  have ha : 0 < A := by unfold A; positivity
  have hd : 0 < D := by unfold D; positivity
  have asmall : A < s := by unfold A; linarith [mul_lt_mul_of_pos_left bound (add_pos hs hz)]
  have dsmall : D < t := by unfold D; linarith [mul_lt_mul_of_pos_left bound (add_pos ht hw)]
  let a := (s+A)/2
  let b := (s-A)/2
  let c := (t-D)/2
  let d := (t+D)/2
  have pa : 0 < a := by unfold a; positivity
  have pb : 0 < b := by unfold b; linarith
  have pc : 0 < c := by unfold c; linarith
  have pd : 0 < d := by unfold d; positivity
  refine ⟨a,b,c,d,a*d+b*c,pa,pb,pc,pd,by positivity,?_,?_,?_,?_,rfl,?_,?_⟩
  · unfold b a; linarith
  · unfold c d; linarith
  · unfold a b s; ring
  · unfold c d t; ring
  · unfold a b c d A D
    linear_combination -eq/2
  · unfold a b c d A D
    linear_combination -eq/2

#print axioms attainable
end DifferentAttain
