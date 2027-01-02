import Mathlib

namespace DemicubeStress

-- Scalar support function for the spectral compression eigenvalues.
theorem payment (a b m x : ℝ) (h : m ≤ b) (k : m ≤ a - b) :
    m * |x| ≤ a * max x 0 - b * x := by
  rcases le_total 0 x with u|u
  · rw [abs_of_nonneg u, max_eq_left u]
    linarith [mul_le_mul_of_nonneg_right k u]
  · rw [abs_of_nonpos u, max_eq_right u]
    linarith [mul_le_mul_of_nonpos_right h u]

-- An equilibrium stress pays for any vector velocity.
theorem equilibrium {ι : Type*} [Fintype ι] (a b x : ι → ℝ) (m : ℝ)
    (h : ∀ i, m ≤ b i) (k : ∀ i, m ≤ a i - b i)
    (z : ∑ i, b i * x i = ∑ i, (67/150 : ℝ) * x i) :
    ∑ i, m * |x i| ≤ ∑ i, a i * max (x i) 0 - ∑ i, (67/150 : ℝ) * x i := by
  rw [← z, ← Finset.sum_sub_distrib]
  exact Finset.sum_le_sum fun i _ => payment _ _ _ _ (h i) (k i)

-- A dual cost on blocks forces a minimum copayment on the chosen edge.
theorem dual {ι : Type*} [Fintype ι] (w charge fee covered : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (cap : ∀ i, charge i ≤ fee i + 1091 * covered i)
    (hf : ∑ i, w i * fee i = 1957)
    (hz : (67/150 : ℝ) * 4788 ≤ ∑ i, w i * charge i) :
    (4541/27275 : ℝ) ≤ ∑ i, w i * covered i := by
  have h : ∑ i, w i * charge i ≤ ∑ i, w i * (fee i + 1091 * covered i) :=
    Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (cap i) (hw i)
  have g : ∑ i, w i * (fee i + 1091 * covered i) =
      (∑ i, w i * fee i) + 1091 * (∑ i, w i * covered i) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [g,hf] at h
  linarith

theorem split (q b t : ℝ) (ht : 0 ≤ t)
    (h : q = (1557/100)*b^2 + t - (32*(3/2)^2*(5/8)*(67/150)*(3/10))*b^2) :
    (477/50)*b^2 ≤ q := by linarith

theorem endpoint (x : ℝ) (_hx : 0 ≤ x) (hy : x ≤ 1) :
    (1-x)*(-180708649267/167577600) + x*(-70663915721/83788800) < -843 := by
  linarith

theorem tilt (a b m v d i : ℝ)
    (_ha : 0 ≤ a) (ha' : a ≤ 1) (hb : m ≤ b) (hm : 0 ≤ m) (hk : m ≤ a-b)
    (hv : 0 ≤ v) (hi : 0 ≤ i) (h : |d-v| ≤ m * v / 100) :
    (99/100)*m*(v+i) ≤
      (86/100*a-b/2)*v+(14/100*a-b/2)*d+b*i := by
  have s := mul_le_mul_of_nonneg_right hk hv
  have t := mul_le_mul_of_nonneg_right hb hi
  have p : |(14/100)*a-b/2| ≤ 1 := abs_le.mpr (by constructor <;> linarith)
  have u := mul_le_mul_of_nonneg_right p (abs_nonneg (d-v))
  rw [← abs_mul] at u
  have y := (abs_le.mp (le_trans u (by rw [one_mul]))).1
  linarith [mul_nonneg hm hi]

end DemicubeStress
#print axioms DemicubeStress.equilibrium
#print axioms DemicubeStress.dual
#print axioms DemicubeStress.split
#print axioms DemicubeStress.endpoint
#print axioms DemicubeStress.tilt
