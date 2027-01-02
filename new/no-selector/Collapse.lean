import Std
namespace Obelisk
variable {A V : Type}

-- C and D are the two records, raw readings and readings relative to the label.
def Cover (E : A → A → Prop) (C D : A → V) :=
  ∀ x y, E x y → C x = C y ∨ D x = D y

def Apart (E : A → A → Prop) (C D : A → V) :=
  ∀ x y, E x y → C x = C y → D x = D y → False

structure Geometry (E : A → A → Prop) : Prop where
  sym : ∀ x y, E x y → E y x
  common : ∀ x y, ∃ z, E x z ∧ E y z
  bridge : ∀ x y z, E x y → E x z → ¬ E y z → ∃ w, E x w ∧ E y w ∧ E z w

variable {E : A → A → Prop} {C D : A → V}
theorem triangle (h : Cover E C D) (a : Apart E C D) {x y z : A}
    (xy : E x y) (xz : E x z) (yz : E y z) (c : C x = C y) : C x = C z := by
  rcases h x z xz with d | d
  · exact d
  rcases h y z yz with r | r
  · exact c.trans r
  · exact False.elim (a x y xy c (d.trans r.symm))

theorem star (g : Geometry E) (h : Cover E C D) (a : Apart E C D) {x y : A}
    (xy : E x y) (c : C x = C y) (z : A) (xz : E x z) : C x = C z := by
  by_cases yz : E y z
  · exact triangle h a xy xz yz c
  obtain ⟨w,xw,yw,zw⟩ := g.bridge x y z xy xz yz
  exact triangle h a xw xz (g.sym _ _ zw) (triangle h a xy xw yw c)

theorem spread (g : Geometry E) (h : Cover E C D) (a : Apart E C D) {x y : A}
    (xy : E x y) (c : C x = C y) : ∀ z, C z = C x := by
  intro z
  obtain ⟨w,xw,zw⟩ := g.common x z
  have wx := (star g h a xy c w xw).symm
  exact (star g h a (g.sym _ _ xw) wx z (g.sym _ _ zw)).symm.trans wx

theorem collapse (g : Geometry E) (h : Cover E C D) (a : Apart E C D) (x : A) :
    (∀ z, C z = C x) ∨ (∀ z, D z = D x) := by
  obtain ⟨y,xy,_⟩ := g.common x x
  rcases h x y xy with r|r
  · exact Or.inl (spread g h a xy r)
  · have h' : Cover E D C := fun u v e => (h u v e).symm
    have a' : Apart E D C := fun u v e d c => a u v e c d
    exact Or.inr (spread g h' a' xy r)

-- Label rows and putative field rows use the same separating comparison menu.
def residual (L F : A → A → Bool) (x p : A) := xor (L x p) (F x p)

theorem rigid (g : Geometry E) (L F : A → A → Bool)
    (dist : ∀ x y, E x y → L x y = true)
    (selfL : ∀ x, L x x = false) (selfF : ∀ x, F x x = false)
    (localLaw : Cover E F (residual L F)) (x : A) :
    (∀ z p, F z p = false) ∨ F = L := by
  have a : Apart E F (residual L F) := by
    intro u v e f r
    have q := congrFun r v
    simp [residual, dist u v e, selfL v, f, selfF v] at q
  rcases collapse g localLaw a x with r|r
  · left
    intro z p
    rw [r z, ← r p, selfF]
  · right
    funext z p
    have q := congrFun ((r z).trans (r p).symm) p
    simp [residual,selfL p,selfF p] at q
    cases h : L z p <;> cases k : F z p <;> simp_all

-- Transport by the native actor x+y implies the two alternatives at each edge.
theorem turnCover (L F : A → A → Bool)
    (law : ∀ x y, E x y → ∃ b : Bool, ∀ p,
       F y p = xor (F x p) (b && xor (L x p) (L y p))) :
    Cover E F (residual L F) := by
  intro x y e
  obtain ⟨b,h⟩ := law x y e
  cases b
  · left; funext p; simp [h p]
  · right; funext p; unfold residual
    rw [h p]
    cases L x p <;> cases L y p <;> cases F x p <;> rfl

-- No nonempty predecessor relation can be both reversible and strict.
theorem noEdge {R : A → A → Prop} (rev : ∀ x y, R x y → R y x)
    (strict : ∀ x y, R x y → ¬ R y x) (x y : A) : ¬ R x y :=
  fun h => strict x y h (rev x y h)

#print axioms rigid
#print axioms turnCover
#print axioms collapse
end Obelisk
