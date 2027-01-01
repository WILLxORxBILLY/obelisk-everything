import Mathlib
namespace Roots

theorem spread (P Q A B : ℝ) (he : P*Q=A*B) :
    P^2*(A^2+B^2-P^2-Q^2)=(A^2-P^2)*(P^2-B^2) := by
  linear_combination -(P*Q+A*B) * he

theorem endSign (P Q M : ℝ) (h : P+Q=2*M) :
    3*P^4-4*M*P^3+(P*Q)^2=P^2*(P-Q)^2 := by
  linear_combination 2*P^3 * h

theorem loss (m z : ℝ) (h : 3*z ≤ 4*m) :
    2*m-4*(z-m) ≥ 2*m/3 := by linarith

theorem paired (M u P Q : ℝ) :
    14/100*M^2 + 86/100*((2*(M+u)^2-P^2+2*(M-u)^2-Q^2)/2-M^2)
    = M^2+172/100*u^2-43/100*(P^2+Q^2) := by ring

theorem splitEdge (t : ℝ) :
    ((1+2*((1-t^2)/(1+t^2)))^2-9)/200 + ((1+4*t/(1+t^2))^2-1)/100
    = t*(2+t+2*t^2-t^3)/(25*(1+t^2)^2) := by
  have h : 0 < 1+t^2 := by positivity
  field_simp
  ring
#print axioms spread
#print axioms endSign
#print axioms loss
#print axioms paired
#print axioms splitEdge
end Roots
