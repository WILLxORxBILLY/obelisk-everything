import Std
set_option autoImplicit false
namespace Contact

theorem project (a d f y : Int) :
    a*(1+3*y+y*y)-y*(3*a+d+f) = (a-y*d)+y*(a*y-f) := by grind
theorem slope (a d f t : Int) (h : a*a-d*f=1) :
    a*(a+d*t)-d*(f+a*t)=1 ∧ a*(f+a*t)-f*(a+d*t)=t := by
  have ht := congrArg (fun x : Int => x*t) h
  constructor <;> grind
theorem limitBA (y : Int) :
    (1+y)+y*(1+2*y)=1+2*y+2*y*y ∧ y*(1+y)+(1+2*y)=1+3*y+y*y := by
  constructor <;> grind
theorem limitAB (y : Int) :
    (2+y)+y*(1+y)=2+2*y+y*y ∧ y*(2+y)+(1+y)=1+3*y+y*y := by
  constructor <;> grind

theorem minor (x p q a u v : Int) :
    x*v*(16*x*p-(9*x-a)*q) =
    16*x*x*(p*v-q*u)+q*x*(16*x*u-(9*x-a)*v) := by grind

theorem scalarGap (a b u v : Int) :
    (a+u*b)*(1-u)-a*(1-u*v) = -u*(a*(1-v)-b*(1-u)) := by grind

theorem integerSmall (n : Int) (h : -1 < n) (k : n < 1) : n = 0 := by omega

def Q (n j : Int) := n*n-3*n*j+j*j
def scaled (n j t : Int) :=
  Q n j*(1-t)*(1-t)+(2*n-3*j)*t*(1-t)+t*(1+t)
theorem discount (n j t : Int) :
    scaled n j t - t*scaled (n+1) j t = Q n j*(1-t)*(1-t)*(1-t) := by
  unfold scaled Q; grind
theorem translation (n j l : Int) :
    Q (n+1) (j+l) = Q n j + (2-3*l)*n + (2*l-3)*j + (1-3*l+l*l) := by
  unfold Q; grind
theorem nonSquare (a b : Int) : 2*(a*b) ≠ -3 := by
  omega

theorem signStable (q t : Int) (h : 1 < t) (ne : q ≠ 0) :
    (0 < 2*t*q + (t-1)) ↔ 0 < q := by
  by_cases p : 0 < q
  · have g := Int.mul_nonneg (show 0 ≤ 2*t by omega) (show 0 ≤ q by omega)
    omega
  · have g := Int.mul_nonneg (show 0 ≤ 2*t by omega) (show 0 ≤ -q-1 by omega)
    have e : 2*t*(-q-1) = -(2*t*q)-2*t := by grind
    omega

theorem telescope (p q w v b : Int) :
    p*(w-b*v) - (p*w-b*q*v) = b*(q-p)*v := by grind

#print axioms project
#print axioms slope
#print axioms limitBA
#print axioms limitAB
#print axioms minor
#print axioms scalarGap
#print axioms integerSmall
#print axioms discount
#print axioms translation
#print axioms nonSquare
#print axioms signStable
#print axioms telescope
end Contact
