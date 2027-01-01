import Mathlib
namespace BealPrice
theorem stable (b u d : ℝ) (hb : 0 ≤ b) (hu : 0 ≤ u)
    (hd : b + 2*u^2 ≤ d) (hp : d ≤ 1/2) :
    (b + 2*u)^2 ≤ 2*d := by
  have hz : 2*u ≤ 1 := by nlinarith
  have ha : b + 2*u ≤ 1 := by nlinarith [sq_nonneg (2*u-1)]
  nlinarith [mul_nonneg hb (show 0 ≤ 2-b-4*u by linarith)]

theorem centered (a b f g : ℝ) :
    (a*b - f*g) = (a-f)*(b-g)+(a-f)*g+f*(b-g) := by ring

theorem twoSlots (a b c d : ℝ) :
    (a^2+b^2)*(c^2+d^2)+(a*c+b*d)^2-2*(a^2*c^2+b^2*d^2)
      = (a*d+b*c)^2 := by ring

theorem debit (x y z c : ℝ) (hc : c ≤ 1) (hx : 28/100*c ≤ x)
    (hy : y ≤ 68/25*(1+c)) (hz : z ≤ 47/200) :
    -(2*68/25) < x-y-z := by linarith

theorem collision (Q D C : ℝ) :
    Q*D + (1-Q)*C - C = Q*(D-C) := by ring

theorem exchange (p q : ℝ) (h : q+3 < p) :
    (p-3)^2+(q+3)^2 < p^2+q^2 := by nlinarith

theorem carry (L n s : ℕ) (hn : n ≤ L+1) (hs : s ≤ 2*n)
    (hm : s%3 = (2*L)%3) : s ≤ 2*L := by omega

theorem modObstacle (n d b r : ℕ) (hd : 1 < d)
    (he : n*b = d*r+1) (hb : b%d = 0) : False := by
  have a : d ∣ n*b := dvd_mul_of_dvd_right (Nat.dvd_of_mod_eq_zero hb) n
  rw [he, Nat.dvd_add_right (dvd_mul_right d r)] at a
  have : d ≤ 1 := Nat.le_of_dvd (by decide : 0 < 1) a
  omega

#print axioms stable
#print axioms centered
#print axioms twoSlots
#print axioms debit
#print axioms collision
#print axioms exchange
#print axioms carry
#print axioms modObstacle
end BealPrice
