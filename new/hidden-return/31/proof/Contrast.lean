import Std
set_option autoImplicit false
namespace Return31

-- Normalizations and dimensions.
theorem orthogonal : 35*35-120=1105 := by decide
theorem orbitCount : 3*92+6*10+3*19+3=396 := by decide
theorem cutBound (n : Nat) (h : 1105 ≤ n*50) : 23 ≤ n := by omega
theorem lastWord : 22*50=1100 ∧ 23*50≥1105 := by decide
theorem projectionUnit : (768+16*120=2688 ∧ 168*16=2688) := by decide
theorem targetTrace : 14592*15*1960=171*128*7*2800 := by decide
theorem synthesis : 115*24<400*7 ∧ 7*2800^2<62380800 := by decide
theorem safePad : 45*280<13000 := by decide
theorem filterGain : 171*7*2240=171*1960*8 := by decide
-- Signed combinations. Public scores are +,+,-.
theorem productScore (p q r s t u : Int) :
    p*s+p*t-p*u+q*s+q*t-q*u-r*s-r*t+r*u = (p+q-r)*(s+t-u) := by
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub]
  omega
theorem cancelOffset (k x y : Int) :
    k*(15*x+y)-k*y=15*k*x := by
  simp only [Int.mul_add, Int.mul_comm, Int.mul_left_comm]
  omega
-- The Neumann and error budgets after clearing denominators.
theorem mesh : 396*(2*25*(2^28)+25^2+2^27)*12000 < (2^28)^2 := by decide
theorem inverse : 120*1000 < 150*(1000-11) := by decide
theorem residual : 160*40000 +20*12000 < 12000*40000/50 := by decide
theorem latent : 1850*50+163<45^2*50 := by decide

-- Elimination in the first effect bound, all probabilities in common units.
theorem firstBound (a b d n : Int) (hn : 0<n) (ha : a≤n) (hb : 0≤b)
    (h : 2*(a+7*b+27*d) ≤ 35*n) :
    100*(12*a - 21*b + 9*d) ≤ 9*196*n := by omega

-- If the contrast is 1/15 twice then p>=100/135. The constant 11
-- in the preparation inequality is weakened from two independent rays.
theorem obstruction (n p e : Int) (hn : 0<n) (hit : 100*n≤135*p)
    (write : 385*e+p≤n) (pair : 2976*n≤16220*225*e) : False := by omega

def margin (t u : Nat) : Prop :=
  225*171*(14*u+9170000) ≤ 223*t*(171*u-2240)
instance (t u : Nat) : Decidable (margin t u) := by unfold margin; infer_instance
theorem weak : margin 3200 3200 := by decide
theorem earlyStrong : margin 15 20000000 := by decide
theorem lateStrong : margin 6000000 15 := by decide
theorem marginFails : ¬ margin 15 15 := by decide
theorem xorSign (a b c d : Bool) :
    (a ^^ b) ^^ (c ^^ d) = (a ^^ c) ^^ (b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide
end Return31
open Return31
#print axioms orthogonal
#print axioms orbitCount
#print axioms cutBound
#print axioms lastWord
#print axioms projectionUnit
#print axioms targetTrace
#print axioms synthesis
#print axioms safePad
#print axioms filterGain
#print axioms productScore
#print axioms cancelOffset
#print axioms mesh
#print axioms inverse
#print axioms residual
#print axioms latent
#print axioms firstBound
#print axioms obstruction
#print axioms weak
#print axioms earlyStrong
#print axioms lateStrong
#print axioms marginFails
#print axioms xorSign
