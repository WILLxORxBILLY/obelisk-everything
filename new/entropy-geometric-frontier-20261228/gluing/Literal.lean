import Return
set_option autoImplicit false
namespace Literal
def poly (M d B t x : ℝ) : ℝ := (x-t)*(x^2-M)-B*(x-d)

theorem characteristic (M d b t x : ℝ) :
    (x-d)*((x+d)*(x-t)-b^2)-(M-d^2)*(x-t)=poly M d (b^2) t x := by
  unfold poly
  ring

theorem edge (M d u t : ℝ) :
    poly M d ((1-M)*u) t 1=(1-M)*(1-u*(1-d)-t) ∧
    poly M d ((1-M)*u) t (-1)=(1-M)*(-1+u*(1+d)-t) := by
  unfold poly
  constructor <;> ring

theorem fourth (M a U V B : ℝ) (h : B*V = U*(M-a)) (g : U=1-M) :
    M^2+B*V=M-U*a := by rw [h,g]; ring

theorem reflection (M d B t z : ℝ) :
    poly M d B t z + poly M d B t (-z) = 2*(B*d-t*(z^2-M)) := by
  unfold poly
  ring

theorem location (u d : ℝ) (hu : 0 < u) (h : u < 1) (p : 0 < d) :
    -1+u*(1+d)<d*u ∧ 0<d*u ∧ d*u<1-u*(1-d) := by
  refine ⟨?_,mul_pos p hu,?_⟩ <;> linarith

theorem power : ((1+(6:ℚ)/7)/(1-6/7))^2=169 := by norm_num

theorem counted : let d : ℚ := 6/7
                  let a := d^2+3/4165
                  let e := (a-d^2)/(5/21)
                  e=9/2975 ∧ -1+(1-e)*(1+d)=17733/20825 := by
  norm_num

theorem perturb (p q r s : ℝ) :
    (p*s-q*r)^2+(p*r+q*s)^2=(p^2+q^2)*(r^2+s^2) := by ring

#print axioms characteristic
#print axioms edge
#print axioms fourth
#print axioms reflection
#print axioms location
#print axioms power
#print axioms counted
#print axioms perturb
end Literal
