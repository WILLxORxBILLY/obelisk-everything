import Volume

/-!
Signed products of the five generators have 64 distinct values.
The five commutation signs and the square distinguish the selected subset.
The sign then follows by cancellation.
-/
set_option autoImplicit false
namespace Volume

variable {G : Type*} [Group G] {g : I → G} {t : G}

abbrev Code := Bool × Bits
def signed (g : I → G) (t : G) (p : Code) := tag t p.1 * word g p.2 indices

set_option maxRecDepth 20000 in
set_option maxHeartbeats 12000000 in
theorem separates : ∀ u v : Bits, quad u indices = quad v indices →
    (∀ k, cross k u indices = cross k v indices) → u = v := by decide +kernel

variable (h : Star g t)
include h

theorem tag_injective : Function.Injective (tag t) := by
  intro a b eq
  cases a <;> cases b <;> simp_all [tag,h.nt,Ne.symm h.nt]

theorem signed_square (p : Code) : signed g t p ^ 2 = tag t (quad p.2 indices) := by
  obtain ⟨a,v⟩ := p
  cases a
  · change (1 * word g v indices)^2 = _
    rw [one_mul,word_square h]
  · change (t * word g v indices)^2 = _
    rw [(word_commutes h v indices).mul_pow,h.order,one_mul,word_square h]

theorem signed_cross (k : I) (p : Code) :
    g k * signed g t p = tag t (cross k p.2 indices) * (signed g t p * g k) := by
  obtain ⟨a,v⟩ := p
  cases a
  · change g k * (1 * word g v indices) = tag t (cross k v indices) * (1 * word g v indices * g k)
    rw [one_mul,crossing h]
  · have e : Commute t (tag t (cross k v indices)) := by
      cases cross k v indices
      · exact Commute.one_right _
      · exact Commute.refl _
    change g k * (t * word g v indices) = tag t (cross k v indices) * (t * word g v indices * g k)
    rw [← mul_assoc,(central h k).symm.eq,mul_assoc,crossing h,← mul_assoc,e.eq]
    simp only [mul_assoc]

theorem signed_injective : Function.Injective (signed g t) := by
  intro p q eq
  have same : p.2 = q.2 := by
    apply separates
    · apply tag_injective h
      rw [← signed_square h p,← signed_square h q,eq]
    · intro k
      apply tag_injective h
      apply mul_right_cancel (b := signed g t q * g k)
      have e := signed_cross h k p
      rw [eq] at e
      exact e.symm.trans (signed_cross h k q)
  apply Prod.ext _ same
  unfold signed at eq
  rw [same] at eq
  exact tag_injective h (mul_right_cancel eq)

theorem signed_mem (p : Code) : signed g t p ∈ Subgroup.closure (Set.range g) := by
  have generator (i : I) : g i ∈ Subgroup.closure (Set.range g) :=
    Subgroup.subset_closure ⟨i,rfl⟩
  have word_mem (l : List I) : word g p.2 l ∈ Subgroup.closure (Set.range g) := by
    induction l with
    | nil => exact Subgroup.one_mem _
    | cons i l ih =>
      rw [word]
      split
      · exact Subgroup.mul_mem _ (generator i) ih
      · exact ih
  refine Subgroup.mul_mem _ ?_ (word_mem indices)
  unfold tag
  split
  · rw [← h.sq 0]
    exact Subgroup.pow_mem _ (generator _) _
  · exact Subgroup.one_mem _

/-- Works without assuming the ambient group or the subgroup finite. -/
theorem sixty_four : Nonempty (Fin 64 ↪ Subgroup.closure (Set.range g)) := by
  have count : Fintype.card Code = 64 := by norm_num [Code,Bits,I,Fintype.card_fun]
  let e := (Fintype.equivFinOfCardEq count).symm
  refine ⟨⟨fun i => ⟨signed g t (e i),signed_mem h (e i)⟩,?_⟩⟩
  intro i j eq
  exact e.injective (signed_injective h (congrArg Subtype.val eq))

#print axioms separates
#print axioms signed_square
#print axioms signed_cross
#print axioms signed_injective
#print axioms sixty_four
end Volume
