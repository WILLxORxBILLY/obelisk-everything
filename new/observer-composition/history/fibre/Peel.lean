import Std

/- Words are stored newest first. R pairs words and physical codes. The theorem
   allows different words to have different permitted preparations and more than
   one code per word. No finite-state hypothesis enters the separation proof. -/
namespace ExternalRecord
set_option autoImplicit false
variable {A E : Type} [DecidableEq A]

def repeats : List A → Bool
  | [] => false
  | a :: w => if w.head? = some a then !(repeats w) else repeats w

structure Monitor (A E : Type) [DecidableEq A] where
  R : List A → E → Prop
  ok : List A → A → Prop
  put : E → A → E
  emit : E → Bool
  correct : ∀ w e, R w e → emit e = repeats w
  enabled : ∀ u v e, R u e → R v e → ∀ a, ok u a → ok v a
  again : ∀ a w e, R (a :: w) e → ok (a :: w) a
  update : ∀ w e a, R w e → ok w a → R (a :: w) (put e a)

theorem sameLast (M : Monitor A E) {a b : A} {u v : List A} {e : E}
    (p : M.R (a :: u) e) (q : M.R (b :: v) e) : a = b := by
  by_cases eq : a = b
  · exact eq
  have px := M.again a u e p
  have qx := M.enabled _ _ _ p q a px
  have h : repeats (a :: a :: u) = repeats (a :: b :: v) :=
    (M.correct _ _ (M.update _ _ _ p px)).symm.trans (M.correct _ _ (M.update _ _ _ q qx))
  have k := (M.correct _ _ p).symm.trans (M.correct _ _ q)
  have neq : b ≠ a := Ne.symm eq
  have h1 : repeats (a :: a :: u) = !(repeats (a :: u)) := by
    rw [repeats]; simp
  have h2 : repeats (a :: b :: v) = repeats (b :: v) := by
    rw [repeats]; simp [neq]
  rw [h1, h2, k] at h
  cases g : repeats (b :: v) <;> simp [g] at h

/-- Even a named pop returning any valid predecessor suffices.
    Restoring the exact predecessor code would imply this premise. -/
theorem peel (M : Monitor A E) (pop : E → A → E)
    (undo : ∀ a w e, M.R (a :: w) e → M.R w (pop e a))
    {u v : List A} {e : E}
    (len : u.length = v.length) (p : M.R u e) (q : M.R v e) : u = v := by
  induction u generalizing v e with
  | nil => cases v <;> simp_all
  | cons a u ih =>
    cases v with
    | nil => simp at len
    | cons b v =>
      have hx := sameLast M p q
      subst b
      have shorter := Nat.succ.inj len
      exact congrArg (List.cons a) (ih shorter (undo a u e p) (undo a v e q))

end ExternalRecord
#print axioms ExternalRecord.sameLast
#print axioms ExternalRecord.peel
