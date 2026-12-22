import OrbitBound

/-! The zero-activity criterion and comparison of two order-three
orbits by two scalar tests. No dimension or nondegeneracy assumption. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : V →ₗ[F] V}

/-- Vanishing of every diagonal comparison implies self-adjointness
by polarization, even without the cycle law. -/
theorem adjoint_of_zero (a : B.IsAlt) (off : ∀ x, B x (J x) = 0) :
    B.IsSelfAdjoint J := by
  intro x y
  have zero (z : V) : score B J z = 0 := off z
  have h := split B J x y
  rw [zero,zero,zero,zero_add,zero_add,polar,symm a y (J x)] at h
  exact (sum_zero.mp h.symm).symm

/-- For the converse evaluate the adjoint identity at x,Jx. -/
theorem zero_iff_adjoint (a : B.IsAlt) (cycle : Cycles J) :
    (∀ x, B x (J x) = 0) ↔ B.IsSelfAdjoint J := by
  refine ⟨adjoint_of_zero a,fun adj x => ?_⟩
  have h : B (J x) (J x) = B x (J (J x)) := adj x (J x)
  rw [a.self_eq_zero,cycle x,map_add,a.self_eq_zero,zero_add] at h
  exact h.symm

theorem orbit_shift (adj : B.IsSelfAdjoint J) (x y : V) (i : Fin 3) :
    B (visit J x i) y = B x (visit J y i) := by
  unfold visit
  split
  · rfl
  split
  · exact adj x y
  exact (adj (J x) y).trans (adj x (J y))

private theorem three (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 :=
  (by decide +kernel : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2) i

theorem orbit_add (cycle : Cycles J) (x : V) (i j : Fin 3) :
    visit J (visit J x i) j = visit J x (i+j) := by
  rcases three i with rfl|rfl|rfl <;> rcases three j with rfl|rfl|rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact third_power cycle x
  · rfl
  · exact third_power cycle x
  · exact third_power cycle (J x)

/-- The three scalar responses are p, q, p+q in cyclic order. -/
def response (p q : F) (i : Fin 3) : F :=
  if i = 0 then p else if i = 1 then q else p+q

theorem orbit_table (cycle : Cycles J) (adj : B.IsSelfAdjoint J)
    (x y : V) (i j : Fin 3) :
    B (visit J x i) (visit J y j) = response (B x y) (B x (J y)) (i+j) := by
  rw [orbit_shift adj,orbit_add cycle,add_comm j i]
  rcases three (i+j) with h|h|h <;> rw [h]
  · rfl
  · rfl
  · change B x (J (J y)) = B x y + B x (J y)
    rw [cycle y,map_add]

theorem two_tests (cycle : Cycles J) (adj : B.IsSelfAdjoint J) (x y : V) :
    (∀ i j, B (visit J x i) (visit J y j) = 0) ↔
      B x y = 0 ∧ B x (J y) = 0 := by
  refine ⟨fun h => ⟨h 0 0,h 0 1⟩,?_⟩
  rintro ⟨u,v⟩ i j
  rw [orbit_table cycle adj,u,v]
  simp [response]

theorem inactive_two_tests (a : B.IsAlt) (cycle : Cycles J)
    (off : ∀ x, B x (J x) = 0) (x y : V) :
    (∀ i j, B (visit J x i) (visit J y j) = 0) ↔
      B x y = 0 ∧ B x (J y) = 0 :=
  two_tests cycle ((zero_iff_adjoint a cycle).mp off) x y

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.adjoint_of_zero
#print axioms Otherness.Return.Quarter.zero_iff_adjoint
#print axioms Otherness.Return.Quarter.orbit_shift
#print axioms Otherness.Return.Quarter.orbit_add
#print axioms Otherness.Return.Quarter.orbit_table
#print axioms Otherness.Return.Quarter.two_tests
#print axioms Otherness.Return.Quarter.inactive_two_tests
