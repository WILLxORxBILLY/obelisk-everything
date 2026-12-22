import Return
/-! The minimum change from the preceding work gives exactly the common
representative map. An actual pair of original probes detects every simple
cycle of distinct indispensable omissions. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {x y z t u v p : W}

theorem min_edge (xy : B.test x y = true) (f : W → W) :
    (B.Atom f ∧ f x = y) ↔ f = B.flipAt (B.join x y) := by
  constructor
  · rintro ⟨atom,move⟩
    obtain ⟨v,_,rfl⟩ := (B.atom_iff _).mp atom
    cases e : B.test x v with
    | false =>
      have h := (B.flip_fixed v x).mpr e
      rw [← move,h,B.diag] at xy
      contradiction
    | true =>
      have e' : B.join x v = y := by simpa [flipAt,e] using move
      have h : B.join x y = v := by
        rw [← e']
        apply B.sep
        intro a
        rw [B.law,B.law]
        cases B.test x a <;> cases B.test v a <;> rfl
      rw [h]
  · rintro rfl
    refine ⟨(B.atom_iff _).mpr ⟨_,⟨y,?_⟩,rfl⟩,B.edge_exchange xy⟩
    rw [B.law,xy,B.diag]; rfl

theorem min_is_rep (xy : B.test x y = true) (tx : B.test t x = false)
    {f : W → W} (hf : B.Atom f) (send : f x = y) :
    B.test (f t) y = false ∧ B.Agrees y (f t) (B.rep x y t) := by
  have iso := hf.1
  constructor
  · rw [← send,iso.2,tx]
  · rw [(B.min_edge xy f).mp ⟨hf,send⟩]
    intro p py
    rw [B.test_flip,B.test_rep,B.second,B.law,tx,B.sym y p,py]
    simp

/-- Two distinct duals that do not detect one another have incompatible
restrictions of the two views to their common survivors. -/
theorem no_common (xy : B.test x y = false)
    (F : W → W)
    (observes : ∀ t u, B.test t x = false → B.test u x = false →
      B.Agrees x t u → B.Agrees y (F t) (F u))
    (keeps : ∀ t, B.test t x = false → B.test t y = false → B.Agrees y (F t) t)
    (uy : B.test u y = false) (ux : B.test u x = true) : False := by
  let o := B.join x x
  have ox : B.test o x = false := by simp [o,B.law]
  have oy : B.test o y = false := by simp [o,B.law]
  have same : B.Agrees x x o := by
    intro p px
    simp [o,B.law,B.sym x p,px]
  have change := observes x o (B.diag x) ox same u uy
  rw [keeps x (B.diag x) xy u uy,keeps o ox oy u uy,B.sym x u,ux] at change
  simp [o,B.law] at change

def walk (t : W) : List (W × W) → W
  | [] => t
  | (a,b) :: es => walk (B.rep a b t) es

theorem tail_invariant (t p : W) (es : List (W × W))
    (fresh : ∀ e ∈ es, B.test e.1 p = false) :
    B.test (B.walk t es) p = B.test t p := by
  induction es generalizing t with
  | nil => rfl
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    have h : B.test a p = false := fresh (a,b) (.head _)
    rw [walk,ih _ (fun k m => fresh k (.tail _ m)),B.test_rep,h]
    simp

/-- x,y,z are the first three deletion duals. t is the third omitted
original, p the second. Their test flips before the third step and
cannot be restored unless the second deletion dual occurs again.
The result even holds for an arbitrary suffix with that property. -/
theorem unavoidable (es : List (W × W))
    (ty : B.test t y = false) (tz : B.test t z = true)
    (yp : B.test y p = true) (fresh : ∀ e ∈ es, B.test e.1 p = false) (x : W) :
    B.test (B.walk t ((x,y)::(y,z)::es)) p = !(B.test t p) := by
  rw [walk,walk,B.tail_invariant _ _ _ fresh]
  have r : B.rep x y t = t := by simp [rep,ty]
  rw [r,B.test_rep,tz,yp]; simp

theorem visible (es : List (W × W)) (ty : B.test t y = false)
    (tz : B.test t z = true) (yp : B.test y p = true)
    (fresh : ∀ e ∈ es, B.test e.1 p = false)
    (px : B.test p x = false) :
    ¬ B.Agrees x (B.walk t ((x,y)::(y,z)::es)) t := by
  intro eq
  have h := eq p px
  rw [B.unavoidable es ty tz yp fresh] at h
  cases e : B.test t p <;> simp [e] at h

#print axioms min_edge
#print axioms min_is_rep
#print axioms no_common
#print axioms tail_invariant
#print axioms unavoidable
#print axioms visible
end Response.Algebra
