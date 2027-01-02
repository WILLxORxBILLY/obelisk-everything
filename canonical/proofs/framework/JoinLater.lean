import Join
namespace Join
open Finset
theorem back_is_forth {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (place f : V) : place + f + f = place ∧ Fintype.card (Fin 4 × (Fin 3 → ZMod 2)) = 32 := by
  refine ⟨?_, by decide⟩
  have h : (2 : ZMod 2) • f = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rw [two_smul] at h
  rw [add_assoc, h, add_zero]
/-- **14. And no odd ring there either.** If a ring has crossed each kind of fact an even number of times, its length is even. So that an odd ring may not close is no reason for an endless net. -/
theorem even_by_twos {K : Type*} [Fintype K] [DecidableEq K] (l : List K) (twos : ∀ k, Even (l.count k)) : Even l.length := by
  have len : ∀ l : List K, l.length = ∑ a, l.count a := fun l => by
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.length_cons, List.count_cons, sum_add_distrib, ← ih, beq_iff_eq, sum_ite_eq, mem_univ, if_true]
  rw [len]; exact even_sum _ fun k _ => twos k
/-- **15. One moment** (the Finster session). The act of c takes f to f + B c f c. What was a fact of c before the writing, and what it is after, are other to each other. So the two are never sure at once. And two facts that were silent before are silent after. So each moment has facts that are all silent to each other, and the next moment has them again. -/
theorem one_moment {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (c f g : V) : (B c f = 1 → B f (f + B c f • c) = 1) ∧ (B f g = 0 → B (f + B c f • c) (g + B c g • c) = 0) := by
  constructor
  · intro o; rw [o, one_smul, map_add, self, sym f c, o, zero_add]
  · intro z
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, z, sym f c]
    generalize B c f = a; generalize B c g = b; revert a b; decide
end Join
#print axioms Join.back_is_forth
#print axioms Join.even_by_twos
#print axioms Join.one_moment
