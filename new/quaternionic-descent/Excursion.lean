import Std

/-! Arithmetic for the one-message stopping theorem. The finite orbit
calculation is in excursion.py. The speed argument and the quantum
communication converse are in EXCURSION.md. -/
namespace Excursion

-- Integer units of omission mass on the two nonzero grade classes.
-- The one-message bound implies the indicated total. Universal survival at
-- the mean forces both classes to have equal per-grade survival.
theorem flatten (s c r : Nat) (total : r ≤ s+c)
    (hs : 255*s ≤ 135*r) (hc : 255*c ≤ 120*r) :
    s+c = r ∧ 255*s = 135*r ∧ 255*c = 120*r := by omega

-- The minus counts are forced in each native menu, at arbitrary
-- denominator D and with i of those D draws having minus type.
def flat (s c : Nat) : Prop := 120*s = 135*c

theorem oneWire (D i : Nat) (h : i ≤ D)
    (f : flat (35*(D-i)+27*i) (28*(D-i)+36*i)) : 34*i = 7*D := by
  unfold flat at f
  omega

theorem twoWires (D i : Nat) (h : i ≤ D)
    (f : flat (9*(D-i)+5*i) (6*(D-i)+10*i)) : 34*i = 9*D := by
  unfold flat at f
  omega

theorem threeWires (D i : Nat) (h : i ≤ D)
    (f : flat (2*(D-i)) ((D-i)+3*i)) : 34*i = 7*D := by
  unfold flat at f
  omega

-- Sharp discrete hiding criterion. An undetected slope-bounded profile
-- of height b needs a full b of time on each side of its apex.
theorem hidden (s u t b : Nat) (left : s+b ≤ u) (right : u+b ≤ t) :
    s+2*b ≤ t := by omega

theorem triangle (s t b : Nat) (h : s+2*b ≤ t) :
    ∃ u : Nat, s+b ≤ u ∧ u+b ≤ t := by
  exact ⟨s+b, by omega, by omega⟩

#print axioms flatten
#print axioms oneWire
#print axioms twoWires
#print axioms threeWires
#print axioms hidden
#print axioms triangle
end Excursion
