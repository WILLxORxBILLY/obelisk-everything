import MinimalChange
/-! A view with silent direction x is x-perp modulo agreement on x-perp.
No ambient evolution, metric, probabilities or labels for the fibers.
All equalities of classes are expressed by equality of probe answers. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {x y z t u p : W}

def Agrees (x t u : W) := ∀ p, B.test p x = false → B.test t p = B.test u p
def rep (x y t : W) := if B.test t y then B.join t x else t

theorem test_rep (x y t p : W) :
    B.test (B.rep x y t) p = (B.test t p ^^ (B.test t y && B.test x p)) := by
  cases h : B.test t y <;> simp [rep,h,B.law]

theorem rep_common (xy : B.test x y = true) (tx : B.test t x = false) :
    B.test (B.rep x y t) x = false ∧ B.test (B.rep x y t) y = false := by
  simp [B.test_rep,B.diag x,xy,tx]

theorem same_rep (x y t : W) : B.Agrees x (B.rep x y t) t := by
  intro p h
  simp [B.test_rep,B.sym x p,h]

theorem unique_rep (xy : B.test x y = true)
    (h : B.Agrees x u t) (uy : B.test u y = false) : u = B.rep x y t := by
  apply B.sep
  intro p
  have q : B.test (B.rep y x p) x = false := by
    rw [B.test_rep,B.sym y x,xy]; simp
  have r := (h _ q).trans ((B.same_rep x y t) _ q).symm
  have ty : B.test (B.rep x y t) y = false := by simp [B.test_rep,xy]
  rw [B.sym u, B.sym (B.rep x y t), B.test_rep, B.test_rep,
      B.sym y u,uy,B.sym y (B.rep x y t),ty] at r
  rw [B.sym u,B.sym (B.rep x y t)]
  simpa using r

theorem descends (xy : B.test x y = true) (ut : B.Agrees x u t) :
    B.rep x y u = B.rep x y t := by
  apply B.unique_rep xy
  · intro p h
    exact ((B.same_rep x y u) p h).trans (ut p h)
  · simp [B.test_rep,xy]

theorem back (xy : B.test x y = true) (tx : B.test t x = false) :
    B.Agrees x (B.rep y x (B.rep x y t)) t := by
  have ht := (B.rep_common xy tx).1
  have e : B.rep y x (B.rep x y t) = B.rep x y t := by
    unfold rep at *; simp [ht]
  rw [e]
  exact B.same_rep _ _ _

theorem isometry (tx : B.test t x = false) (ux : B.test u x = false) (y : W) :
    B.test (B.rep x y t) (B.rep x y u) = B.test t u := by
  rw [B.test_rep,B.sym x,B.test_rep,B.diag,ux,B.sym t,B.test_rep,B.sym x t,tx]
  simp [B.sym u t]

/-- Uniqueness under full relabeling symmetry. Both quotient views have
already been identified with their common representatives C. Any injective
recoding on C commuting with every common transvection fixes all of C. -/
def InCommon (x y t : W) := B.test t x = false ∧ B.test t y = false

theorem common_separates (xy : B.test x y = true)
    (ht : B.InCommon x y t) (hu : B.InCommon x y u)
    (eq : ∀ p, B.InCommon x y p → B.test t p = B.test u p) : t = u := by
  apply B.sep
  intro p
  have q : B.test (B.rep y x p) x = false := by
    rw [B.test_rep,B.sym y x,xy]; simp
  have r := eq _ (B.rep_common xy q)
  rw [B.sym t,B.sym u,B.test_rep,B.test_rep,B.test_rep,B.test_rep,B.test_rep,B.test_rep,
      B.sym x t,B.sym y t,B.sym x u,B.sym y u,ht.1,ht.2,hu.1,hu.2] at r
  rw [B.sym t,B.sym u]
  simpa using r

theorem forced (xy : B.test x y = true) (F : W → W)
    (closed : ∀ t, B.InCommon x y t → B.InCommon x y (F t))
    (inj : ∀ u t, B.InCommon x y u → B.InCommon x y t → F u = F t → u = t)
    (natural : ∀ p t, B.InCommon x y p → B.InCommon x y t →
        F (B.flipAt p t) = B.flipAt p (F t))
    (ht : B.InCommon x y t) : F t = t := by
  apply B.common_separates xy (closed t ht) ht
  intro p hp
  have hh : B.InCommon x y (B.flipAt p t) := by
    cases e : B.test t p <;> simp [InCommon,flipAt,e,B.law,ht.1,ht.2,hp.1,hp.2]
  have r : B.test (F t) p = false ↔ B.test t p = false := by
    rw [← B.flip_fixed,← B.flip_fixed,← natural p t hp ht]
    exact ⟨inj _ _ hh ht,congrArg F⟩
  cases a : B.test (F t) p <;> cases b : B.test t p <;> simp [a,b] at r ⊢

def loop3 (x y z t : W) := B.rep z x (B.rep y z (B.rep x y t))

theorem test_flip (v t p : W) :
    B.test (B.flipAt v t) p = (B.test t p ^^ (B.test t v && B.test v p)) :=
  B.test_rep v v t p

/-- The quotient holonomy is a single transvection. -/
theorem triangle (xy : B.test x y = true) (_yz : B.test y z = true)
    (zx : B.test z x = true) (tx : B.test t x = false) :
    B.Agrees x (B.loop3 x y z t) (B.flipAt (B.join y z) t) := by
  intro p px
  have xz := (B.sym x z).trans zx
  have yx := (B.sym y x).trans xy
  have xp := (B.sym x p).trans px
  simp only [loop3,B.test_rep,B.test_flip,B.law,B.second,B.diag x,tx,xz,yx,xp]
  cases B.test t y <;> cases B.test t z <;> cases B.test y p <;>
    cases B.test z p <;> cases B.test t p <;> rfl

/-- A single comparison detects a curved triangle. -/
theorem witness (xy : B.test x y = true) (yz : B.test y z = true)
    (zx : B.test z x = true) (tx : B.test t x = false)
    (hit : B.test t (B.join y z) = true) :
    B.test (B.loop3 x y z t) t = true := by
  rw [B.triangle xy yz zx tx t tx, B.test_flip,B.diag,B.sym (B.join y z) t,hit]
  rfl

/-- Flat if and only if the three distinct centers sum to zero. -/
theorem flat_iff (xy : B.test x y = true) (yz : B.test y z = true)
    (zx : B.test z x = true) :
    (∀ t, B.test t x = false → B.Agrees x (B.loop3 x y z t) t) ↔
        B.join y z = x := by
  constructor
  · intro flat
    have vanish : ∀ t, B.test t x = false → B.test t (B.join y z) = false := by
      intro t tx
      apply Bool.eq_false_iff.mpr
      intro hit
      have h := (flat t tx) t tx
      rw [B.witness xy yz zx tx hit,B.diag] at h
      contradiction
    apply B.sep
    intro p
    have q : B.test (B.rep y x p) x = false := by
      rw [B.test_rep,B.sym y x,xy]; simp
    have r := vanish _ q
    rw [B.test_rep,B.second y y z,B.diag,yz] at r
    rw [B.sym (B.join y z) p,B.sym x p]
    cases h : B.test p (B.join y z) <;> cases k : B.test p x <;> simp [h,k] at r ⊢
  · intro he t tx
    have r := B.triangle xy yz zx tx
    rwa [he,(B.flip_fixed x t).mpr tx] at r

#print axioms rep_common
#print axioms unique_rep
#print axioms descends
#print axioms back
#print axioms isometry
#print axioms common_separates
#print axioms forced
#print axioms triangle
#print axioms witness
#print axioms flat_iff
end Response.Algebra
