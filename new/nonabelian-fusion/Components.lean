import Std
set_option autoImplicit false

/- Integer coordinates of the five label effects, with arbitrary total n.
   The equalities apply entrywise after clearing denominators in a rational chart.
   Operator positivity and the geometric input are paper arguments. -/
namespace Fusion

theorem eliminate (n a b c d t x y z : Int)
    (total : a+b+c+d+t = n) (hx : c+d+t = x) (hy : b+d+t = y)
    (hz : b+c+t = z) :
    2*a = 2*n-x-y-z+t ∧ 2*b = y+z-x-t ∧
    2*c = x+z-y-t ∧ 2*d = x+y-z-t := by omega

theorem assemble (n a b c d t x y z : Int)
    (ha : 2*a = 2*n-x-y-z+t) (hb : 2*b = y+z-x-t)
    (hc : 2*c = x+z-y-t) (hd : 2*d = x+y-z-t) :
    a+b+c+d+t = n ∧ c+d+t = x ∧ b+d+t = y ∧ b+c+t = z := by omega

theorem positiveSlots (n a b c d t x y z : Int)
    (total : a+b+c+d+t = n) (hx : c+d+t = x) (hy : b+d+t = y)
    (hz : b+c+t = z) :
    (0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ 0 ≤ t) ↔
    (0 ≤ t ∧ x+y+z-2*n ≤ t ∧ t ≤ y+z-x ∧ t ≤ x+z-y ∧ t ≤ x+y-z) := by
  omega

theorem trivialGrade {G : Type} (mul : G → G → G) (one g : G)
    (h₀ : mul g g = one) (h₁ : mul g g = g) : g = one := h₁.symm.trans h₀

def support : Fin 5 → Bool × Bool × Bool
  | 0 => (false,false,false)
  | 1 => (false,true,true)
  | 2 => (true,false,true)
  | 3 => (true,true,false)
  | 4 => (true,true,true)

def xy (i : Fin 5) := ((support i).1, (support i).2.1)
def xz (i : Fin 5) := ((support i).1, (support i).2.2)

theorem futureSeparates : ∀ i j : Fin 5, xy i = xy j → xz i = xz j → i = j := by decide

theorem repairNecessary {R : Type} (tag : Fin 5 → R)
    (stable : ∀ i j, xy i = xy j → tag i = tag j → xz i = xz j) :
    tag 3 ≠ tag 4 := by
  intro h
  have bad := stable 3 4 rfl h
  exact (by decide : xz 3 ≠ xz 4) bad

theorem repairSufficient : ∀ i j : Fin 5, xy i = xy j →
    decide (i = 4) = decide (j = 4) → i = j := by decide

/-- Conjugate norm step for the squared leakage cutoff once the integral
    norm is supplied. No assumption about the distribution of digit lifts. -/
theorem precision (N m : Nat) (small : m < 5^N) (vanish : 5^N ∣ m) : m = 0 := by
  apply Classical.byContradiction
  intro h
  exact Nat.not_le.mpr small (Nat.le_of_dvd (Nat.pos_of_ne_zero h) vanish)

#print axioms eliminate
#print axioms assemble
#print axioms positiveSlots
#print axioms trivialGrade
#print axioms futureSeparates
#print axioms repairNecessary
#print axioms repairSufficient
#print axioms precision
end Fusion
