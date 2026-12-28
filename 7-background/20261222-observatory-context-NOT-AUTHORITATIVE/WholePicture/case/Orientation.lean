import ObeliskV6.Analysis.Games.CubicEntropy

/- The orientation of a nonnegative two by two table with both row and column
   totals M. The flow is supplied. The determinant is that of the payoff
   table, independently of the comparison form in the cone construction. -/
namespace WholePicture
open ObeliskV6.Analysis.Games ObeliskV6.Analysis.Information.Shannon
noncomputable section

def orient (a b M : ℝ) := (a-b)/M

theorem margins {a b c d M : ℝ}
    (r1 : a+b=M) (r2 : c+d=M) (c1 : a+c=M) :
    c=b ∧ d=a := by constructor <;> linarith

theorem dictionary {a b M : ℝ} (h : 0 < M) (row : a+b=M) :
    orient a b M = 1 - 2 * (b/M) ∧
    a-b-b+a = 2*M*orient a b M ∧
    a*a-b*b = M^2*orient a b M ∧
    orient b a M = -orient a b M := by
  have nz : M ≠ 0 := ne_of_gt h
  unfold orient
  refine ⟨?_, ?_, ?_, ?_⟩
  · field_simp
    linarith
  · field_simp
    ring
  · rw [←row] at *
    field_simp
    ring
  · ring

theorem flow {a b M : ℝ} (h : 0 < M)
    (s : ℝ → ℝ) (t : ℝ) (h0 : 0 < s t) (h1 : s t < 1)
    (hf : HasDerivAt s (s t * (1-s t) *
      ((b-a) + (a-b-b+a)*s t)) t) :
    HasDerivAt (fun u => relEnt (twoLaw (1/2)) (twoLaw (s u)))
      (2*M*orient a b M*(s t-1/2)^2) t := by
  have hcoef : 2*M*orient a b M = a-b-b+a := by
    unfold orient
    have nz : M ≠ 0 := ne_of_gt h
    field_simp
    ring
  rw [hcoef]
  exact kl_rate (1/2) (b-a) (a-b-b+a) (by norm_num) (by norm_num) (by ring) s t h0 h1 hf

theorem product_flat {u v x y M : ℝ} (h : 0 < M)
    (r1 : u*x+u*y=M) (r2 : v*x+v*y=M) (c1 : u*x+v*x=M) :
    orient (u*x) (u*y) M = 0 := by
  obtain ⟨hb,ha⟩ := margins r1 r2 c1
  have hd : u*x*(v*y) - u*y*(v*x) = 0 := by ring
  rw [hb,ha] at hd
  have hx := (dictionary h r1).2.2.1
  rw [hd] at hx
  exact (mul_eq_zero.mp hx.symm).resolve_left (by positivity)

end
#print axioms margins
#print axioms dictionary
#print axioms flow
#print axioms product_flat
end WholePicture
