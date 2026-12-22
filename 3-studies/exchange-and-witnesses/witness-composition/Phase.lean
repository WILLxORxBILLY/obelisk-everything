import Root

/-! Fixed queries and two variable inputs have different expressive power.
The phase transfer is a further equivalence on pairs of witnesses. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W V : Type} (B : Algebra W) (C : Algebra V) {d : W} {e : V}

/-- An XOR test that survives moving a turn from one factor to the other
cannot detect either sign. The second operation can be an inverse turn. -/
theorem balance_blind (f : B.Witnesses d → B.Witnesses d)
    (g : C.Witnesses e → C.Witnesses e)
    (f2 : ∀ t, f (f t) = B.partner d t) (g2 : ∀ s, g (g s) = C.partner e s)
    (p : W) (q : V)
    (same : ∀ t s, (B.test (f t).val p ^^ C.test (g s).val q) =
      (B.test t.val p ^^ C.test s.val q))
    (t : B.Witnesses d) (s : C.Witnesses e) :
    B.test d p = false ∧ C.test e q = false := by
  have first := same t s
  have second := same (f t) s
  have third := same t (g s)
  rw [f2] at second
  rw [g2] at third
  change (B.test (B.join t.val d) p ^^ _) = _ at second
  change (_ ^^ C.test (C.join s.val e) q) = _ at third
  rw [B.law] at second
  rw [C.law] at third
  revert first second third
  generalize B.test t.val p = a
  generalize B.test (f t).val p = b
  generalize C.test s.val q = c
  generalize C.test (g s).val q = h
  generalize B.test d p = m
  generalize C.test e q = n
  revert a b c h m n
  decide +kernel

def projection (a t : W) := B.join t (B.flipAt a t)

theorem project_test (a t q : W) :
    B.test (B.projection a t) q = (B.test t a && B.test a q) := by
  cases h : B.test t a <;> simp [projection,flipAt,h,B.law]

/-- Two variable arguments of the very same comparison suffice to
supply the missing carry. Any common detector works. -/
theorem compare_carry {a b p : W} (ap : B.test a p = true) (bp : B.test b p = true)
    (t s : W) :
    B.test (B.projection a t) (B.projection p (B.projection b s)) =
      (B.test t a && B.test s b) := by
  rw [B.project_test,B.sym a,B.project_test,B.project_test,B.sym p a,ap,bp]
  simp

theorem carry_exists {a b : W} (ha : B.Active a) (hb : B.Active b) :
    ∃ p, ∀ t s, B.test (B.projection a t) (B.projection p (B.projection b s)) =
      (B.test t a && B.test s b) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  obtain ⟨p,_,ap,bp⟩ := B.common (P := fun _ => True) (fun _ _ _ _ => trivial)
    (x := a) (y := b) ⟨x,trivial,hx⟩ ⟨y,trivial,hy⟩
  exact ⟨p,B.compare_carry ap bp⟩

end Response.Algebra

namespace Phase
abbrev P := Bool × Bool
def zero : P := (false,false)
def turn (a : P) : P := (!a.1,a.2 ^^ a.1)
def add (a b : P) : P := (a.1 ^^ b.1, a.2 ^^ b.2 ^^ (a.1 && b.1))

theorem add_laws (a b c : P) :
    add a zero = a ∧ add a b = add b a ∧ add (add a b) c = add a (add b c) ∧
    add (turn a) b = turn (add a b) ∧ add a (turn b) = turn (add a b) := by
  revert a b c
  simp only [P,Prod.forall]
  decide +kernel

/-- If either argument may advance the same output by a quarter-turn,
the neutral value forces the entire operation, including its carry. -/
theorem add_forced (op : P → P → P) (base : op zero zero = zero)
    (left : ∀ a b, op (turn a) b = turn (op a b))
    (right : ∀ a b, op a (turn b) = turn (op a b)) (a b : P) :
    op a b = add a b := by
  have cycle (x : P) :
      x = zero ∨ x = turn zero ∨ x = turn (turn zero) ∨ x = turn (turn (turn zero)) := by
    revert x
    simp only [P,Prod.forall]
    decide +kernel
  rcases cycle a with rfl|rfl|rfl|rfl <;> rcases cycle b with rfl|rfl|rfl|rfl <;>
    simp only [left,right,base] <;> rfl

theorem no_affine_carry (p q c : Bool) :
    ¬ ∀ a b : Bool, (c ^^ (p && a) ^^ (q && b)) = (a && b) := by
  revert p q c
  decide +kernel

end Phase
#print axioms Response.Algebra.balance_blind
#print axioms Response.Algebra.compare_carry
#print axioms Response.Algebra.carry_exists
#print axioms Phase.add_laws
#print axioms Phase.add_forced
#print axioms Phase.no_affine_carry
