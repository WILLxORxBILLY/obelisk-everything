import Scores
/-! Supplied reading is the raw quadratic score on a real signed record.
Use six repetitions on that same vector. No initial population calibration
or squared contrasts are required. U is the second actual exchange of the
four real coordinates. The proof uses no choice of complex structure. -/
namespace SixReadings
open Spin Scores
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 10000
noncomputable section
abbrev Six := ℝ × ℝ × ℝ × ℝ × ℝ × ℝ
def read6 (v : R) : Six :=
  (z v, z (T v), z (U v), z (U (T v)), z (T (U v)), z (T (U (T v))))
def err : Six → ℝ
  | (a,b,c,d,e,f) => a^2+b^2+c^2+d^2+e^2+f^2+(a-f)^2+(b-e)^2+(c-d)^2
def skew : R → R → ℝ
  | (a,b,c,d),(i,j,k,l) =>
    a*j-b*i-c*l+d*k-(a*k-c*i-d*j+b*l)+a*l-d*i-b*k+c*j

theorem certificate (v w : R) :
    err (read6 v - read6 w) =
      3 * size (v-w) * size (v+w) + 3 * (size v - size w)^2 + 4 * (skew v w)^2 := by
  obtain ⟨a,b,c,d⟩ := v
  obtain ⟨i,j,k,l⟩ := w
  simp only [err,read6,skew,z,u,Scores.w,dot,P,Q,T,U,size,Prod.mk_sub_mk]
  ring

theorem lower (v w : R) :
    3 * size (v-w) * size (v+w) ≤ err (read6 v - read6 w) := by
  rw [certificate]
  linarith [sq_nonneg (size v-size w),sq_nonneg (skew v w)]

theorem upper (v w : R) :
    err (read6 v - read6 w) ≤ 6 * size (v-w) * size (v+w) := by
  rw [certificate]
  obtain ⟨a,b,c,d⟩ := v
  obtain ⟨i,j,k,l⟩ := w
  let p := a*j-b*i-c*l+d*k
  let q := a*k-c*i-d*j+b*l
  let r := a*l-d*i-b*k+c*j
  have h : 0 ≤ 4 * ((p+q)^2 + (q+r)^2 + (p-r)^2) :=
    mul_nonneg (by norm_num) (add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _))
  apply sub_nonneg.mp
  refine le_of_le_of_eq h ?_
  simp only [size,skew,p,q,r,Prod.mk_sub_mk]
  ring

theorem nonneg (v : R) : 0 ≤ size v := by
  obtain ⟨a,b,c,d⟩ := v
  simp only [size]
  positivity

theorem vanish (v : R) (h : size v = 0) : v = 0 := by
  obtain ⟨a,b,c,d⟩ := v
  simp only [size] at h
  simp only [Prod.ext_iff,Prod.fst_zero,Prod.snd_zero]
  split_ands <;> nlinarith [sq_nonneg a,sq_nonneg b,sq_nonneg c,sq_nonneg d]

theorem even (v : R) : read6 (-v) = read6 v := by
  obtain ⟨a,b,c,d⟩ := v
  simp only [read6,z,u,Scores.w,dot,P,Q,T,U,Prod.ext_iff]
  split_ands <;> ring

theorem complete (v w : R) : read6 v = read6 w ↔ v = w ∨ v = -w := by
  constructor
  · intro h
    have k := lower v w
    have zero : err (0 : Six) = 0 := by
      change err (0,0,0,0,0,0) = 0
      norm_num [err]
    rw [h,sub_self,zero] at k
    have d : size (v-w) * size (v+w) = 0 := by
      nlinarith [mul_nonneg (nonneg (v-w)) (nonneg (v+w))]
    rcases mul_eq_zero.mp d with a|a
    · exact Or.inl (sub_eq_zero.mp (vanish _ a))
    · exact Or.inr (eq_neg_of_add_eq_zero_left (vanish _ a))
  · rintro (rfl|rfl)
    · rfl
    · exact even _

theorem decoder {Y : Type} (f : R → Y) :
    (∃ g : {b // ∃ v,read6 v=b} → Y, ∀ v,g ⟨read6 v,v,rfl⟩ = f v) ↔
      ∀ v, f (-v) = f v := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h v => h _ _ (even v)
  · intro h v w eq
    rcases (complete _ _).mp eq with rfl|rfl
    · rfl
    · exact h _
end
#print axioms certificate
#print axioms lower
#print axioms upper
#print axioms nonneg
#print axioms vanish
#print axioms even
#print axioms complete
#print axioms decoder
end SixReadings
