import Plane
import AnonymousThird

/-! The full permutation group of the active names is generally larger
than the subgroup preserving their comparison. The distinction matters. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return
abbrev Active (V : Type) [Zero V] := {x : V // x ≠ 0}
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def action (a : B.IsAlt) (p q : Active V) : Active V :=
  ⟨turn B p.val q.val, fun e => q.property
    ((involutive a p.val).injective (e.trans (zero B p.val).symm))⟩

theorem return_twice (a : B.IsAlt) (p q : Active V) :
    action a p (action a p q) = q :=
  Subtype.ext (involutive a _ _)

theorem action_self (a : B.IsAlt) (p : Active V) : action a p p = p :=
  Subtype.ext (self a p.val)

theorem one_axis (a : B.IsAlt) (nd : B.Nondegenerate) (p : Active V) :
    (∀ q, p ≠ q → action a p q ≠ q) ↔ OnePlane B := by
  constructor
  · intro move
    apply plane_of_axis nd p.property
    intro z eq
    by_cases off : z = 0
    · exact Or.inl off
    right
    by_contra e
    exact move ⟨z,off⟩ (fun same => e (congrArg Subtype.val same.symm))
      (Subtype.ext (miss ((symm a z p.val).trans eq)))
  · intro plane q ne same
    have e : turn B p.val q.val = q.val := congrArg Subtype.val same
    rw [complete a plane q.val p.val q.property p.property
        (fun h => ne (Subtype.ext h.symm))] at e
    exact p.property (add_eq_left.mp e)

theorem third_sum {p q z : Active V} (ne : p ≠ q) :
    Anonymous.Third p q z ↔ Four p.val q.val ∧ z.val = p.val + q.val := by
  have nz : p.val + q.val ≠ 0 := fun e => ne (Subtype.ext (sum_zero.mp e))
  constructor
  · rintro ⟨_,_,cover⟩
    have eq : z.val = p.val + q.val := by
      rcases cover ⟨p.val+q.val,nz⟩ with h|h|h
      · exact (q.property (add_eq_left.mp (congrArg Subtype.val h))).elim
      · exact (p.property (add_eq_right.mp (congrArg Subtype.val h))).elim
      · exact congrArg Subtype.val h.symm
    refine ⟨fun t => ?_,eq⟩
    by_cases off : t = 0
    · exact Or.inl off
    right
    rcases cover ⟨t,off⟩ with u|u|u
    · exact Or.inl (congrArg Subtype.val u)
    · exact Or.inr (Or.inl (congrArg Subtype.val u))
    · exact Or.inr (Or.inr ((congrArg Subtype.val u).trans eq))
  · rintro ⟨cover,eq⟩
    refine ⟨fun h => q.property (add_eq_left.mp (eq.symm.trans (congrArg Subtype.val h))),
      fun h => p.property (add_eq_right.mp (eq.symm.trans (congrArg Subtype.val h))),fun t => ?_⟩
    rcases (cover t.val).resolve_left t.property with u|u|u
    · exact Or.inl (Subtype.ext u)
    · exact Or.inr (Or.inl (Subtype.ext u))
    · exact Or.inr (Or.inr (Subtype.ext (u.trans eq.symm)))

theorem cover_plane (a : B.IsAlt) (nd : B.Nondegenerate) (p q : Active V)
    (h : Four p.val q.val) : OnePlane B := by
  obtain ⟨z,hz⟩ := partner nd p.property
  refine ⟨p.val,q.val,?_,h⟩
  rcases h z with e|e|e|e
  · rw [e,map_zero] at hz; exact (zero_ne_one hz).elim
  · rw [e,a.self_eq_zero] at hz; exact (zero_ne_one hz).elim
  · exact e ▸ hz
  · rw [e,map_add,a.self_eq_zero,zero_add] at hz
    exact hz

theorem plane_cover (a : B.IsAlt) (plane : OnePlane B) {p q : Active V} (ne : p ≠ q) :
    Four p.val q.val := by
  have all := complete a plane
  intro t
  by_contra! bad
  obtain ⟨ht,htp,htq,hts⟩ := bad
  have nz : p.val+q.val ≠ 0 := fun e => ne (Subtype.ext (sum_zero.mp e))
  have u := (agrees (B := B) p.property t).mp (all t _ ht p.property htp)
  have v := (agrees (B := B) q.property t).mp (all t _ ht q.property htq)
  have w := (agrees (B := B) nz t).mp (all t _ ht nz hts)
  rw [map_add,u,v] at w
  exact (by decide : (1:F)+1 ≠ 1) w

/-- One anonymous output on the active names already forces the whole
plane. Its value is the transvection, with the question in the first slot. -/
theorem record_iff (a : B.IsAlt) (nd : B.Nondegenerate) {p q z : Active V} (ne : p ≠ q) :
    Anonymous.Record p q z ↔ OnePlane B ∧ z = action a p q := by
  rw [Anonymous.three ne, third_sum ne]
  have eq (h : OnePlane B) : (action a p q).val = p.val + q.val :=
    (complete a h q.val p.val q.property p.property
      (fun e => ne (Subtype.ext e.symm))).trans (add_comm _ _)
  constructor
  · rintro ⟨h,e⟩
    have plane := cover_plane a nd p q h
    exact ⟨plane,Subtype.ext (e.trans (eq plane).symm)⟩
  · rintro ⟨plane,rfl⟩
    exact ⟨plane_cover a plane ne,eq plane⟩

/-- The anonymous interaction theorem instantiated on the nonzero
vectors determines the rule on the diagonal too. -/
theorem forced (a : B.IsAlt) (nd : B.Nondegenerate)
    (f : Active V → Active V → Active V)
    (natural : ∀ g : Equiv.Perm (Active V), ∀ x y, f (g x) (g y) = g (f x y))
    {p q : Active V} (ne : p ≠ q) (rev : f p q = f q p) :
    OnePlane B ∧ f = action a ∧ ∀ x y, f x (f x y) = y := by
  obtain ⟨off,diag,back⟩ := Anonymous.rule f natural ne rev
  have eq (x y : Active V) (e : x ≠ y) :=
    (record_iff a nd e).mp ((Anonymous.three e).mpr (off x y e))
  refine ⟨(eq p q ne).1,?_,back⟩
  funext x y
  by_cases ex : x = y
  · subst y; rw [diag,action_self]
  · exact (eq x y ex).2

theorem anonymous_iff [Nontrivial V] (a : B.IsAlt) (nd : B.Nondegenerate) :
    (∀ g : Equiv.Perm (Active V), ∀ x y,
        action a (g x) (g y) = g (action a x y)) ↔ OnePlane B := by
  constructor
  · intro natural
    obtain ⟨p,hp⟩ := exists_ne (0:V)
    obtain ⟨q,hq⟩ := partner nd hp
    obtain ⟨_,qn,ne⟩ := edge_nonzero a hq
    exact (forced a nd (action a) natural (p := ⟨p,hp⟩) (q := ⟨q,qn⟩)
      (fun e => ne (congrArg Subtype.val e)) (Subtype.ext ((outputs a ne).mpr hq))).1
  · intro plane g p q
    by_cases ne : p = q
    · subst q; rw [action_self,action_self]
    have gn := g.injective.ne ne
    have h := (Anonymous.three ne).mp ((record_iff a nd ne).mpr ⟨plane,rfl⟩)
    have k := (Anonymous.three gn).mp ((record_iff a nd gn).mpr ⟨plane,rfl⟩)
    exact (((k.2.2 (g (action a p q))).resolve_left
      (g.injective.ne h.1)).resolve_left (g.injective.ne h.2.1)).symm

end Otherness.Return
#print axioms Otherness.Return.return_twice
#print axioms Otherness.Return.one_axis
#print axioms Otherness.Return.third_sum
#print axioms Otherness.Return.record_iff
#print axioms Otherness.Return.forced
#print axioms Otherness.Return.anonymous_iff
