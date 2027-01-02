import Next
open Boundary Next
namespace Static
set_option autoImplicit false
variable {A : Type} (S : Space A)

-- The same comparison data allow zero distinct transitions at all.
def still (x y : A) := x = y
theorem rest (p h : A) (e : S.B p h = true) :
    S.B p h = true ∧ p ≠ h ∧
    (∀ x y : A, still x y → x = y) ∧
    (∀ f, symmetry S f → ∀ x y, still (f x) (f y) ↔ still x y) := by
  refine ⟨e, ?_, fun _ _ z => z, fun _ k _ _ => k.1.1.eq_iff⟩
  rintro rfl
  rw [S.alt] at e
  contradiction

-- No additive structure, symmetry or injectivity needed for this lower bound.
theorem forced (B : A → A → Bool) (p h : A) (f : A → A)
    (pres : ∀ x y, B (f x) (f y) = B x y) (image : f p = h)
    (t : A) (diff : B t p ≠ B t h) : f t ≠ t := by
  intro fixed
  have z := pres t p
  rw [image,fixed] at z
  exact diff z.symm

def exchange (p h : A) := Boundary.flip S (S.add p h)

theorem support (p h t : A) :
    exchange S p h t = t ↔ S.B t p = S.B t h := by
  constructor
  · intro k
    have eq := congrArg (S.B t) k
    unfold exchange Boundary.flip at eq
    cases u : S.B t p <;> cases v : S.B t h <;> simp [S.law,S.alt,u,v] at eq ⊢
  · intro k
    simp [exchange,Boundary.flip,S.law,k]

theorem swap (p h : A) (e : S.B p h = true) :
    symmetry S (exchange S p h) ∧ exchange S p h p = h ∧ exchange S p h h = p := by
  refine ⟨is_sym S _, ?_, ?_⟩
  · simp [exchange,Boundary.flip,S.law,S.alt,e,undo]
  · unfold exchange
    rw [comm S p h]
    simp [Boundary.flip,S.law,S.alt,(S.sym h p).trans e,undo]

-- The lower bound is sharp and singles out a unique map, even among
-- comparison-preserving functions that are not assumed bijective.
theorem least (p h : A) (f : A → A)
    (pres : ∀ x y, S.B (f x) (f y) = S.B x y) (image : f p = h)
    (noExtra : ∀ t, S.B t p = S.B t h → f t = t) :
    f = exchange S p h := by
  apply rigid S (S.add p h)
  · intro t
    rw [S.law]
    constructor
    · intro z
      have k := pres t p
      rw [z,image] at k
      simp [k]
    · intro z
      apply noExtra
      cases u : S.B t p <;> cases v : S.B t h <;> simp [u,v] at z ⊢
  · intro t e x
    simpa only [e] using pres t x

theorem unmarked (f : A → A)
    (cov : ∀ g, symmetry S g → ∀ x, g (f x) = f (g x))
    (x t : A) (hit : S.B (f x) t = true) : f x = x := by
  have fix : fixed S x x (f x) := by
    intro g sym a _
    rw [cov g sym,a]
  have silent : ∀ t, S.B x t = false → S.B (f x) t = false :=
    fun t h => orth S fix t h h
  · have xt : S.B x t = true := by
      cases e : S.B x t
      · rw [silent t e] at hit
        contradiction
      · rfl
    apply S.sep
    intro u
    rw [S.sym u (f x),S.sym u x]
    cases e : S.B x u
    · exact silent u e
    · have z := silent (S.add u t) (by simp [S.law,e,xt])
      cases a : S.B (f x) u <;> simp [S.law,a,hit] at z ⊢

theorem no_drift (f : A → A)
    (cov : ∀ g, symmetry S g → ∀ x, g (f x) = f (g x))
    (keep : ∀ x y, S.B x y = true → S.B (f x) (f y) = true) :
    ∀ x, f x = x := by
  intro x
  apply S.sep
  intro t
  rw [S.sym t (f x),S.sym t x]
  cases e : S.B x t with
  | true => rw [unmarked S f cov x (f t) (keep x t e),e]
  | false =>
    cases k : S.B (f x) t with
    | false => rfl
    | true => rw [unmarked S f cov x t k,e] at k; contradiction
end Static
#print axioms Static.rest
#print axioms Static.forced
#print axioms Static.support
#print axioms Static.swap
#print axioms Static.least
#print axioms Static.unmarked
#print axioms Static.no_drift

namespace Static
open Boundary Next
variable {A : Type} (S : Space A)
theorem unavoidable (p h : A) (e : S.B p h = true) (t : A) :
    (∀ f, symmetry S f → f p = h → f t ≠ t) ↔ S.B t p ≠ S.B t h := by
  constructor
  · intro all equal
    have z := swap S p h e
    exact all _ z.1 z.2.1 ((support S p h t).mpr equal)
  · intro diff f sym image
    exact forced S.B p h f sym.2 image t diff

-- One surviving positive output suffices to force the entire map.
theorem one_survivor (f : A → A)
    (cov : ∀ g, symmetry S g → ∀ x, g (f x) = f (g x))
    (x t : A) (hit : S.B (f x) t = true) : ∀ y, f y = y := by
  have fx := unmarked S f cov x t hit
  rw [fx] at hit
  have forward : ∀ p h, f p = p → S.B p h = true → f h = h := by
    intro p h eq e
    have z := swap S p h e
    have k := cov _ z.1 p
    rw [eq,z.2.1] at k
    exact k.symm
  have ft := forward x t fx hit
  intro y
  have reach : ∀ v, S.B y v = true → f y = y := by
    intro v yv
    cases a : S.B x y
    · cases b : S.B t y
      · cases c : S.B x v
        · have k := forward x (S.add t v) fx (by simp [S.law,hit,c])
          exact forward _ y k (by simp [left,b,(S.sym v y).trans yv])
        · exact forward v y (forward x v fx c) ((S.sym v y).trans yv)
      · exact forward t y ft b
    · exact forward x y fx a
  apply S.sep
  intro v
  rw [S.sym v (f y),S.sym v y]
  cases e : S.B y v with
  | true => rw [reach v e,e]
  | false =>
    cases k : S.B (f y) v with
    | false => rfl
    | true => rw [unmarked S f cov y v k,e] at k; contradiction
end Static
#print axioms Static.unavoidable
#print axioms Static.one_survivor

namespace Static.Example
abbrev Point := Bool × Bool
def comparePair (a b : Point) := xor (a.1 && b.2) (a.2 && b.1)
def plus (a b : Point) : Point := (xor a.1 b.1, xor a.2 b.2)
def plane : Boundary.Space Point where
  B := comparePair
  add := plus
  sym := by
    intro ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
  alt := by
    intro ⟨a,b⟩
    cases a <;> cases b <;> rfl
  law := by
    intro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  sep := by
    intro ⟨a,b⟩ ⟨c,d⟩ h
    cases a <;> cases b <;> cases c <;> cases d <;> first | rfl | contradiction | (have v := h (true,false); have w := h (false,true); contradiction)

theorem static_pair :
    plane.B (true,false) (false,true) = true ∧
    (∀ u v : Point, still u v → u = v) ∧
    ∃ f, Next.symmetry plane f ∧ f (true,false) = (false,true) :=
  ⟨rfl, fun _ _ k => k, _, (swap plane (true,false) (false,true) rfl).1,
    (swap plane (true,false) (false,true) rfl).2.1⟩
end Static.Example
#print axioms Static.Example.static_pair
