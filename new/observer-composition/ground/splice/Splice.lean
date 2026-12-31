import Std
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace Splice

structure Mass where
  x00 : Nat
  x01 : Nat
  x02 : Nat
  x03 : Nat
  x04 : Nat
  x05 : Nat
  x11 : Nat
  x12 : Nat
  x13 : Nat
  x14 : Nat
  x15 : Nat
  x22 : Nat
  x23 : Nat
  x24 : Nat
  x25 : Nat
  x33 : Nat
  x34 : Nat
  x35 : Nat
  x44 : Nat
  x45 : Nat
  x55 : Nat

def obs0 (m : Mass) : Int := m.x00 + m.x01 + m.x02 + m.x03 + m.x04 + m.x05
def obs1 (m : Mass) : Int := m.x11 + m.x12 + m.x13 + m.x14 + m.x15
def obs2 (m : Mass) : Int := m.x22 + m.x23 + m.x24 + m.x25
def obs3 (m : Mass) : Int := m.x33 + m.x34 + m.x35
def obs4 (m : Mass) : Int := m.x44 + m.x45
def obs5 (m : Mass) : Int := m.x55
def obs6 (m : Mass) : Int := m.x00
def obs7 (m : Mass) : Int := m.x01 + m.x11
def obs8 (m : Mass) : Int := m.x02 + m.x12 + m.x22
def obs9 (m : Mass) : Int := m.x03 + m.x13 + m.x23 + m.x33
def obs10 (m : Mass) : Int := m.x04 + m.x14 + m.x24 + m.x34 + m.x44
def obs11 (m : Mass) : Int := 2*m.x00 + m.x01
def obs12 (m : Mass) : Int := 4*m.x00 + 3*m.x01 + m.x02 + 2*m.x11 + m.x12
def obs13 (m : Mass) : Int := 4*m.x00 + 4*m.x01 + 3*m.x02 + m.x03 + 4*m.x11 + 3*m.x12 + m.x13 + 2*m.x22 + m.x23
def obs14 (m : Mass) : Int := 6*m.x00 + 3*m.x01 + m.x02 + 2*m.x11
def obs15 (m : Mass) : Int := 14*m.x00 + 10*m.x01 + 5*m.x02 + m.x03 + 8*m.x11 + 3*m.x12 + m.x13 + 2*m.x22
def obs16 (m : Mass) : Int := 18*m.x00 + 12*m.x01 + 4*m.x02 + m.x03 + 6*m.x11 + 3*m.x12
def obs17 (m : Mass) : Int := 48*m.x00 + 37*m.x01 + 19*m.x02 + 7*m.x03 + m.x04 + 26*m.x11 + 16*m.x12 + 4*m.x13 + m.x14 + 6*m.x22 + 3*m.x23
def obs18 (m : Mass) : Int := 62*m.x00 + 56*m.x01 + 41*m.x02 + 22*m.x03 + 7*m.x04 + m.x05 + 50*m.x11 + 38*m.x12 + 19*m.x13 + 7*m.x14 + m.x15 + 26*m.x22 + 16*m.x23 + 4*m.x24 + m.x25 + 6*m.x33 + 3*m.x34
def obs19 (m : Mass) : Int := 60*m.x00 + 40*m.x01 + 20*m.x02 + 5*m.x03 + m.x04 + 30*m.x11 + 10*m.x12 + 4*m.x13 + 6*m.x22
def obs20 (m : Mass) : Int := 170*m.x00 + 130*m.x01 + 79*m.x02 + 31*m.x03 + 9*m.x04 + m.x05 + 106*m.x11 + 55*m.x12 + 27*m.x13 + 5*m.x14 + m.x15 + 38*m.x22 + 10*m.x23 + 4*m.x24 + 6*m.x33
def neg (m : Mass) : Int := m.x02 + m.x03 + m.x11 + m.x15 + m.x24 + m.x33 + m.x34 + m.x45
def total (m : Mass) : Int := m.x00 + m.x01 + m.x02 + m.x03 + m.x04 + m.x05 + m.x11 + m.x12 + m.x13 + m.x14 + m.x15 + m.x22 + m.x23 + m.x24 + m.x25 + m.x33 + m.x34 + m.x35 + m.x44 + m.x45 + m.x55

theorem dual (m : Mass) :
    3 * neg m + 57 * obs11 m = -2*(obs0 m) + (obs1 m) - 2*(obs2 m) + 3*(obs4 m) + 10*(obs6 m) + 4*(obs7 m) - 8*(obs8 m) - 9*(obs9 m) - 3*(obs10 m) - 24*(obs12 m) + 15*(obs13 m) - 9*(obs14 m) - 9*(obs15 m) + 33*(obs16 m) - 12*(obs17 m) + 2*(obs18 m) + 3*(obs19 m) := by
  simp only [neg, obs0, obs1, obs2, obs4, obs6, obs7, obs8, obs9, obs10, obs11, obs12, obs13, obs14, obs15, obs16, obs17, obs18, obs19]
  omega

theorem threshold (a b : Mass)
    (e0 : obs0 a = obs0 b)
    (e1 : obs1 a = obs1 b)
    (e2 : obs2 a = obs2 b)
    (e4 : obs4 a = obs4 b)
    (e6 : obs6 a = obs6 b)
    (e7 : obs7 a = obs7 b)
    (e8 : obs8 a = obs8 b)
    (e9 : obs9 a = obs9 b)
    (e10 : obs10 a = obs10 b)
    (e12 : obs12 a = obs12 b)
    (e13 : obs13 a = obs13 b)
    (e14 : obs14 a = obs14 b)
    (e15 : obs15 a = obs15 b)
    (e16 : obs16 a = obs16 b)
    (e17 : obs17 a = obs17 b)
    (e18 : obs18 a = obs18 b)
    (e19 : obs19 a = obs19 b)
    (larger : obs11 a < obs11 b) :
    19 * (obs11 b - obs11 a) ≤ total a ∧ 19 ≤ total a := by
  have u := dual a
  have v := dual b
  rw [e0, e1, e2, e4, e6, e7, e8, e9, e10, e12, e13, e14, e15, e16, e17, e18, e19] at u
  have p : 0 ≤ neg b := by unfold neg; omega
  have q : neg a ≤ total a := by unfold neg total; omega
  omega

theorem strictExclusion (gap base rest : Rat)
    (least : gap < base) (nn : 0 ≤ rest) (agree : gap = base + rest) : False := by
  grind

theorem residual (gap base rest : Rat) (eq : gap = base) :
    gap = base + rest ↔ rest = 0 := by
  grind

theorem sixRails (l h : Nat) (small : l < 8) :
    let y := 1 + 2*h
    (2*l)/2 + 8*(y/2) = l + 8*h ∧ y%2 = 1 ∧ (2*l+1)/2 = l ∧ 2*l+1 < 16 := by
  dsimp
  omega

#print axioms dual
#print axioms threshold
#print axioms strictExclusion
#print axioms residual
#print axioms sixRails
end Splice
