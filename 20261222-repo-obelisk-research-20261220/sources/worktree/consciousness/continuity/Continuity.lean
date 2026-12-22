import Transvection
set_option autoImplicit false
noncomputable section
namespace Continuity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {r p q : V}

theorem visible (h : B r q = 1) (t : V) :
    B (turn B q r) t = B r t ↔ B q t = 0 := by
  rw [hit h,map_add,LinearMap.add_apply,add_eq_left]

theorem own (a : B.IsAlt) (r q : V) :
    B (turn B q r) q = B r q := by
  have k := isometry a q r q
  rwa [Otherness.Return.self a] at k

theorem menu (a : B.IsAlt) (hp : B r p = 0) (hq : B r q = 1) (orth : B q p = 0) :
    turn B p r = r ∧ turn B q r ≠ r ∧
    B (turn B q r) p = 0 ∧ B (turn B q r) q = 1 := by
  refine ⟨miss hp,?_,((visible hq p).mpr orth).trans hp,(own a r q).trans hq⟩
  exact fun eq => zero_ne_one (((fixed r q).mp eq).symm.trans hq)

/-- A single witness together with the acting charge suffices. -/
theorem square (a : B.IsAlt) (h : B r q = 1) (ht : B q p = 1) :
    ∀ i j : F, ∃ t : V, B r t = i ∧ B (turn B q r) t = j ∧
        (t = 0 ∨ t = q ∨ t = p ∨ t = p+q) := by
  intro i j
  have u := (own a r q).trans h
  have v : B (turn B q r) p = B r p + 1 := by
    rw [hit h,map_add,LinearMap.add_apply,ht]
  by_cases e : i = j
  · subst j
    rcases binary i with f|f
    · exact ⟨0, by rw [map_zero,f],by rw [map_zero,f],Or.inl rfl⟩
    · exact ⟨q,h.trans f.symm,u.trans f.symm,Or.inr (Or.inl rfl)⟩
  have flip : ∀ s t : F, s ≠ t → s+1=t := by decide +kernel
  by_cases k : B r p = i
  · exact ⟨p,k,by rw [v,k,flip i j e],Or.inr (Or.inr (Or.inl rfl))⟩
  refine ⟨p+q,by rw [map_add,h,flip _ _ k],?_,Or.inr (Or.inr (Or.inr rfl))⟩
  rw [map_add,u,v,flip _ _ k,flip i j e]

theorem noCommon {W : Type} (a : B.IsAlt) (h : B r q = 1) (ht : B q p = 1)
    (f g : F → W)
    (agree : ∀ t : V, (t = 0 ∨ t = q ∨ t = p ∨ t = p+q) →
      f (B r t) = g (B (turn B q r) t)) : f 0 = f 1 := by
  have all : ∀ i : F, f i = g 0 := by
    intro i
    obtain ⟨t,l,m,k⟩ := square a h ht i 0
    rw [←l,←m]
    exact agree t k
  exact (all 0).trans (all 1).symm

#print axioms visible
#print axioms own
#print axioms menu
#print axioms square
#print axioms noCommon
end Continuity
