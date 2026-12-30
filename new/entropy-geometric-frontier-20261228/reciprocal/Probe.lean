import Feedback
set_option autoImplicit false
namespace Probe
open ReturnRead Service
def report (past hit ok : Bool) := xor ok (past && xor hit ok)
def seen (past hit x y z : Bool) :=
  report past hit (hit && out (choice x y z) z (choice x y z) z true true)

/-- Wire the diagonal December return after the actual dispatch decision. -/
theorem wire : ∀ past hit x y z : Bool,
    seen past hit x y z = (hit && (past || accepts x y z)) := by decide +kernel

/-- No affine expression in the existing three status bits and 1. -/
theorem nonlinear : ∀ d i j k : Bool,
    ∃ a b c : Bool, (c = true → b = true) ∧
      report a b c ≠ xor d (xor (a && i) (xor (b && j) (c && k))) := by decide +kernel

def bit (x : Bool) : ℕ := if x then 1 else 0
/-- With miss, blocked, served as columns, each row is a Boolean triple.
The ideal equality, nonuniform perfect control and idle control leave one test. -/
theorem unique : ∀ a b c d e f : Bool,
    293*bit a + bit c = 293*bit d + bit f →
    bit a < bit c → bit b < bit e →
    (a,b,c,d,e,f) = (false,false,true,false,true,true) := by decide +kernel

theorem cell (a k z : ℝ) : (1-a-k+z)*z-(k-z)*(a-z)=z-a*k := by ring

theorem contrast {a : ℝ} (ha : 0 < a) (hu : a < 1) (k z : ℝ) :
    z/a - (k-z)/(1-a) = (z-a*k)/(a*(1-a)) := by
  have h := (sub_pos.mpr hu).ne'
  field_simp
  ring

/-- Variance explained by disclosing the previous bit. Signed convention. -/
theorem explained (a k z : ℝ) :
    (1-a)*(a-2*z)^2+a*(1-a-2*(k-z))^2 -
      a*(1-a)*(1-2*k)^2 = 4*(z-a*k)^2 := by ring

/-- Sharp leakage on the fair packet for a prescribed number of bad active
atoms at equal name masses. h is private multiplicity per raw word. -/
theorem packet {h : ℝ} (pos : 0 < h) (bad : ℝ) :
    1/294*(1/294)*(1-1/294)*(1/588)*(bad/(512*h)) =
    293*bad/(1024*294^4*h) := by
  field_simp
  ring

/-- Direct dyadic reporting cannot add a second factor of seven. -/
theorem seven (n : ℕ) : ¬ 49 ∣ (2^23*(2^24-1))*(2^n) := by
  have co : Nat.Coprime 49 (2^n) := Nat.Coprime.pow_right _ (by decide)
  intro h
  have z := co.dvd_of_dvd_mul_right h
  exact (by decide : ¬49 ∣ 2^23*(2^24-1)) z

#print axioms wire
#print axioms nonlinear
#print axioms unique
#print axioms cell
#print axioms contrast
#print axioms explained
#print axioms packet
#print axioms seven
end Probe
