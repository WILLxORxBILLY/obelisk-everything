import Std

namespace Section29
abbrev Word (X : Type) := X → Bool
variable {X : Type}
def add (p q : Word X) : Word X := fun i => p i ^^ q i
def sel (b : Bool) (p : Word X) : Word X := fun i => b && p i
def c (a b d e : Word X) := add (add a b) (add d e)

/-- A mixed second difference cancels the constant and first differences. -/
theorem mixed (a u v w : Word X) :
    c a (add a u) (add a v) (add (add (add a u) v) w) = w := by
  funext i
  simp only [c,add]
  cases a i <;> cases u i <;> cases v i <;> cases w i <;> rfl

theorem complete (a b d e : Word X) :
    c a b d (c a b d e) = e := by
  funext i
  simp only [c,add]
  cases a i <;> cases b i <;> cases d i <;> cases e i <;> rfl

/-- No nontrivial combination of the two directions can lie in the top span. -/
theorem separate (a b d e : Word X) (ab : a ≠ b) (ad : a ≠ d)
    (ae : a ≠ e) (bd : b ≠ d) (be : b ≠ e) (de : d ≠ e)
    (p q r : Bool)
    (h : add (sel p (add a b)) (sel q (add a d)) = sel r (c a b d e)) :
    p = false ∧ q = false := by
  cases p <;> cases q <;> cases r
  · exact ⟨rfl,rfl⟩
  · exact ⟨rfl,rfl⟩
  all_goals exfalso
  · apply ad
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide
  · apply be
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide
  · apply ab
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide
  · apply de
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide
  · apply bd
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide
  · apply ae
    funext i
    have z := congrFun h i
    simp only [add,sel,c] at z
    revert z
    cases a i <;> cases b i <;> cases d i <;> cases e i <;> decide

theorem duplicated (a b : Word X) : c a a b b = (fun _ => false) := by
  funext i
  simp [c,add]

theorem majority (p q : Nat) (mass : 4*p+3*q ≥ 231) (groups : p+q ≤ 64) :
    p ≥ 39 := by omega

end Section29
#print axioms Section29.mixed
#print axioms Section29.complete
#print axioms Section29.separate
#print axioms Section29.duplicated
#print axioms Section29.majority
