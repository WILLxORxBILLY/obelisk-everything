import Reduction
open Finset
noncomputable section
namespace Cube.Returns

theorem minorant (x : ℝ) :
    4040*x^2 - 720*x^4 + 48*x^6 - x^8 ≤ 4000*|x| := by
  let y := |x|
  have hy : 0 ≤ y := abs_nonneg _
  have h : 0 ≤ y * ((y-1591/1000)^2 * ((y-457/100)^2 *
      (y^3 + 6161/500*y^2 + 51332023/1000000*y + 587531443/7812500)
      + 566614429333/200000000000*y + 4170438863802053/500000000000000)
      + 3327136579232427287/1000000000000000000*y
      + 1592362306561996651307/500000000000000000000) := by positivity
  ring_nf at h
  have a : y^2 = x^2 := sq_abs x
  have b : y^4 = x^4 := by rw [show 4=2*2 by rfl,pow_mul,a,pow_mul]
  have c : y^6 = x^6 := by rw [show 6=2*3 by rfl,pow_mul,a,pow_mul]
  have d : y^8 = x^8 := by rw [show 8=2*4 by rfl,pow_mul,a,pow_mul]
  rw [b,c,d,a] at h
  exact sub_nonneg.mp (by linear_combination h)

def moment {I : Type} [Fintype I] (v : I → ℝ) (n : ℕ) := ∑ i, v i ^ n

theorem signedNuclear {I : Type} [Fintype I] (v : I → ℝ) (d f : ℝ)
    (two : moment v 2 = Fintype.card I)
    (four : moment v 4 = Fintype.card I * (3 - 2*d - 2*f))
    (six : Fintype.card I * (15 - 30*d + 16*d^2 - 30*f) ≤ moment v 6)
    (eight : moment v 8 ≤ Fintype.card I * 105) :
    (Fintype.card I : ℝ) * (2495 + 768*d^2) ≤ 4000 * ∑ i, |v i| := by
  have h := sum_le_sum (s := univ) (fun i _ => minorant (v i))
  simp only [sum_sub_distrib,sum_add_distrib,← mul_sum] at h
  unfold moment at *
  linear_combination h + 720*four - 4040*two + 48*six + eight

-- For a random pair of directions on a cube, the signed product on a
-- three-pair return differs from one by at most the sum of face losses.
theorem tile (a b : ℝ) (ha : a ≤ 1) (hb : b ≤ 1) :
    1 - a*b ≤ (1-a)+(1-b) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]

theorem unitList (l : List ℝ) (h : ∀ x ∈ l, |x| = 1) : |l.prod| = 1 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.prod_cons,abs_mul,h a (by simp),ih (fun x hx => h x (by simp [hx])),one_mul]

theorem crossingCharge (v : List ℝ) (h : ∀ x ∈ v, |x| = 1) :
    1 - v.prod ≤ (v.map (fun x => 1-x)).sum := by
  induction v with
  | nil => simp
  | cons a l ih =>
    have ha := (le_abs_self a).trans (h a (by simp)).le
    have hl : ∀ x ∈ l, |x| = 1 := fun x hx => h x (by simp [hx])
    have hp : |l.prod| = 1 := unitList l hl
    rw [List.prod_cons,List.map_cons,List.sum_cons]
    exact (tile a _ ha ((le_abs_self _).trans hp.le)).trans (add_le_add le_rfl (ih hl))



theorem smooth (x a y : ℝ) (hx : 0 ≤ x) (ha : 0 < a)
    (hy : 0 < y) (h : y^2=x^2+a^2) : x-x^2/y ≤ a/2 := by
  have hxy : x ≤ y := by nlinarith
  have t : x - x^2/y ≤ x*a^2/y^2 := by
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left hxy (sq_nonneg x),
      congrArg (x * ·) h]
  apply t.trans
  rw [div_le_iff₀ (by positivity),h]
  nlinarith [mul_nonneg ha.le (sq_nonneg (x-a))]

theorem angleLoss (m t u : ℝ) (hm : 2 ≤ m) (ht : 0 ≤ t) (hs : t ≤ 1/10)
    (hu : 0 ≤ u) (h : m*u^2=m-2*t-t^2) : 1-(t+2*t^2)/m ≤ u := by
  have hp : 0 < m := by linarith
  have z : (t+2*t^2)^2 ≤ 3*m*t^2 := by
    have a : (1+2*t)^2 ≤ 6 := by nlinarith
    have b : (1+2*t)^2 ≤ 3*m := by linarith
    nlinarith [mul_le_mul_of_nonneg_right b (sq_nonneg t)]
  rw [sub_le_comm,le_div_iff₀ hp]
  by_contra! hh
  have n : 0 ≤ m-(t+2*t^2) := by nlinarith
  have k : m*u < m-(t+2*t^2) := by linarith
  have e := pow_lt_pow_left₀ k (mul_nonneg hp.le hu) (by decide : 2 ≠ 0)
  nlinarith [congrArg (m * ·) h]

theorem localRms {I : Type} [Fintype I] (g : I → ℝ)
    (h : ∑ i, (g i)^2 ≤ Fintype.card I) :
    ∑ i, (g i - 1)^2 ≤ 2*((Fintype.card I : ℝ) - ∑ i, g i) := by
  simp only [sub_sq,sum_add_distrib,sum_sub_distrib,← mul_sum,
    one_pow,mul_one,sum_const,card_univ,nsmul_eq_mul]
  linarith

-- delta is the rotation deficit. d is p times mean absolute edge deviation.
-- b is the centered endpoint penalty paid by the perturbed sweep.
theorem rigidity (delta d b t : ℝ) (ht : 0 < t) (hb : 0 ≤ b)
    (rows : b^2 ≤ 2*delta)
    (vary : t*d/2 ≤ delta + t*b + 4*t^2) :
    d ≤ 2*(delta/t + Real.sqrt (2*delta) + 4*t) := by
  have h : b ≤ Real.sqrt (2*delta) := (Real.le_sqrt hb (by nlinarith)).mpr rows
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left h ht.le]

theorem gap (p delta d b : ℝ) (hp : p ≤ 607/1000)
    (rows : b^2 ≤ 2*delta)
    (vary : (1/200000)*d/2 ≤ delta + (1/200000)*b + 4*(1/200000)^2)
    (dual : (1-delta)*(2495/4000 - 3/400) ≤ p + (200/3)*d) :
    1/10000000000 < delta := by
  by_contra! h
  have t : b ≤ 15/1000000 := by nlinarith
  linarith

end Cube.Returns
