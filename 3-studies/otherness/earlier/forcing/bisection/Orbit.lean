import Mathlib.Algebra.Group.Subgroup.Basic

/-!
Subdivision and the orbit of a reversing element.
The ambient group need not be commutative. Only the action of P on K is used.
-/
namespace Obelisk.Bisection

variable {G : Type*} [Group G]

/-- Conjugation by P reverses each allowed motion in K. -/
def Inverts (P : G) (K : Subgroup G) : Prop :=
  ∀ x ∈ K, P * x * P⁻¹ = x⁻¹

/-- Any two members of the right coset K P are conjugate by an element of K. -/
def OneOrbit (K : Subgroup G) (P : G) : Prop :=
  ∀ g ∈ K, ∀ h ∈ K, ∃ x ∈ K, x * (g * P) * x⁻¹ = h * P

variable {K : Subgroup G} {P : G}

/-- The same witness performs the conjugation and implements the half-step. -/
theorem conjugate_iff_square (rev : Inverts P K) {x : G} (hx : x ∈ K) (g : G) :
    x * P * x⁻¹ = g * P ↔ x ^ 2 = g := by
  have h := rev x⁻¹ (K.inv_mem hx)
  rw [inv_inv, mul_inv_eq_iff_eq_mul] at h
  rw [mul_assoc, h, ← mul_assoc, sq, mul_left_inj]

theorem orbit_iff_root (rev : Inverts P K) (g : G) :
    (∃ x ∈ K, x * P * x⁻¹ = g * P) ↔ (∃ x ∈ K, x ^ 2 = g) := by
  exact exists_congr fun _ => and_congr_right fun hx => conjugate_iff_square rev hx g

theorem oneOrbit_iff (rev : Inverts P K) :
    OneOrbit K P ↔ ∀ g ∈ K, ∃ x ∈ K, x ^ 2 = g := by
  constructor
  · intro trans g hg
    apply (orbit_iff_root rev g).mp
    simpa only [one_mul] using trans 1 K.one_mem g hg
  · intro roots g hg h hh
    obtain ⟨x,hx,ex⟩ := (orbit_iff_root rev g).mpr (roots g hg)
    obtain ⟨y,hy,ey⟩ := (orbit_iff_root rev h).mpr (roots h hh)
    refine ⟨y * x⁻¹, K.mul_mem hy (K.inv_mem hx), ?_⟩
    rw [← ex, ← ey, mul_inv_rev, inv_inv]
    simp only [mul_assoc, inv_mul_cancel_left]

/-- A sign-changing target precludes an available half-step. This uses
only the multiplicative bit law on the subgroup where steps are available. -/
theorem square_bit (χ : G → Bool)
    (bit : ∀ x ∈ K, ∀ y ∈ K, χ (x * y) = (χ x ^^ χ y))
    {g : G} (root : ∃ x ∈ K, x ^ 2 = g) : χ g = false := by
  obtain ⟨x,hx,rfl⟩ := root
  rw [sq, bit x hx x hx]
  cases χ x <;> rfl

end Obelisk.Bisection
#print axioms Obelisk.Bisection.conjugate_iff_square
#print axioms Obelisk.Bisection.orbit_iff_root
#print axioms Obelisk.Bisection.oneOrbit_iff
#print axioms Obelisk.Bisection.square_bit
