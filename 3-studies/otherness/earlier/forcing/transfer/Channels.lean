import Shears
import Counter
import CountFromContrast

/-! The signed four-record comparison takes exactly two shear commutators
when the same assignment is used in each slot. The response comparison
takes one. Central offsets of all representatives are immaterial. -/
namespace Obelisk.Transfer.Channels
open Obelisk.Grouping
open Obelisk.Transfer.Shears

def A (x : Bags.Bag) (c : ℤ) : Form := ⟨x 2 + x 3,x 0,c⟩
def B' (x : Bags.Bag) (c : ℤ) : Form := ⟨x 2 - x 3,x 1,c⟩

/-- Arbitrary central offsets permit different representatives in each slot. -/
theorem two (x y : Bags.Bag) (c d e f : ℤ) :
    K (A x c) (A y d) * K (B' x e) (B' y f) = central (Bags.B x y) := by
  rw [Shears.commutator,Shears.commutator]
  simp [mul_def,central,A,B',Bags.B,Orbit.H]
  ring

theorem two_zero (x y : Bags.Bag) :
    K (A x 0) (A y 0) * K (B' x 0) (B' y 0) = central (Bags.B x y) :=
  two x y 0 0 0 0

/-- The six commutators of any four forms satisfy the Plücker relation. -/
theorem plucker (a b s t : Form) :
    (K a b).c * (K s t).c - (K a s).c * (K b t).c + (K a t).c * (K b s).c = 0 := by
  simp only [Shears.commutator,central]
  ring

/-- An arbitrary assignment of four forms is enough to test the obstruction.
It need not extend additively, or even be defined on composite inputs. -/
theorem one_forces_zero (a b s t : Form) (m : ℤ)
    (ab : K a b = central 0) (st : K s t = central 0)
    (as' : K a s = central (-m)) (bt : K b t = central m)
    (at' : K a t = central (-m)) (bs : K b s = central (-m)) :
    m = 0 := by
  have h := plucker a b s t
  rw [ab,st,as',bt,at',bs] at h
  change 0 * 0 - (-m) * m + (-m) * (-m) = 0 at h
  have prod : 2 * (m*m) = 0 := by
    rw [← h]
    ring
  exact mul_self_eq_zero.mp ((mul_eq_zero.mp prod).resolve_left (by decide))

theorem no_single (f : Orbit.Basis → Form) {m : ℤ} (nonzero : m ≠ 0) :
    ¬ ∀ p q, K (f p) (f q) = central (m * Bags.B (Bags.unit p) (Bags.unit q)) := by
  intro h
  apply nonzero
  apply one_forces_zero (f .a) (f .b) (f .s) (f .t) m
  all_goals rw [h]; simp [Bags.unit,Bags.B,Orbit.H,Bags.a,Bags.b,Bags.s,Bags.t]

theorem no_single_bags (f : Bags.Bag → Form) {m : ℤ} (nonzero : m ≠ 0) :
    ¬ ∀ x y, K (f x) (f y) = central (m * Bags.B x y) :=
  fun h => no_single (fun p => f (Bags.unit p)) nonzero
    (fun p q => h (Bags.unit p) (Bags.unit q))

open CountFromContrast (Column det response flipPair count)

def column (x : Column) (c : ℤ) : Form := ⟨x.1,x.2,c⟩

theorem response_det (x y : Column) (c d : ℤ) :
    K (column x c) (column y d) = central (det x y) := by
  rw [Shears.commutator]
  simp only [column,det,mul_comm y.1 x.2]

/-- The response commutator is a translation by the integer count. -/
theorem quadratic (z v : Bags.Bag) (c d : ℤ) :
    K (column (response (flipPair z) v) c)
      (column (response (flipPair z) (Orbit.H v)) d) = central (count z v) := by
  rw [response_det,CountFromContrast.derived_count]

theorem quadratic_zero (z v : Bags.Bag) :
    K (column (response (flipPair z) v) 0)
      (column (response (flipPair z) (Orbit.H v)) 0) = central (count z v) :=
  quadratic z v 0 0

end Obelisk.Transfer.Channels
#print axioms Obelisk.Transfer.Channels.two
#print axioms Obelisk.Transfer.Channels.no_single
#print axioms Obelisk.Transfer.Channels.quadratic
