import Mathlib
namespace Static
theorem price (q z d : ℝ) (h : q+z+d=1) :
    7/50+4*z+118/25*d = 47/50+4*(4/5-q)+18/25*d := by linarith
theorem forcePrice (q z d : ℝ) (h : q+z+d=1) (hd : 0 ≤ d)
    (hi : q ≤ 4/5) (hc : 7/50+4*z+118/25*d ≤ 47/50) :
    q=4/5 ∧ d=0 := by constructor <;> linarith
theorem prefixIdentity (a b x y : ℝ) :
    (a*x+b*y)-(a*y+b*x)=(a-b)*(x-y) := by ring
theorem retained (x y a b : ℝ) :
    ((x+a)*(y+b)+(x-a)*(y-b))/2-
    ((x+a)*(y-b)+(x-a)*(y+b))/2 = 2*a*b := by ring
theorem calibrated (u v : ℝ) :
    25*((254/25)^2*u + (218/25)^2*v) =
    -36*((-254/25)*u+(218/25)*v) + 55372/25*(u+v) := by ring
theorem cliques (a b x y : ℝ) :
    (a+b)*x - (a*x+b*y) = b*(x-y) := by ring
#print axioms price
#print axioms forcePrice
#print axioms prefixIdentity
#print axioms retained
#print axioms calibrated
#print axioms cliques
end Static
