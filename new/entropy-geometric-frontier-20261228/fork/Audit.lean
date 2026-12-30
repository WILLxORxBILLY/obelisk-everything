import ReturnRead

/-! Signed orientation is unnecessary for testing literal compression. -/
set_option autoImplicit false
noncomputable section
namespace ReturnAudit
open Finset
variable {ι : Type*} [Fintype ι]

def row (d q m : ℝ) := 1/2 - (m^2 - 2*m*d + q)/4
def gate (q m : ℝ) := (1-m^2)*(1-q)/4
def center (d q m n : ℝ) :=
  ReturnRead.pair ReturnRead.mean m n - row d q m - row d q n + (1-q+d^2)/2

theorem identity (d q m n : ℝ) : center d q m n = (m-d)*(n-d)/2 := by
  unfold center row
  rw [(ReturnRead.laws ..).2]
  ring

theorem positive_depth (d q m : ℝ) :
    (1-q)*(row d q m - (1-q+d^2)/2) - (gate q m - (1-q)^2/4) =
      (1-q)*d*(m-d)/2 := by
  unfold row gate
  ring

theorem audit (p b : ι → ℝ) (d q : ℝ) :
    (∑ i, ∑ j, p i * p j * gate q (b i) * gate q (b j) * center d q (b i) (b j))
      = (1-q)^2/32 * (∑ i, p i * (1-b i^2) * (b i-d))^2 := by
  let z := fun i => p i * (1-b i^2) * (b i-d)
  calc
    _ = ∑ i, ∑ j, (1-q)^2/32 * (z i*z j) := by
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro j _
      rw [identity]
      unfold z gate
      ring
    _ = _ := by
      simp only [← mul_sum, ← sum_mul]
      rw [show (∑ i, p i * (1-b i^2) * (b i-d))^2 = (∑ i, z i)*(∑ i, z i) by rw [sq]]

#print axioms identity
#print axioms positive_depth
#print axioms audit
end ReturnAudit
