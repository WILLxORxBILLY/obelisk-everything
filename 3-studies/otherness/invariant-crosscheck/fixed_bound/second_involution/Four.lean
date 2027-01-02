import Narrow
namespace Second
open PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V} {x z p : V} {u v : Equiv.Perm V}

/-- z is the only intermediate on a shortest path from x to p. -/
def via (G : Graph V) (x z p : V) :=
  ¬ cell G x p ∧ G x z ∧ G z p ∧ ∀ t, G x t → G t p → t = z

theorem stays (k : IsMirror G x u) (f : via G x z p) : via G x z (u p) := by
  obtain ⟨n,xz,zp,only⟩ := f
  have fx := (k.2.2 _).mpr (Or.inl rfl)
  have fz := (k.2.2 _).mpr (Or.inr xz)
  have e (t) : G x (u t) ↔ G x t := by
    have a := k.1 x t
    rwa [fx] at a
  have d := (k.1 _ _).mpr zp
  rw [fz] at d
  refine ⟨?_,xz,d,?_⟩
  · rintro (eq|b)
    · exact n (.inl (u.injective (fx.trans eq)))
    exact n (.inr ((e _).mp b))
  intro t a b
  have w := (k.2.2 t).mpr (.inr a)
  rw [← w] at b
  exact only _ a ((k.1 _ _).mp b)

def FourOutside (G : Graph V) (x : V) (u v : Equiv.Perm V) (F : Set V) :=
  ∃ z p, let q := v p
         let a := u p
         let b := u q
         via G x z p ∧ via G x z q ∧ via G x z a ∧ via G x z b ∧
         p ≠ q ∧ p ≠ a ∧ p ≠ b ∧ q ≠ a ∧ q ≠ b ∧ a ≠ b ∧
         p ∉ F ∧ q ∉ F ∧ a ∉ F ∧ b ∉ F

theorem four_outside (k : IsMirror G x u) (l : IsMirror G x v)
    (many : (loss G x u v).Infinite) (F : Set V) (f : F.Finite) :
    FourOutside G x u v F := by
  have pre (w : Equiv.Perm V) : (w ⁻¹' F).Finite := f.preimage w.injective.injOn
  have small := f.union ((pre v).union ((pre u).union (pre (v.trans u))))
  obtain ⟨p,⟨⟨n,z,⟨xz,zp⟩,one⟩,d⟩,away⟩ := Set.not_subset.mp (show ¬ loss G x u v ⊆ _
    from fun all => many (small.subset all))
  have t : via G x z p := ⟨n,xz,zp,fun a b c => one _ ⟨b,c⟩⟩
  have s := stays l t
  have pq : p ≠ v p := fun h => n ((l.2.2 _).mp h.symm)
  have pa : p ≠ u p := fun h => n ((k.2.2 _).mp h.symm)
  have pb : p ≠ u (v p) := fun h => d ((congrArg u h).trans (k.2.1 _))
  have qb : v p ≠ u (v p) := fun h => s.1 ((k.2.2 _).mp h.symm)
  refine ⟨z,p,t,s,stays k t,stays k s,pq,pa,pb,Ne.symm d,qb,u.injective.ne pq,?_⟩
  simpa only [Set.mem_union,Set.mem_preimage,Equiv.trans_apply,not_or] using away

theorem no_second_fibre (r : View G) (x : V) :
    (¬ ∃ d : {g // ∃ w, rec G w = g} → Graph V, ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w) ↔
      ∃ u, IsMirror G x u ∧ ∀ F : Set V, F.Finite → FourOutside G x u (spin r x) F := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec G) (goal G)]
  have eq : (∀ i j, rec G i = rec G j → goal G i = goal G j) ↔ Exact G := by
    rw [criterion r.property,← all_cases (forget r.property)]
    exact ⟨fun f _ _ a b => f ⟨_,a⟩ ⟨_,b⟩ rfl,fun f u v _ => f _ _ u.property v.property⟩
  rw [eq]
  constructor
  · intro bad
    obtain ⟨w,k,_,many⟩ := narrow_failure r x bad
    exact ⟨w,k,four_outside k (mirror r x) many⟩
  rintro ⟨w,k,out⟩ good
  have t := ((two_mirrors r.property x).mp good).unique k (mirror r x)
  subst w
  obtain ⟨z,p,_,_,_,_,_,_,_,ne,_⟩ := out ∅ Set.finite_empty
  exact ne rfl
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.stays
#print axioms Second.four_outside
#print axioms Second.no_second_fibre
