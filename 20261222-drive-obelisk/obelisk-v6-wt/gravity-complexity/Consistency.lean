import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Consistency of separate maxima under a fixed total

H is any type of compatible histories. All counts are natural numbers.
Each reported maximum is attained, possibly in a different history.
The index type of a partition is finite. H itself may be infinite.
-/

set_option autoImplicit false
namespace GravityConsistency

variable {H : Type*}

def Peak (f : H → ℕ) (a : ℕ) : Prop :=
  (∀ h, f h ≤ a) ∧ ∃ h, f h = a

def FloorCount (f : H → ℕ) (a : ℕ) : Prop :=
  (∀ h, a ≤ f h) ∧ ∃ h, f h = a

def Determined (f : H → ℕ) : Prop :=
  ∀ h h', f h = f h'

section TwoIntervals
variable {E L : H → ℕ} {a b N : ℕ}

/-- A history maximizing the late count minimizes the early count. -/
theorem early_minimum (total : ∀ h, E h + L h = N) (late : Peak L b) :
    FloorCount E (N-b) := by
  constructor
  · intro h
    have := total h
    have := late.1 h
    omega
  · obtain ⟨h, hh⟩ := late.2
    exact ⟨h, by have := total h; omega⟩

/-- The exact excess equals the full range of compatible early counts.
The additive equation prevents any ambiguity from truncated subtraction. -/
theorem width (total : ∀ h, E h + L h = N) (early : Peak E a) (late : Peak L b) :
    a+b = N + (a-(N-b)) ∧ a+b-N = a-(N-b) := by
  obtain ⟨h, hh⟩ := early.2
  obtain ⟨r, hr⟩ := late.2
  have := total r
  have := total h
  have := late.1 h
  omega

theorem zero_iff_determined (total : ∀ h, E h + L h = N)
    (early : Peak E a) (late : Peak L b) :
    a+b-N = 0 ↔ Determined E := by
  constructor
  · intro hz h h'
    have := total h
    have := total h'
    have := early.1 h
    have := early.1 h'
    have := late.1 h
    have := late.1 h'
    omega
  · intro hE
    obtain ⟨p, hp⟩ := early.2
    obtain ⟨r, hr⟩ := late.2
    have := hE p r
    have := total r
    omega

theorem zero_iff_joint (total : ∀ h, E h + L h = N)
    (early : Peak E a) (late : Peak L b) :
    a+b-N = 0 ↔ ∃ h, E h = a ∧ L h = b := by
  constructor
  · intro hz
    obtain ⟨h, hh⟩ := early.2
    have := total h
    have := late.1 h
    exact ⟨h, hh, by omega⟩
  · rintro ⟨h, he, hl⟩
    have := total h
    omega

end TwoIntervals

section Partition
variable {ι : Type*} [Fintype ι] {X : ι → H → ℕ} {M : ι → ℕ} {N : ℕ}

/-- Every history misses the separate maxima by the same total amount. -/
theorem deficit (total : ∀ h, ∑ i, X i h = N)
    (peaks : ∀ i, Peak (X i) (M i)) (h : H) :
    ∑ i, M i = N + ∑ i, (M i - X i h) := by
  rw [← total h, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => (Nat.add_sub_of_le ((peaks i).1 h)).symm

theorem sum_iff_every_history (total : ∀ h, ∑ i, X i h = N)
    (peaks : ∀ i, Peak (X i) (M i)) (h₀ : H) :
    ∑ i, M i = N ↔ ∀ h i, X i h = M i := by
  constructor
  · intro eqn h i
    have hd := deficit total peaks h
    have hi : M i - X i h ≤ ∑ j, (M j - X j h) :=
      Finset.single_le_sum (f := fun j => M j - X j h)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    have := (peaks i).1 h
    omega
  · intro hall
    simpa only [hall h₀] using total h₀

theorem sum_iff_determined (total : ∀ h, ∑ i, X i h = N)
    (peaks : ∀ i, Peak (X i) (M i)) (h₀ : H) :
    ∑ i, M i = N ↔ ∀ i, Determined (X i) := by
  rw [sum_iff_every_history total peaks h₀]
  constructor
  · exact fun hall i h h' => (hall h i).trans (hall h' i).symm
  · intro hdet h i
    obtain ⟨r, hr⟩ := (peaks i).2
    exact (hdet i h r).trans hr

theorem sum_iff_joint (total : ∀ h, ∑ i, X i h = N)
    (peaks : ∀ i, Peak (X i) (M i)) (h₀ : H) :
    ∑ i, M i = N ↔ ∃ h, ∀ i, X i h = M i := by
  constructor
  · exact fun eqn => ⟨h₀, (sum_iff_every_history total peaks h₀).mp eqn h₀⟩
  · rintro ⟨h, hh⟩
    simpa only [hh] using total h

end Partition

#print axioms early_minimum
#print axioms width
#print axioms zero_iff_determined
#print axioms zero_iff_joint
#print axioms deficit
#print axioms sum_iff_every_history
#print axioms sum_iff_determined
#print axioms sum_iff_joint

end GravityConsistency
