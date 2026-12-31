-- Boolean action of the encoding permutation on four basis bits.
import Std
namespace Wire
abbrev Cell := Bool × Bool × Bool × Bool
def pack : Cell → Cell
  | (u,v,r,s) => (u ^^ r,r,v ^^ s,s)
def unpack : Cell → Cell
  | (a,b,c,d) => (a ^^ b,c ^^ d,b,d)
def label : Cell → Bool
  | (u,v,_,_) => u ^^ v
def loop : Cell → Bool
  | (a,b,c,d) => a ^^ b ^^ c ^^ d
def turn : Cell → Cell
  | (u,v,r,s) => (!u,v,r,s)
def gauge : Cell → Cell → Cell
  | (w,x,y,z),(a,b,c,d) => (a ^^ w ^^ x,b ^^ x ^^ y,c ^^ y ^^ z,d ^^ z ^^ w)

theorem undo : ∀ s, unpack (pack s) = s ∧ pack (unpack s) = s := by simp only [Prod.forall] ; decide
theorem intertwine : ∀ s, loop (pack s) = label s ∧ pack (turn s) = turn (pack s) := by simp only [Prod.forall] ; decide
theorem reverse : ∀ s, loop (turn s) = !loop s := by simp only [Prod.forall] ; decide
theorem commutes : ∀ g s, loop (gauge g s) = loop s ∧
    turn (gauge g s) = gauge g (turn s) := by simp only [Prod.forall] ; decide
theorem orbit : ∀ a b, loop a = loop b ↔ ∃ g, gauge g a = b := by simp only [Prod.forall, Prod.exists] ; decide
#print axioms undo
#print axioms intertwine
#print axioms reverse
#print axioms commutes
#print axioms orbit
end Wire

namespace Wire
-- Homogeneous POVM discriminant. Radius and effect denominators may differ.
theorem effectGap (d c r z x w : Int) :
    (d^2-z^2)*((d*c+r*x)^2-z^2*w^2)-((d^2-z^2)*c+d*r*x)^2 =
    z^2*((d^2-r^2-z^2)*x^2+(d^2-z^2)*(c^2-x^2-w^2)) := by grind
theorem effectBound (d c r z x w : Int)
    (spin : r^2+z^2 ≤ d^2) (ball : x^2+w^2 ≤ c^2) :
    ((d^2-z^2)*c+d*r*x)^2 ≤ (d^2-z^2)*((d*c+r*x)^2-z^2*w^2) := by
  have nn (i : Int) : 0 ≤ i^2 := by
    rw [Int.pow_succ,Int.pow_one]
    rcases Int.le_total 0 i with h|h
    · exact Int.mul_nonneg h h
    · have e := Int.mul_nonneg (show 0 ≤ -i by omega) (show 0 ≤ -i by omega)
      rw [show i*i = -i * -i by grind]
      exact e
  have hr := nn r
  have gap : 0 ≤ (d^2-z^2)*((d*c+r*x)^2-z^2*w^2)-((d^2-z^2)*c+d*r*x)^2 := by
    rw [effectGap]
    exact Int.mul_nonneg (nn z) (Int.add_nonneg
      (Int.mul_nonneg (by omega) (nn x))
      (Int.mul_nonneg (by omega) (by omega)))
  omega
#print axioms effectGap
#print axioms effectBound
end Wire
