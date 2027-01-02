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

namespace Obelisk
variable {A : Type} {E : A → A → Prop}

-- Every actor a occurs on at least one edge x ~ y with y=x+a.
-- Its row is then the difference of the endpoint rows. This is F8.
def Acts (E : A → A → Prop) (L : A → A → Bool) (a x y : A) :=
  E x y ∧ L x a = true ∧ ∀ p, L a p = xor (L x p) (L y p)

-- No self-silence hypothesis on F. The turn bit is acquired at the actor.
theorem routeRigid (g : Geometry E) (L F : A → A → Bool)
    (dist : ∀ x y, E x y → L x y = true) (self : ∀ x, L x x = false)
    (actor : ∀ a, ∃ x y, Acts E L a x y)
    (edge : ∀ x y, E x y → ∃ a, Acts E L a x y)
    (agree : ∀ a x y, Acts E L a x y → ∀ p,
       F y p = xor (F x p) (F x a && L a p)) (r : A) :
    (∀ z p, F z p = false) ∨ F = L := by
  have cover : Cover E F (residual L F) := by
    apply turnCover
    intro x y h
    obtain ⟨a,ha⟩ := edge x y h
    exact ⟨F x a, fun p => by rw [← ha.2.2 p]; exact agree a x y ha p⟩
  have ap : Apart E F (residual L F) := by
    intro x y h eq off
    have d := congrFun off y
    simp [residual,dist x y h,self y,eq] at d
  rcases collapse g cover ap r with q | q
  · left
    intro z a
    obtain ⟨x,y,h⟩ := actor a
    have m := agree a x y h y
    rw [h.2.2 y,dist x y h.1,self y,q y,q x] at m
    rw [q z]
    cases b : F r a <;> cases c : F r y <;> simp_all
  · right
    funext z a
    obtain ⟨x,y,h⟩ := actor a
    have m := agree a x y h y
    have n := congrFun ((q x).trans (q y).symm) y
    have u := congrFun ((q z).trans (q x).symm) a
    rw [h.2.2 y,dist x y h.1,self y] at m
    simp only [residual,dist x y h.1,self y] at n
    simp only [residual,h.2.1] at u
    have hx : F x a = true := by
      cases b : F x a <;> cases c : F x y <;> cases d : F y y <;> simp_all
    rw [hx] at u
    cases b : F z a <;> cases c : L z a <;> simp_all

-- Compare-preserving shifts by a fixed invisible direction. The equation
-- is the cross term after expanding the alternating form.
theorem invisible (hot shift : A → Bool) (p : A) (seen : hot p = true)
    (preserve : ∀ x y, (shift x && hot y) = (shift y && hot x)) :
    (∀ x, shift x = false) ∨ shift = hot := by
  cases e : shift p
  · left; intro x; simpa [seen,e] using preserve x p
  · right; funext x; simpa [seen,e] using preserve x p
#print axioms routeRigid
#print axioms invisible
end Obelisk
