import Single

/-! Vanishing under translations by an input and its phase partner
leaves the response on the complementary direction. -/
namespace Forcing.Reconstruction.Copies
noncomputable section
open Pooling

private theorem kernel_identity (p q x y : ℝ) (z v : V) :
    2*(dot z v * dot (obs p q x y z) v +
      dot (K z) v * dot (obs p q x y (K z)) v) =
    n z * score (obs p q x y) v + score (obs p q x y) z * n v -
      (p+q)*transition (antipode z) v := by
  simp only [score,n,obs,dot,K,antipode,transition]
  ring

theorem kernel_formula (p q x y : ℝ) (z v : V) (zero : score (obs p q x y) z = 0)
    (b : dot (obs p q x y z) v = 0) (c : dot (obs p q x y (K z)) v = 0) :
    n z * score (obs p q x y) v = (p+q)*transition (antipode z) v := by
  have eq := kernel_identity p q x y z v
  rw [zero,b,c,mul_zero,mul_zero,add_zero,mul_zero,zero_mul,add_zero] at eq
  exact sub_eq_zero.mp eq.symm

theorem translated (z v : V) :
    transition (antipode z) (plus v z) = transition (antipode z) v := by
  simp only [transition,antipode,K,dot,plus]; ring

theorem anticomp (z v : V) :
    transition (antipode z) v + transition (antipode z) (antipode v) = n z * n v := by
  simp only [transition,antipode,K,dot,n]; ring

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.kernel_formula
#print axioms Forcing.Reconstruction.Copies.translated
#print axioms Forcing.Reconstruction.Copies.anticomp
