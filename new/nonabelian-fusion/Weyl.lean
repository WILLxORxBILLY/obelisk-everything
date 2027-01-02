import Indicial
/- Normal symbols of the two BPZ brackets. a = 1/(zᵢ-zⱼ), u,v
are inverse distances from i and j to the same spectator. p,q,t
are the respective ordinary derivative variables. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1500000
namespace Weyl
variable {K : Type} [Field K] [CharZero K]
def h : K := -1/5
def k : K := 5/2
def P (a p q : K) := k*p^2-a*q-h*a^2
def Q (a p q : K) := k*q^2+a*p-h*a^2
def R (a p q : K) := (-a*p+h*a^2)*q+h*(-a^2*p+2*h*a^3)

-- Pair derivatives with respect to zᵢ. A zⱼ derivative has the opposite sign.
def Pi (a q : K) := a^2*q+2*h*a^3
def Pii (a q : K) := -2*a^3*q-6*h*a^4
def Qi (a p : K) := -a^2*p+2*h*a^3
def Qii (a p : K) := 2*a^3*p-6*h*a^4
def Ri (a p q : K) := (a^2*p-2*h*a^3)*q+h*(2*a^3*p-6*h*a^4)
def Rii (a p q : K) := (-2*a^3*p+6*h*a^4)*q+h*(-6*a^4*p+24*h*a^5)
def pair2 (a p q : K) :=
  (5*p+a)*Qi a p + k*Qii a p - (a-5*q)*Pi a q - k*Pii a q
def pair3 (a p q : K) :=
  (5*p+a)*Ri a p q + k*Rii a p q - (a*p-2*h*a^2-a*q)*Pi a q - a*Pii a q

-- A single spectator. U u t belongs to Dᵢ, U v t to Dⱼ, W v q t to Hⱼ.
def U (u t : K) := -u*t-h*u^2
def W (v q t : K) := -U v t*q+h*(-v^2*t-2*h*v^3)
def Ui (u t : K) := u^2*t+2*h*u^3
def Wj (v q t : K) := -Ui v t*q+h*(2*v^3*t+6*h*v^4)
def site2 (a u v t : K) := (u-a)*Ui v t - (v+a)*Ui u t
def site3 (a q u v t : K) :=
  (u-a)*Wj v q t + (a*q+h*a^2+v*q-h*v^2)*Ui u t - U v t*Pi a q

theorem pair (a p q : K) :
    pair2 a p q = -2*a^2*(P a p q - Q a p q) ∧
    pair3 a p q = 3*a^2*R a p q + 2*a^2*(q*P a p q - Pi a q)
      - 4/5*a^3*P a p q + 6/5*a^3*Q a p q := by
  simp only [pair2,pair3,P,Q,R,Pi,Pii,Qi,Qii,Ri,Rii,h,k]
  constructor <;> ring

omit [CharZero K] in
theorem distance (x y z : K) (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z) :
    (x-y)⁻¹*((y-z)⁻¹-(x-z)⁻¹) = (x-z)⁻¹*(y-z)⁻¹ := by
  have e := sub_ne_zero.mpr xy
  have f := sub_ne_zero.mpr xz
  have g := sub_ne_zero.mpr yz
  field_simp
  ring

theorem spectator (a q u v t : K) (d : a*(v-u) = u*v) :
    site2 a u v t = -2*a^2*(U u t - U v t) ∧
    site3 a q u v t = 3*a^2*W v q t + 2*a^2*(q*U u t)
      - 4/5*a^3*U u t + 6/5*a^3*U v t := by
  simp only [site2,site3,Wj,W,Ui,U,Pi,h]
  constructor
  · linear_combination ((10*a*t-2*a*u-2*a*v+5*t*u-5*t*v-2*u^2+2*v^2)/5)*d
  · linear_combination ((20*a^2*t-4*a^2*u-4*a^2*v-50*a*q*t+10*a*q*u+10*a*q*v+
      5*a*t*u-15*a*t*v-2*a*u^2+2*a*u*v+6*a*v^2-25*q*t*u+25*q*t*v+
      10*q*u^2-10*q*v^2-5*t*u*v+10*t*v^2+2*u^2*v-6*v^3)/25)*d

variable {I : Type} [Fintype I]
theorem brackets (a p q : K) (u v t : I → K) (d : ∀ i, a*(v i-u i) = u i*v i) :
    let di := P a p q + ∑ i, U (u i) (t i)
    let dj := Q a p q + ∑ i, U (v i) (t i)
    let hj := R a p q + ∑ i, W (v i) q (t i)
    pair2 a p q + (∑ i, site2 a (u i) (v i) (t i)) = -2*a^2*(di-dj) ∧
    pair3 a p q + (∑ i, site3 a q (u i) (v i) (t i)) =
      3*a^2*hj + 2*a^2*(q*di-Pi a q) - 4/5*a^3*di + 6/5*a^3*dj := by
  have e := fun i => spectator a q (u i) (v i) (t i) (d i)
  simp only [(pair a p q).1,(pair a p q).2,fun i => (e i).1,fun i => (e i).2,
    Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum]
  constructor <;> ring

-- The two mixed product terms include the derivative at the common origin.
omit [CharZero K] in
theorem scaled (x y b c : K) (hx : x ≠ 0) (hy : y ≠ 0) (hxy : x ≠ y) :
    let a := (x-y)⁻¹
    x^2*y^2*(-2*a^2*(b-c)) - x^2*2*y*(a-x⁻¹)*c - y^2*2*x*(a+y⁻¹)*b =
      (-2*(x/y)/(1-x/y)^2)*(x^2*b-y^2*c) := by
  dsimp
  have e := sub_ne_zero.mpr hxy
  have f : 1-x/y = -(x-y)/y := by field_simp; ring
  rw [f]
  field_simp
  ring

#print axioms scaled
#print axioms pair
#print axioms distance
#print axioms spectator
#print axioms brackets
end Weyl
