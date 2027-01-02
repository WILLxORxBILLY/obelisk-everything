import Std

/-!
An arbitrary answer rule for one named distinction. No choice of a global
truth table is needed. The rule may vary from edge to edge. A probe of the
name itself must be available, since the relation has a single carrier.
-/
set_option autoImplicit false
namespace LocalProbe
variable {V : Type} {D : V → V → Bool} {x y r : V}

def Sym (D : V → V → Bool) := ∀ a b, D a b = D b a
def Diag (D : V → V → Bool) := ∀ a, D a a = false
def Active (D : V → V → Bool) (r : V) := ∃ z, D r z = true

def Cell (D : V → V → Bool) (x y z : V) : Bool × Bool := (D x z, D y z)

/-- A row of the relation depends only on the two readings seen at
each probe. Only cells actually present have to be assigned an answer. -/
def Factors (D : V → V → Bool) (x y r : V) :=
  ∀ p q, Cell D x y p = Cell D x y q → D r p = D r q

def Triangle (D : V → V → Bool) (x y z : V) :=
  D x y = true ∧ D x z = true ∧ D y z = true ∧
    x ≠ y ∧ x ≠ z ∧ y ≠ z

private theorem make_triangle (zero : Diag D)
    (edge : D x y = true) (a : D x r = true) (b : D y r = true) :
    Triangle D x y r := by
  have distinct (u v : V) (p : D u v = true) : u ≠ v := by
    rintro rfl
    rw [zero] at p
    contradiction
  exact ⟨edge,a,b,distinct _ _ edge,distinct _ _ a,distinct _ _ b⟩

/-- The endpoint probes give the same answer. If both are negative,
the name has cell 00 at itself, where the answer must also be negative.
Every positive probe is then in cell 11. -/
theorem alternatives (sym : Sym D) (zero : Diag D) (edge : D x y = true)
    (factor : Factors D x y r) (tie : D r x = D r y) :
    Triangle D x y r ∨
      (D r x = false ∧ D r y = false ∧ ∀ z, D r z = true → Triangle D x y z) := by
  have rev := (sym y x).trans edge
  cases hx : D r x with
  | true =>
    have hy := tie.symm.trans hx
    exact .inl (make_triangle zero edge ((sym x r).trans hx) ((sym y r).trans hy))
  | false =>
    have hy := tie.symm.trans hx
    have xr := (sym x r).trans hx
    have yr := (sym y r).trans hy
    refine .inr ⟨rfl,hy,?_⟩
    intro z hit
    have impossible (p : V) (miss : D r p = false) (eq : Cell D x y z = Cell D x y p) :
        False := by
      have bad := (factor z p eq).trans miss
      rw [hit] at bad
      contradiction
    cases a : D x z <;> cases b : D y z
    · exact (impossible r (zero r) (by simp only [Cell,a,b,xr,yr])).elim
    · exact (impossible x hx (by simp only [Cell,a,b,zero x,rev])).elim
    · exact (impossible y hy (by simp only [Cell,a,b,edge,zero y])).elim
    · exact make_triangle zero edge a b

/-- In the second case the active row is precisely conjunction on
all observed cells. In the first case the name itself closes the triangle. -/
theorem classify (sym : Sym D) (zero : Diag D) (edge : D x y = true)
    (factor : Factors D x y r) (tie : D r x = D r y) (live : Active D r) :
    Triangle D x y r ∨
      ((∀ u, D r u = true ↔ D x u = true ∧ D y u = true) ∧
       ∃ z, D r z = true ∧ Triangle D x y z) := by
  rcases alternatives sym zero edge factor tie with t|⟨_,_,all⟩
  · exact .inl t
  obtain ⟨z,hz⟩ := live
  have tri := all z hz
  refine .inr ⟨?_,z,hz,tri⟩
  intro u
  constructor
  · intro hu
    exact ⟨(all u hu).2.1,(all u hu).2.2.1⟩
  · rintro ⟨a,b⟩
    exact (factor u z (by simp only [Cell,a,b,tri.2.1,tri.2.2.1])).trans hz

theorem factor_triangle (sym : Sym D) (zero : Diag D) (edge : D x y = true)
    (factor : Factors D x y r) (tie : D r x = D r y) (live : Active D r) :
    ∃ z, Triangle D x y z := by
  rcases classify sym zero edge factor tie live with t|⟨_,z,_,t⟩
  · exact ⟨r,t⟩
  · exact ⟨z,t⟩

/-- On an edge without a common neighbor, the only possible neutral
factored row is identically false. This includes a binary split. -/
theorem silent (sym : Sym D) (zero : Diag D) (edge : D x y = true)
    (factor : Factors D x y r) (tie : D r x = D r y)
    (none : ¬∃ z, Triangle D x y z) : ∀ u, D r u = false := by
  intro u
  exact Bool.eq_false_iff.mpr (fun h =>
    none (factor_triangle sym zero edge factor tie ⟨u,h⟩))

/-- One unordered Boolean rule for the single edge suffices. -/
theorem unknown_rule (sym : Sym D) (zero : Diag D) (edge : D x y = true)
    (g : Bool → Bool → Bool) (comm : ∀ a b, g a b = g b a)
    (row : ∀ z, D r z = g (D x z) (D y z)) (live : Active D r) :
    Triangle D x y r ∨
      ((∀ u, D r u = true ↔ D x u = true ∧ D y u = true) ∧
       ∃ z, D r z = true ∧ Triangle D x y z) := by
  have factor : Factors D x y r := by
    intro p q e
    have a : D x p = D x q := congrArg Prod.fst e
    have b : D y p = D y q := congrArg Prod.snd e
    rw [row p,row q,a,b]
  have tie : D r x = D r y := by
    rw [row x,row y,zero x,zero y,sym y x]
    exact comm _ _
  exact classify sym zero edge factor tie live

end LocalProbe
#print axioms LocalProbe.alternatives
#print axioms LocalProbe.classify
#print axioms LocalProbe.factor_triangle
#print axioms LocalProbe.silent
#print axioms LocalProbe.unknown_rule
