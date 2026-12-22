import ObeliskV6.Forms.BoundaryResponse

/-!
Work on the rational two-dimensional block. Forgetting the grading leaves
a square-zero endomorphism. Its automorphisms obstruct any natural choice
of a reverse. With a chosen grading, the reverse has the opposite degree.
In the displayed basis it agrees with the transpose.
-/
namespace OneLaw.Arrow

open ObeliskV6.Forms.HarmonicQuadruple (M2 X Z toRat)
open ObeliskV6.Forms.BoundaryResponse (Nb)

abbrev d : M2 Rat := Nb

def add (M N : M2 Rat) : M2 Rat :=
  ⟨M.a + N.a, M.b + N.b, M.c + N.c, M.d + N.d⟩

def scale (k : Rat) (M : M2 Rat) : M2 Rat := ⟨k*M.a, k*M.b, k*M.c, k*M.d⟩

/-- Even the weak reverse requirement d R d = d fixes the lower left entry. -/
theorem reverse_iff (R : M2 Rat) : (d.mul R).mul d = d ↔ R.c = 1 := by
  simp only [d, Nb, M2.mul, M2.mk.injEq]
  grind

def shear := add M2.one d

theorem stabilizer :
    shear.mul (add M2.one d.neg) = M2.one ∧
    (add M2.one d.neg).mul shear = M2.one ∧ shear.mul d = d.mul shear := by
  simp only [shear, add, M2.one, M2.neg, d, Nb, M2.mul, M2.mk.injEq]
  grind

/-- An automorphism of the ungraded input moves every possible reverse. -/
theorem shear_moves_reverse (R : M2 Rat) (h : (d.mul R).mul d = d) :
    shear.mul R ≠ R.mul shear := by
  have c := (reverse_iff R).mp h
  intro e
  have u := congrArg M2.a e
  simp only [shear, add, M2.one, d, Nb, M2.mul] at u
  grind

theorem no_natural_reverse :
    ¬ ∃ R : M2 Rat, (d.mul R).mul d = d ∧
      ∀ U V : M2 Rat, U.mul V = M2.one → V.mul U = M2.one →
        U.mul d = d.mul U → U.mul R = R.mul U := by
  rintro ⟨R,h,natural⟩
  exact shear_moves_reverse R h
    (natural shear _ stabilizer.1 stabilizer.2.1 stabilizer.2.2)

/-- With the source and target slots distinguished, the reverse is unique. -/
theorem graded_reverse (R : M2 Rat) :
    (R.a = 0 ∧ R.b = 0 ∧ R.d = 0 ∧ (d.mul R).mul d = d) ↔ R = d.tr := by
  rw [reverse_iff]
  cases R
  simp only [M2.tr, d, Nb, M2.mk.injEq]
  grind

theorem relations :
    d.mul d = ⟨0,0,0,0⟩ ∧ add (d.mul d.tr) (d.tr.mul d) = M2.one := by
  simp only [add, d, Nb, M2.mul, M2.tr, M2.one, M2.mk.injEq]
  grind

/-- The two derived matrices are exactly the project's two lifts. -/
theorem lifts :
    add d d.tr = toRat X ∧ add (d.mul d.tr) (d.tr.mul d).neg = toRat Z := by
  simp only [add, d, Nb, M2.mul, M2.tr, M2.neg, M2.mk.injEq, toRat, X, Z]
  push_cast
  grind

/-- The four words d dᵀ, d, dᵀ, dᵀ d span the entire matrix algebra.
Their coefficients are unique because the expansion recovers the four entries. -/
theorem matrix_units (a b c e : Rat) :
    add (add (scale a (d.mul d.tr)) (scale b d))
        (add (scale c d.tr) (scale e (d.tr.mul d))) = ⟨a,b,c,e⟩ := by
  simp only [add, scale, d, Nb, M2.tr, M2.mul, M2.mk.injEq]
  grind

/-- Every rational linear subspace closed under products and containing the
arrow and its reverse already contains every matrix. -/
theorem full (P : M2 Rat → Prop) (hd : P d) (hr : P d.tr)
    (sum : ∀ M N, P M → P N → P (add M N))
    (scalar : ∀ k M, P M → P (scale k M))
    (product : ∀ M N, P M → P N → P (M2.mul M N)) (M : M2 Rat) : P M := by
  obtain ⟨a,b,c,e⟩ := M
  rw [← matrix_units]
  exact sum _ _ (sum _ _ (scalar a _ (product _ _ hd hr)) (scalar b _ hd))
    (sum _ _ (scalar c _ hr) (scalar e _ (product _ _ hr hd)))

#print axioms no_natural_reverse
#print axioms graded_reverse
#print axioms relations
#print axioms lifts
#print axioms matrix_units
#print axioms full

end OneLaw.Arrow
