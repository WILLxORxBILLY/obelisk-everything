import Std
set_option autoImplicit false
namespace Port

-- Fourier exponents represented in Z/k by canonical residues.
theorem no_mode (k h u : Nat) (hk : 3 ≤ k) (hh : 0 < h) (hb : h < k)
    (first : u = k-1 ∨ u = (h+1)%k)
    (second : u = 1 ∨ u = h-1) : False := by
  by_cases ht : h+1 < k
  · rw [Nat.mod_eq_of_lt ht] at first
    omega
  · have eq : h+1 = k := by omega
    rw [eq,Nat.mod_self] at first
    omega

theorem phases (s t p r : Int)
    (_hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1)
    (hp : p = -1 ∨ p = 1) (hr : r = -1 ∨ r = 1)
    (e : 8*(2-63*s-56*t)=9*(2-70*p-64*r)) :
    s = -1 ∧ t = 1 ∧ p = -1 ∧ r = 1 := by omega

theorem disk (x y : Int) :
    (x+y)^2+(x-y)^2=2*(x^2+y^2) := by grind

theorem tilt (p q s : Int) :
    (7*p+8*q)^2-s^2 = (-7)*(p^2-s^2)+8*(q^2-s^2)+
    56*((p+q)^2) := by grind

theorem star (s t x y z : Int) :
    (s*x+t*y)^2+(s*y-t*x)^2+(s^2+t^2)*z^2 =
    (s^2+t^2)*(x^2+y^2+z^2) := by grind

def possible (t d i : Nat) : Bool :=
    t*d%135 == 0 && t*i%4725 == 0 && t*(d*(d-1)/2-i)%4320 == 0

def survivors : List (Nat × Nat × Nat) :=
  (List.range 255).flatMap fun n =>
    (List.range 12).flatMap fun m =>
      let t := n+1
      let d := m+2
      if t*d%135 == 0 then
        ((List.range (d*(d-1)/2+1)).filter (possible t d)).map fun i => (t,d,i)
      else []

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem onlyTwo : survivors = [(120,9,0),(240,9,0)] := by decide +kernel

theorem triangles (t : Nat) (ht : t=120 ∨ t=240) :
    ¬ 40320 ∣ 84*t := by omega

-- Masses are measured in units of cap 1/225, with arbitrary common scale D.
theorem tail (D rest single : Int) (hs : single ≤ D) (hr : 13*rest ≤ 134*D)
    (hd : 0 < D) : 4000*(single+rest) < 239*225*D := by omega

theorem banks (a b r s : Int) :
    (s+a)*r^2-2*b*r*s+(s-a)*s^2 =
    r*((s+a)*r-b*s)+s*((s-a)*s-b*r) := by grind

theorem repair (n k : Nat) (h : n < 512) (h1 : 256 ≤ k)
    (h2 : k+k ≤ n) : False := by omega

theorem sampled (n a : Int) (hp : a < n) (ha : 0 < a) :
    2*(a*a)-n*n < a*a := by
  have pos : 0 < (n-a)*(n+a) := Int.mul_pos (show 0 < n-a by omega) (show 0 < n+a by omega)
  have h : (n-a)*(n+a)=n*n-a*a := by grind
  omega

theorem transfer (u v w x : Int) :
    (1-u)*(w+u*x)-(1-u*v)*w = -u*((1-v)*w-(1-u)*x) := by grind

#print axioms no_mode
#print axioms phases
#print axioms disk
#print axioms tilt
#print axioms star
#print axioms onlyTwo
#print axioms triangles
#print axioms tail
#print axioms banks
#print axioms repair
#print axioms sampled
#print axioms transfer
end Port
