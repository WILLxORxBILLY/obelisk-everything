
/-! ## 65. Witness flips in general (1.16 item 10, `witness-scalar`; checked before in 1 to 3 cells). In every
    separating comparison space: each flip minus the identity has rank one; two distinct flips composed, minus the
    identity, have rank two; and the turns by witnesses of any one distinction d generate every turn. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem flip_minus_id (v x : V) : C.add (C.T v x) x = C.sm (C.B v x) v := by
  unfold T
  cases C.B v x
  · show C.add x x = C.zero; exact C.add_self x
  · show C.add (C.add x v) x = v
    rw [C.add_comm x v, C.add_assoc, C.add_self, C.add_zero]
/-- Rank one: T_v − I takes only the values 0 and v, and it takes v. -/
theorem flip_rank_one (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (v : V) (hv : v ≠ C.zero) :
    (∀ x, C.add (C.T v x) x = C.zero ∨ C.add (C.T v x) x = v) ∧ ∃ x, C.add (C.T v x) x = v := by
  refine ⟨fun x => ?_, ?_⟩
  · rw [flip_minus_id]; cases C.B v x
    · exact Or.inl rfl
    · exact Or.inr rfl
  · obtain ⟨y, hy⟩ := nondeg v hv
    exact ⟨y, by rw [flip_minus_id, C.B_symm, hy]; rfl⟩
theorem two_flips_value (u v x : V) :
    C.add (C.T u (C.T v x)) x = C.add (C.sm (C.B u (C.T v x)) u) (C.sm (C.B v x) v) := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  rw [← flip_minus_id, ← flip_minus_id]
  have e : C.add (C.add (C.T u (C.T v x)) (C.T v x)) (C.add (C.T v x) x) =
      C.add (C.T u (C.T v x)) (C.add (C.add (C.T v x) (C.T v x)) x) := by ac_rfl
  rw [e, C.add_self, C.zero_add']
/-- Rank two: for distinct nonzero u and v, T_u T_v − I takes values in span{u, v} and takes both u and v. -/
theorem two_flips_rank_two (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (u v : V) (hu : u ≠ C.zero)
    (hv : v ≠ C.zero) (huv : u ≠ v) :
    (∀ x, ∃ c1 c2 : Bool, C.add (C.T u (C.T v x)) x = C.add (C.sm c1 u) (C.sm c2 v)) ∧
    (∃ x, C.add (C.T u (C.T v x)) x = u) ∧ (∃ x, C.add (C.T u (C.T v x)) x = v) := by
  refine ⟨fun x => ⟨_, _, C.two_flips_value u v x⟩, ?_, ?_⟩
  · obtain ⟨z, hzu, hzv⟩ := C.prescribe nondeg u v hu hv huv true false
    refine ⟨z, ?_⟩
    rw [two_flips_value, C.B_symm v z, hzv, C.turn_keeps v z (by rw [C.B_symm]; exact hzv), C.B_symm u z, hzu]
    show C.add u C.zero = u; rw [C.add_zero]
  · obtain ⟨z, hzu, hzv⟩ := C.prescribe nondeg u v hu hv huv (C.B u v) true
    refine ⟨z, ?_⟩
    have hT : C.T v z = C.add z v := by unfold T; rw [C.B_symm, hzv]; rfl
    have hB : C.B u (C.T v z) = false := by
      rw [hT, C.B_add_right, C.B_symm u z, hzu]; cases C.B u v <;> rfl
    rw [two_flips_value, hB, C.B_symm v z, hzv]
    show C.add C.zero v = v; rw [C.zero_add']
/-- The witnesses of one distinction generate every turn. -/
theorem witnesses_generate (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (d : V) (hd : d ≠ C.zero) (v : V) :
    ∃ l : List V, (∀ a ∈ l, C.B a d = true) ∧ ∀ y, C.turns l y = C.T v y := by
  by_cases hv0 : v = C.zero
  · exact ⟨[], fun _ h => (by cases h), fun y => by rw [hv0, C.T_by_zero]; rfl⟩
  cases hvd : C.B v d
  · obtain ⟨a, had, hav⟩ : ∃ a, C.B a d = true ∧ C.B a v = true := by
      by_cases e : v = d
      · obtain ⟨a, ha⟩ := nondeg d hd; exact ⟨a, ha, by rw [e]; exact ha⟩
      · obtain ⟨a, h1, h2⟩ := C.prescribe nondeg d v hd hv0 (Ne.symm e) true true; exact ⟨a, h1, h2⟩
    refine ⟨[a, C.add a v, a], fun b hb => ?_, fun y => C.witness_flip a v y hav⟩
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hb
    rcases hb with e | e | e <;> subst e
    · exact had
    · rw [C.B_add_left, had, hvd]; rfl
    · exact had
  · exact ⟨[v], fun b hb => by simp only [List.mem_singleton] at hb; rw [hb]; exact hvd, fun y => rfl⟩
end Comparison
