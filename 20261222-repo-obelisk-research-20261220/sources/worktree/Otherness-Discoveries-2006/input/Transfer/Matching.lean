import Channels

/-! Use distinct assignments on the two sides to count signed matches.
Even allowing this freedom, the signed four-record contrast cannot be
a single shear commutator at any nonzero integer scale. -/
namespace Obelisk.Transfer.Matching
open Obelisk.Grouping
open Obelisk.Transfer.Shears
open CountFromContrast (dot_raw)

/-- The two pairs of coordinates feed the same commutator operation.
In the second argument, reversing and exchanging the two coordinates
turns the alternating comparison into a sum of matching products. -/
def combined (z v : Bags.Bag) (c d e f : ℤ) : Form :=
  K ⟨z 0,z 1,c⟩ ⟨-v 1,v 0,d⟩ * K ⟨z 2,z 3,e⟩ ⟨-v 3,v 2,f⟩

theorem matching (z v : Bags.Bag) (c d e f : ℤ) :
    combined z v c d e f = central (dot_raw z v) := by
  rw [combined,Shears.commutator,Shears.commutator]
  simp [mul_def,central,dot_raw]
  ring

/-- Two applications of the Plücker relation suffice. Testing the first
two left representatives against the right representative of a forces
their mutual commutator to vanish. The right representatives of s,t then
give the contradiction. No agreement between left and right is needed. -/
theorem no_independent (L R : Orbit.Basis → Form) {m : ℤ} (nonzero : m ≠ 0) :
    ¬ ∀ p q, K (L p) (R q) = central (m * Bags.B (Bags.unit p) (Bags.unit q)) := by
  intro h
  have first := Channels.plucker (L .a) (L .b) (L .s) (R .a)
  rw [h,h,h] at first
  simp [central,Bags.B,Bags.unit,Bags.a,Bags.b,Bags.s,Orbit.H] at first
  have vanish : (K (L .a) (L .b)).c = 0 := first.resolve_right nonzero
  have second := Channels.plucker (L .a) (L .b) (R .s) (R .t)
  rw [vanish,h,h,h,h] at second
  simp [central,Bags.B,Bags.unit,Bags.a,Bags.b,Bags.s,Bags.t,Orbit.H] at second
  exact nonzero second

theorem no_independent_bags (L R : Bags.Bag → Form) {m : ℤ} (nonzero : m ≠ 0) :
    ¬ ∀ x y, K (L x) (R y) = central (m * Bags.B x y) :=
  fun h => no_independent (fun p => L (Bags.unit p)) (fun q => R (Bags.unit q))
    nonzero (fun p q => h (Bags.unit p) (Bags.unit q))

end Obelisk.Transfer.Matching
#print axioms Obelisk.Transfer.Matching.matching
#print axioms Obelisk.Transfer.Matching.no_independent
#print axioms Obelisk.Transfer.Matching.no_independent_bags
