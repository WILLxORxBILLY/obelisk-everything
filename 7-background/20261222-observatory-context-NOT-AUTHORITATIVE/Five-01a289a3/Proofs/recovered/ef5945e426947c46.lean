import Dual

/-! Factor out the comparison cell selected by a deletion. The order of
the two readings is (at x, at u) so the first generator has label 01.
Every formula below is internal to a separated comparison algebra. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {x u : W} {s : List W}

abbrev Bits := Bool × Bool
def cross (a b : Bits) : Bool := xor (a.1 && b.2) (a.2 && b.1)
def bitsPlus (a b : Bits) : Bits := (xor a.1 b.1, xor a.2 b.2)
def code (x u t : W) : Bits := (B.test t x, B.test t u)
def PerpCell (x u r : W) := B.test r x = false ∧ B.test r u = false
def shift (x u : W) (a : Bits) (t : W) : W :=
  let y := if a.1 then B.join t u else t
  if a.2 then B.join y x else y
def residual (x u t : W) : W := B.shift x u (B.code x u t) t

theorem test_shift (x u : W) (a : Bits) (t q : W) :
    B.test (B.shift x u a t) q = xor (B.test t q) (cross a (B.code x u q)) := by
  rcases a with ⟨_|_,_|_⟩ <;>
    simp [shift,cross,code,B.law,B.sym x q,B.sym u q] <;>
    cases B.test t q <;> cases B.test q x <;> cases B.test q u <;> rfl

theorem shift_twice (x u : W) (a : Bits) (t : W) :
    B.shift x u a (B.shift x u a t) = t := by
  apply B.sep
  intro q
  rw [B.test_shift,B.test_shift]
  cases B.test t q <;> cases cross a (B.code x u q) <;> rfl

theorem labels (h : B.test x u = true) :
    B.code x u x = (false,true) ∧ B.code x u u = (true,false) ∧
    B.code x u (B.join x u) = (true,true) ∧
    B.code x u (B.join x x) = (false,false) := by
  simp [code,B.law,B.diag x,B.diag u,h,B.sym u x]

theorem code_join (x u a b : W) :
    B.code x u (B.join a b) = bitsPlus (B.code x u a) (B.code x u b) := by
  simp [code,bitsPlus,B.law]

theorem code_shift (h : B.test x u = true) (a : Bits) (t : W) :
    B.code x u (B.shift x u a t) = bitsPlus (B.code x u t) a := by
  obtain ⟨cx,cu,_⟩ := B.labels h
  unfold code
  rw [B.test_shift,B.test_shift,cx,cu]
  simp [cross,bitsPlus]

theorem residual_perp (h : B.test x u = true) (t : W) :
    B.PerpCell x u (B.residual x u t) := by
  have eq := B.code_shift h (B.code x u t) t
  simp [bitsPlus,code] at eq
  exact eq

/-- Projection is linear and it forgets exactly the two cell coordinates. -/
theorem residual_join (x u a b : W) : B.residual x u (B.join a b) =
    B.join (B.residual x u a) (B.residual x u b) := by
  apply B.sep
  intro t
  unfold residual
  rw [B.law,B.test_shift,B.test_shift,B.test_shift,B.code_join,B.law]
  generalize B.code x u a = i
  generalize B.code x u b = j
  generalize B.code x u t = k
  generalize B.test a t = p
  generalize B.test b t = q
  revert p q i j k
  simp only [Bits,Prod.forall]
  decide +kernel

theorem residual_shift (h : B.test x u = true) {r : W} (hr : B.PerpCell x u r)
    (a : Bits) : B.code x u (B.shift x u a r) = a ∧
    B.residual x u (B.shift x u a r) = r := by
  have e : B.code x u (B.shift x u a r) = a := by
    rw [B.code_shift h]
    simp [bitsPlus,code,hr.1,hr.2]
  exact ⟨e, by unfold residual; rw [e,B.shift_twice]⟩

/-- Explicit inverse coordinates, with no selected basis for the remainder. -/
theorem split_bijection (h : B.test x u = true) :
    (∀ t, B.PerpCell x u (B.residual x u t) ∧
      B.shift x u (B.code x u t) (B.residual x u t) = t) ∧
    (∀ r, B.PerpCell x u r → ∀ a, B.code x u (B.shift x u a r) = a ∧
      B.residual x u (B.shift x u a r) = r) :=
  ⟨fun t => ⟨B.residual_perp h t,B.shift_twice _ _ _ _⟩,
   fun _ hr a => B.residual_shift h hr a⟩

theorem split_pairing (h : B.test x u = true) (a b : W) :
    B.test a b = xor (B.test (B.residual x u a) (B.residual x u b))
      (cross (B.code x u a) (B.code x u b)) := by
  have hp := B.residual_perp h a
  have silent : B.code x u (B.residual x u a) = (false,false) := Prod.ext hp.1 hp.2
  rw [B.sym (B.residual x u a) (B.residual x u b)]
  conv => rhs; lhs; lhs; unfold residual
  rw [B.test_shift,silent]
  simp only [cross,Bool.and_false,Bool.xor_false]
  rw [B.sym b]
  unfold residual
  rw [B.test_shift]
  change B.test a b = xor (xor (B.test a b) (cross (B.code x u a) (B.code x u b)))
    (cross (B.code x u a) (B.code x u b))
  cases B.test a b <;> cases cross (B.code x u a) (B.code x u b) <;> rfl

/-- A survivor expression is classified internally by its residual.
Every residual has two and only two old survivor representatives. -/
theorem internal_classes (span : ∀ t, B.InSpan (x :: s) t)
    (hu : B.Silent s u) (h : B.test x u = true) :
    (∀ r, B.PerpCell x u r → B.InSpan s r ∧ B.residual x u r = r) ∧
    (∀ a b, B.InSpan s a → B.InSpan s b →
      ((∀ t ∈ s, B.test t a = B.test t b) ↔ B.residual x u a = B.residual x u b)) := by
  have agree (a : W) (ha : B.InSpan s a) (t : W) (m : t ∈ s) :
      B.test t (B.residual x u a) = B.test t a := by
    have au := (B.survivor_span span hu h a).mp ha
    rw [B.sym t,B.sym t a]
    unfold residual
    rw [B.test_shift]
    simp [cross,code,hu t m,au]
  constructor
  · intro r hr
    exact ⟨(B.survivor_span span hu h _).mpr hr.2,by simp [residual,shift,code,hr.1,hr.2]⟩
  · intro a b ha hb
    constructor
    · intro eq
      apply B.spanning_sep span
      intro t m
      rcases List.mem_cons.mp m with rfl|m
      · rw [B.sym t,B.sym t (B.residual t u b),
            (B.residual_perp h a).1,(B.residual_perp h b).1]
      · rw [agree a ha t m,agree b hb t m,eq t m]
    · intro eq t m
      rw [← agree a ha t m,← agree b hb t m,eq]

end Response.Algebra
#print axioms Response.Algebra.labels
#print axioms Response.Algebra.code_join
#print axioms Response.Algebra.residual_join
#print axioms Response.Algebra.split_bijection
#print axioms Response.Algebra.split_pairing
#print axioms Response.Algebra.internal_classes
