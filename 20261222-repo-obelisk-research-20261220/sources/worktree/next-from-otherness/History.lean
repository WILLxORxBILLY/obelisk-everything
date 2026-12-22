import Next
open Boundary Next
namespace History
variable {A M : Type} {S : Space A}

/-- Partial dynamics. None labels an internal change, absence of an edge permits rest. -/
structure Law (S : Space A) (M : Type) where
  rename : (A → A) → M → M
  edge : M → Option A → M → Prop
  unique : ∀ {s l t k u}, edge s l t → edge s k u → l = k ∧ t = u
  cov : ∀ f, symmetry S f → ∀ {s l t}, edge s l t →
    edge (rename f s) (l.map f) (rename f t)

variable (D : Law S M)
inductive Path (D : Law S M) (start : M) : M → Prop
  | root : Path D start start
  | extend {s l t} : Path D start s → D.edge s l t → Path D start t

theorem inherited {start s : M} (path : Path D start s)
    (f : A → A) (sym : symmetry S f) (init : D.rename f start = start) :
    D.rename f s = s := by
  induction path with
  | root => exact init
  | extend _ edge ih =>
    have other := D.cov f sym edge
    rw [ih] at other
    exact (D.unique other edge).2

theorem every_charge {p h q : A} (e : S.B p h = true)
    {start s t : M}
    (init : ∀ f, symmetry S f → (f p = p ∧ f h = h) ∨ (f p = h ∧ f h = p) →
      D.rename f start = start)
    (path : Path D start s) (edge : D.edge s (some q) t)
    (active : ∃ x, S.B q x = true) : q = S.add p h := by
  apply (role_free S e q).mp
  refine ⟨active, ?_⟩
  intro f sym pair
  have other := D.cov f sym edge
  rw [inherited D path f sym (init f sym pair)] at other
  exact Option.some.inj (D.unique other edge).1
end History
#print axioms History.inherited
#print axioms History.every_charge
