-- Last congruence steps in the product proof, with arbitrary signed lifts.
namespace Nodes
-- C = sum a_i^3, B = sum a_i^2, A = sum a_i
theorem repeated (t A B C : Int) (first : t+4*A = 0)
    (third : t+12*A+48*B+64*C = 0) (parity : B%2 = A%2) :
    t % 16 = 0 := by omega

theorem simple (q A B C : Int) (odd : q%2 = 1)
    (third : q+12*A+48*B+64*C = (q+4*A)^3) (parity : B%2=A%2) :
    q%16 = 1 ∨ q%16 = 15 := by
  have id : (q+4*A)^3 = q^3+12*q^2*A+48*(q*A^2)+64*A^3 := by grind
  have aa : A^2%2 = A%2 := by
    rw [Int.pow_succ, Int.pow_one, Int.mul_emod]
    rcases (show A%2=0 ∨ A%2=1 by omega) with h|h <;> rw [h] <;> decide
  have qq : q^2%8 = 1 := by
    rw [Int.pow_succ, Int.pow_one, Int.mul_emod]
    rcases (show q%8=1 ∨ q%8=3 ∨ q%8=5 ∨ q%8=7 by omega) with h|h|h|h <;> rw [h] <;> decide
  have lin : (12*q^2*A)%32 = (12*A)%32 := by
    obtain ⟨v,hv⟩ : ∃ v, q^2 = 8*v+1 := ⟨q^2/8,by omega⟩
    rw [hv]
    have : 12*(8*v+1)*A = 32*(3*v*A)+12*A := by grind
    rw [this]
    omega
  have quad : (q*A^2)%2=B%2 := by rw [Int.mul_emod,odd,aa];omega
  have cube : q^3%32=q%32 := by omega
  rw [Int.pow_succ,Int.mul_emod,Int.pow_succ,Int.pow_one,Int.mul_emod q q 32] at cube
  have small : ∀ i : Fin 32, let x : Int := i.val
      x%2=1 → ((x*x)%32*x)%32=x → x%16=1 ∨ x%16=15 := by decide
  have r := small ⟨(q%32).toNat, by omega⟩
  dsimp at r
  rw [Int.toNat_of_nonneg (by omega)] at r
  specialize r (by omega) cube
  omega
#print axioms repeated
#print axioms simple
end Nodes
