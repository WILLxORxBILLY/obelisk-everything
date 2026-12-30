import Std
namespace Route
set_option autoImplicit false
variable {X : Type}
/-- A square is a partial identity, with failed executions sent to z. -/
structure Guard (z : X) (a : X → X) : Prop where
  dead : a z = z
  square : ∀ x, a (a x) = x ∨ a (a x) = z

variable {z : X} {a b c : X → X}
theorem loops (ha : Guard z a) (hb : Guard z b) (x : X) :
    b (b (a (a x))) = a (a (b (b x))) := by
  rcases ha.square x with i|i <;> rcases hb.square x with j|j <;>
    simp only [i,j,ha.dead,hb.dead]

theorem mixed (ha : Guard z a) (hb : Guard z b) (hc : Guard z c) (x : X)
    (u : b (a (a x)) ≠ z) (v : c (c (b x)) ≠ z) :
    b (a (a x)) = c (c (b x)) := by
  rcases ha.square x with i | i
  · rcases hc.square (b x) with j | j
    · rw [i,j]
    · exact False.elim (v j)
  · exact False.elim (u (by rw [i,hb.dead]))

/- Moving the digit to the head and retaining the tail is injective. -/
variable {A D : Type}
def stack (r : A → D) (w : List A) : List D := (w.map r).reverse
theorem join (r : A → D) (u v : List A) :
    stack r (u ++ v) = stack r v ++ stack r u := by simp [stack]
theorem recover (r : A → D) (hr : Function.Injective r) (u v : List A)
    (h : stack r u = stack r v) : u = v := by
  have k : u.map r = v.map r := by simpa [stack] using congrArg List.reverse h
  clear h
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons a u ih =>
    cases v with
    | nil => simp at k
    | cons b v =>
      simp only [List.map_cons, List.cons.injEq] at k
      rw [hr k.1, ih v k.2]
end Route
#print axioms Route.loops
#print axioms Route.mixed
#print axioms Route.join
#print axioms Route.recover
