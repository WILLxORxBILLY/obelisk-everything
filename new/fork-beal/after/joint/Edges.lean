import Std
/- Edges include both successor toggles and private colour exclusions.
   Routes are supplied by the finite spanning forest algorithm. -/
namespace Toggle
variable {X : Type} (E : X → X → Bool → Prop)
inductive Walk : X → X → Bool → Prop
| nil (x : X) : Walk x x false
| step {x y z : X} {b c : Bool} : Walk x y b → E y z c → Walk x z (b ^^ c)
def Fits (q : X → Bool) := ∀ x y b, E x y b → (q x ^^ q y) = b

theorem integrated (q : X → Bool) (ok : Fits E q) {x y b} (p : Walk E x y b) :
    (q x ^^ q y) = b := by
  induction p with
  | nil => simp
  | @step y z b c _ e ih =>
    rw [← ih, ← ok y z c e]
    cases q x <;> cases q y <;> cases q z <;> decide

theorem reverse (sym : ∀ x y b, E x y b → E y x b) {x y b} (p : Walk E x y b) :
    ∀ {z c}, Walk E z y c → Walk E z x (c ^^ b) := by
  induction p with
  | nil => intro z c r; simpa using r
  | @step y w b d _ e ih =>
    intro z c r
    have h := ih (.step r (sym y w d e))
    have eq : (c ^^ (b ^^ d)) = ((c ^^ d) ^^ b) := by cases c <;> cases b <;> cases d <;> decide
    rw [eq]
    exact h

theorem exact (sym : ∀ x y b, E x y b → E y x b)
    (root : X → X) (cost : X → Bool)
    (route : ∀ x, Walk E (root x) x (cost x))
    (same : ∀ x y b, E x y b → root x = root y) :
    (∃ q, Fits E q) ↔ ∀ x b, Walk E x x b → b = false := by
  constructor
  · rintro ⟨q,ok⟩ x b p
    rw [← integrated E q ok p]
    simp
  · intro loops
    refine ⟨cost, ?_⟩
    intro x y b e
    have s := route y
    rw [← same x y b e] at s
    have h := loops _ _ (reverse E sym s (.step (route x) e))
    cases a : cost x <;> cases c : cost y <;> cases b <;> simp_all

#print axioms integrated
#print axioms reverse
#print axioms exact
end Toggle
