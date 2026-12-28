import AnonymousPlane

/-! The action recovers the pairing, and the period of two successive
turns separates equal, commuting distinct, and noncommuting directions. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

theorem bit_ext {b c : F} (e : b = 0 ↔ c = 0) : b = c := by
  rcases binary b with h|h <;> rcases binary c with k|k <;> simp_all

theorem transformed (q x y : V) :
    B (turn B q x) y = B x y + B x q * B q y := by
  rw [turn,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul]

/-- The exact covariance group on active names. This has no prior
linearity assumption on the renaming. -/
theorem symmetry (a : B.IsAlt) (nd : B.Nondegenerate) (g : Equiv.Perm (Active V)) :
    (∀ p q, action a (g p) (g q) = g (action a p q)) ↔
    ∀ p q, B (g p).val (g q).val = B p.val q.val := by
  have read (p q : Active V) : action a q p = p ↔ B p.val q.val = 0 :=
    (show action a q p = p ↔ turn B q.val p.val = p.val from
      ⟨fun e => congrArg Subtype.val e,fun e => Subtype.ext e⟩).trans (fixed p.val q.val)
  constructor
  · intro cov p q
    apply bit_ext
    rw [← read,← read,cov,g.injective.eq_iff]
  · intro cov p q
    apply Subtype.ext
    apply sub_eq_zero.mp
    apply nd.1
    intro t
    rw [map_sub, LinearMap.sub_apply,sub_eq_zero]
    by_cases off : t = 0
    · simp [off]
    obtain ⟨r,hr⟩ := g.surjective ⟨t,off⟩
    have ht : (g r).val = t := congrArg Subtype.val hr
    rw [← ht, cov (action a p q) r]
    change B (turn B (g p).val (g q).val) (g r).val = B (turn B p.val q.val) r.val
    rw [transformed,transformed,cov,cov,cov]

/-- A pairing-preserving relabeling of all profiles automatically
preserves the zero and the XOR operation. -/
theorem automatic_additivity (nd : B.Nondegenerate) (g : Equiv.Perm V)
    (cov : ∀ x y, B (g x) (g y) = B x y) :
    g 0 = 0 ∧ ∀ x y, g (x+y) = g x + g y := by
  constructor
  · apply nd.1
    intro t
    obtain ⟨u,rfl⟩ := g.surjective t
    rw [cov,map_zero,LinearMap.zero_apply]
  · intro x y
    apply (reading nd _ _ _).mp
    intro t
    obtain ⟨u,rfl⟩ := g.surjective t
    rw [cov,cov,cov,map_add,LinearMap.add_apply]

theorem conjugate (a : B.IsAlt) (p q x : V) :
    turn B p (turn B q (turn B p x)) = turn B (turn B p q) x := by
  have e : B (turn B p x) q = B x (turn B p q) := by
    have h := isometry a p x (turn B p q)
    rwa [involutive a p q] at h
  have lin (u v : V) : turn B p (u+v) = turn B p u + turn B p v := by
    rw [turn,turn,turn,map_add,LinearMap.add_apply,add_smul,add_add_add_comm]
  rcases binary (B x (turn B p q)) with off|on
  · rw [miss (e.trans off),involutive a p,miss off]
  · rw [hit (e.trans on),lin,involutive a p,hit on]

theorem period_one (a : B.IsAlt) (nd : B.Nondegenerate) (p q : V) :
    (∀ x, turn B p (turn B q x) = x) ↔ p = q := by
  constructor
  · intro h
    apply sub_eq_zero.mp
    apply nd.2
    intro t
    rw [map_sub,sub_eq_zero]
    have eq := h (turn B q t)
    rw [involutive a q t] at eq
    apply bit_ext
    rw [← fixed, ← fixed, eq]
  · rintro rfl
    exact involutive a p

theorem period_two (a : B.IsAlt) (p q : V) :
    (∀ x, turn B p (turn B q (turn B p (turn B q x))) = x) ↔ B p q = 0 := by
  rw [← commute a]
  constructor
  · intro h x
    have eq := h (turn B q (turn B p x))
    rwa [involutive a q, involutive a p] at eq
  · intro h x
    rw [h (turn B p (turn B q x)),involutive a p,involutive a q]

theorem period_three (a : B.IsAlt) (nd : B.Nondegenerate) (p q : V) :
    (∀ x, turn B p (turn B q (turn B p (turn B q (turn B p (turn B q x))))) = x) ↔
    p = q ∨ B p q = 1 := by
  constructor
  · intro h
    rcases binary (B p q) with off|on
    · left
      apply (period_one a nd p q).mp
      intro x
      have eq := h x
      rwa [(period_two a p q).mpr off] at eq
    · exact Or.inr on
  · rintro (rfl|e) x
    · rw [involutive a p,involutive a p,involutive a p]
    · have same := (outputs a (edge_nonzero a e).2.2).mpr e
      rw [conjugate a p q,conjugate a q p,same,involutive a]

end Otherness.Return
#print axioms Otherness.Return.symmetry
#print axioms Otherness.Return.automatic_additivity
#print axioms Otherness.Return.conjugate
#print axioms Otherness.Return.period_one
#print axioms Otherness.Return.period_two
#print axioms Otherness.Return.period_three
