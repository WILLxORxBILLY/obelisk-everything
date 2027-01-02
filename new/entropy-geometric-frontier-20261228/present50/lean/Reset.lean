import Mathlib.Tactic

namespace FiftyReset
noncomputable section

-- No additive ray gauge can absorb the tangent-tangent +1 shift.
-- N_i, N_j, N_k have putative coordinates a,b,c. T_ij, T_ik, T_jk have x,y,z.
theorem obstruction (a b c x y z : ℝ)
    (h1 : a+b=x) (h2 : a+c=y) (h3 : b+c=z)
    (r1 : a+x=a) (r2 : a+y=a) (r3 : b+z=b)
    (join : x+y+1=a) : False := by
  linarith

-- Seven actual occurrences. Distinct radii of repeated leaves are allowed, provided
-- the same multiset is used in the two terms. Two nested tangent joins add 2.
theorem swap (a b c d f g h : ℝ) :
    ((a+g)+(b+((d+h)+(c+f)+1))+1) -
      (a+(b+(g+((d+(c+f))+h)))) = 2 := by ring

abbrev eps : ℝ := 1/10000000
abbrev tol : ℝ := 6/500000 + 27*eps

theorem fallback (x u p q : ℝ) (hp : |p| ≤ 27*eps) (hq : |q| ≤ 27*eps)
    (prev : 3 < x+u+p) : 1-54*eps < x+(u-2)+q := by
  rw [abs_le] at hp hq
  linarith

theorem drive (u n h a : ℝ) (hhi : h ≤ 197/100) (nn : 0 ≤ n) (mx : n ≤ 11)
    (cost : a ≤ n*eps) (wall : 3 < h+n*u+a) : 9/100 < u := by
  by_contra! t
  unfold eps at *
  linarith [mul_le_mul_of_nonneg_left t nn]

theorem noDrive (u h a : ℝ) (hlo : -1/10 ≤ h) (cost : -11*eps ≤ a)
    (fits : h+11*u+a ≤ 3) : u < 283/1000 := by
  unfold eps at *
  linarith

theorem synth (u v h d e : ℝ) (hu : -1/5-eps ≤ u ∧ u < 283/1000)
    (hv : -1/5-eps ≤ v ∧ v < 283/1000) (hh : -1/10 ≤ h ∧ h ≤ 383/1000+eps)
    (hd : |d| ≤ eps) (he : |e| ≤ eps) :
    599/1000 < 1+u+v+d ∧ 1+u+v+d < 1567/1000 ∧
    49/100 < 1+u+v+d+h+e ∧ 1+u+v+d+h+e < 196/100 := by
  rw [abs_le] at hd he
  unfold eps at *
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

-- Every addition has a named increment, an index of two-unit reductions and error.
theorem walk (n : ℕ) (x u j : ℕ → ℝ)
    (h : ∀ i, i < n → |x (i+1)-x i-u i+2*j i| ≤ 27*eps) :
    |x n - x 0 - ∑ i ∈ Finset.range n, u i +
      2 * ∑ i ∈ Finset.range n, j i| ≤ n*(27*eps) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hi := abs_le.mp (ih (fun i lt => h i (Nat.lt_succ_of_lt lt)))
    have hs := abs_le.mp (h n (Nat.lt_succ_self _))
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Nat.cast_succ, abs_le]
    constructor <;> linarith

theorem direct (u j t : ℝ) (bound : |t| ≤ 6)
    (drift : |t-500000*u+2*j| ≤ 500000*(27*eps)) :
    |u - 2*j/500000| ≤ tol := by
  rw [abs_le] at bound drift ⊢
  unfold tol eps at *
  constructor <;> linarith

theorem frequency (p q : ℝ) (n : p+q=500000)
    (drift : 899/10000*p-221/100*q ≤ 6) :
    500000/26 < q := by
  linarith

theorem mixed (p q j t u v w : ℝ) (n : p+q=500000)
    (drift : 899/10000*p-221/100*q ≤ 6) (nonneg : 0 ≤ p)
    (bound : |t| ≤ 6) (balance : |t-(p*v+q*u)+2*j| ≤ 500000*(27*eps))
    (driveErr : |v-w| ≤ tol) :
    |u - (2*j-p*w)/q| < 51*tol := by
  have hq := frequency p q n drift
  have hp : 0 < q := by linarith
  rw [abs_le] at balance bound driveErr
  have l := mul_le_mul_of_nonneg_left driveErr.1 nonneg
  have r := mul_le_mul_of_nonneg_left driveErr.2 nonneg
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, add_comm, ← lt_sub_iff_add_lt]
  unfold tol eps at *
  constructor
  · rw [div_lt_iff₀ hp]
    linarith
  · rw [add_comm, ← sub_lt_iff_lt_add, lt_div_iff₀ hp]
    linarith

theorem estimate (a b c z : ℝ)
    (ha : |a| ≤ 51*tol+13*eps) (hb : |b| ≤ 51*tol+13*eps)
    (hc : |c| ≤ 51*tol+13*eps) (hz : |z| ≤ 1/2000) :
    |(a+b-c)/2+z| < 2/1000 := by
  rw [abs_le] at ha hb hc hz
  unfold tol eps at *
  rw [abs_lt]
  constructor <;> linarith

-- Selection uses exactly n low slots (p + 59 divided by 2000 on integers).
theorem selectSlots (a b c : ℤ)
    (ha : -100 ≤ a ∧ a ≤ 1970) (hb : -100 ≤ b ∧ b ≤ 1970)
    (hc : -100 ≤ c ∧ c ≤ 1970) :
    let p := 3*a+2*b+2*c+2000
    let n := (p+59)/2000
    0 ≤ n ∧ n ≤ 7 ∧ -60 < p-2000*n ∧ p-2000*n ≤ 1940 := by
  dsimp
  omega

theorem renew (t f h l : ℝ) (target : -60/1000 < t ∧ t ≤ 1940/1000)
    (leaves : |f| ≤ 7*(2/1000+12*eps)) (hits : |h| ≤ 6*eps) (mate : |l| ≤ 6*eps) :
    let high := t+f+h
    let low := t+f-2+l
    (-1/10) ≤ high ∧ high ≤ 197/100 ∧ |low-high+2| ≤ 12*eps ∧ -3 < low ∧ low ≤ 3 := by
  dsimp
  rw [abs_le] at leaves hits mate ⊢
  unfold eps at *
  refine ⟨?_,?_,⟨?_,?_⟩,?_,?_⟩ <;> linarith

end
end FiftyReset
#print axioms FiftyReset.obstruction
#print axioms FiftyReset.swap
#print axioms FiftyReset.fallback
#print axioms FiftyReset.drive
#print axioms FiftyReset.noDrive
#print axioms FiftyReset.synth
#print axioms FiftyReset.walk
#print axioms FiftyReset.direct
#print axioms FiftyReset.frequency
#print axioms FiftyReset.mixed
#print axioms FiftyReset.estimate
#print axioms FiftyReset.selectSlots
#print axioms FiftyReset.renew
