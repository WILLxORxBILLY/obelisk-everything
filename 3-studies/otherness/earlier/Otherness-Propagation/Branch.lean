import Cone

/-! Covariance is imposed only on the relation of allowed moves.
No simultaneous implementation, linearity or global choice of update is used. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Branch
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
  {R : V → V → Prop}

def Covariant (B : LinearMap.BilinForm F V) (R : V → V → Prop) :=
  ∀ q x y, R x y → R (turn B q x) (turn B q y)

def Live (R : V → V → Prop) :=
  ∃ x y, x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y ∧ R x y

def Near (R : V → V → Prop) (x z : V) :=
  x = z ∨ R x z ∨ ∃ y, R x y ∧ R y z

variable (a : B.IsAlt) (nd : B.Nondegenerate) (cov : Covariant B R) (live : Live R)
include a nd

theorem separate {x y : V} (hy : y ≠ 0) (ne : x ≠ y) :
    ∃ q, B x q = 0 ∧ B y q = 1 := by
  obtain ⟨q,b,c⟩ := Separation.common a nd hy (mt sum_zero.mp ne)
  rw [Otherness.Return.symm a q,map_add,LinearMap.add_apply,b] at c
  exact ⟨q,add_right_cancel (c.trans (zero_add _).symm),b⟩

include cov live
theorem everywhere {x : V} (hx : x ≠ 0) :
    ∃ y, y ≠ 0 ∧ x ≠ y ∧ R x y := by
  obtain ⟨s,t,hs,ht,n,r⟩ := live
  obtain ⟨u,v,e⟩ := Separation.transitive a nd hs hx
  subst x
  have i := (involutive a v).injective.comp (involutive a u).injective
  refine ⟨_,?_,i.ne n,cov v _ _ (cov u _ _ r)⟩
  simpa only [Function.comp_apply,zero] using i.ne ht

omit live in
theorem changes {x y : V} (hy : y ≠ 0) (ne : x ≠ y) (r : R x y) :
    ∃ z, R x z ∧ z ≠ y := by
  obtain ⟨q,h,k⟩ := separate a nd hy ne
  have c := cov q x y r
  rw [miss h] at c
  exact ⟨_,c,fun e => one_ne_zero (k.symm.trans ((fixed _ _).mp e))⟩

omit live in
theorem perpendicular {x y : V} (hy : y ≠ 0) (ne : x ≠ y) (r : R x y)
    (W : Submodule F V) (contain : ∀ z, R x z → z ∈ W)
    (q : V) (h : B x q = 0) : q ∈ W := by
  have add (p : V) (b : B x p = 0) (c : B y p = 1) : p ∈ W := by
    have d := cov p x y r
    rw [miss b,hit c] at d
    exact (W.add_mem_iff_right (contain y r)).mp (contain _ d)
  rcases binary (B y q) with k|k
  · obtain ⟨p,b,c⟩ := separate a nd hy ne
    exact (W.add_mem_iff_right (add p b c)).mp
      (add (p+q) (by rw [map_add,b,h,add_zero]) (by rw [map_add,c,k,add_zero]))
  · exact add q h k

theorem twoSteps {x : V} (hx : x ≠ 0) (W : Submodule F V)
    (all : ∀ z, Near R x z → z ∈ W) : W = ⊤ := by
  obtain ⟨y,hy,ne,r⟩ := everywhere a nd cov live hx
  obtain ⟨z,hz,m,s⟩ := everywhere a nd cov live hy
  have u := perpendicular a nd cov hy ne r W (fun t e => all t (.inr (.inl e)))
  have v := perpendicular a nd cov hz m s W (fun t e => all t (.inr (.inr ⟨y,r,e⟩)))
  obtain ⟨p,h,k⟩ := separate a nd hx ne.symm
  apply top_unique
  intro q _
  rcases binary (B x q) with b|b
  · exact u q b
  · exact (W.add_mem_iff_right (v p h)).mp
      (u (p+q) (by rw [map_add,k,b]; decide))

theorem noSector (W : Submodule F V) (proper : W ≠ ⊤)
    (closed : ∀ x ∈ W, ∀ y, R x y → y ∈ W) : W = ⊥ := by
  apply (Submodule.eq_bot_iff _).mpr
  intro x hx
  by_contra ne
  apply proper
  apply twoSteps a nd cov live ne
  rintro z (rfl|r|⟨y,r,s⟩)
  · exact hx
  · exact closed _ hx _ r
  · exact closed _ (closed _ hx _ r) _ s

theorem visible {x : V} (hx : x ≠ 0) (f : V →ₗ[F] F) (nf : f ≠ 0) :
    ∃ y, Near R x y ∧ f y = 1 := by
  by_contra! no
  exact nf (LinearMap.ker_eq_top.mp (twoSteps a nd cov live hx f.ker
    (fun z e => (binary _).resolve_right (no z e))))

omit live cov in
theorem rigid (T : V → V) (eq : ∀ q x, T (turn B q x) = turn B q (T x))
    (nz : ∀ x, x ≠ 0 → T x ≠ 0) (x : V) (hx : x ≠ 0) : T x = x := by
  have c : Covariant B (fun s t => T s = t) := by
    intro q s t h
    rw [eq,h]
  by_contra h
  obtain ⟨_,e,ne⟩ := changes a nd c (nz x hx) (Ne.symm h) rfl
  exact ne e.symm
end Otherness.Branch
