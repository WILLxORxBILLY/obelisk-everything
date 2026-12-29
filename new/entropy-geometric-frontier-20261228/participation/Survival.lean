import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! Zero hypotheses on input weights. -/
set_option autoImplicit false
namespace ParticipationLaw

variable {I J : Type}

/-- An old actor may be known only through its answers on attainable
targets and observable probes. -/
def dead (a : I → Bool) (b : J → Bool) : Prop :=
  (∀ i, a i = false) ∨ (∀ j, b j = false)

theorem actor_iff (a c : I → Bool) (b d : J → Bool) :
    (∀ i j, (a i && b j) = (c i && d j)) ↔
      (dead a b ∧ dead c d) ∨ (a = c ∧ b = d) := by
  have null (s : I → Bool) (t : J → Bool) :
      dead s t ↔ ∀ i j, (s i && t j) = false := by
    constructor
    · rintro (h|h) i j <;> simp [h]
    · intro h
      by_cases z : ∀ i, s i = false
      · exact Or.inl z
      push Not at z
      obtain ⟨i,hi⟩ := z
      exact Or.inr fun j => by simpa [Bool.eq_true_of_not_eq_false hi] using h i j
  constructor
  · intro eq
    by_cases z : dead a b
    · exact Or.inl ⟨z,(null c d).mpr fun i j => (eq i j).symm.trans ((null a b).mp z i j)⟩
    rw [null] at z
    push Not at z
    obtain ⟨i,j,h⟩ := z
    have ab := Bool.eq_true_of_not_eq_false h
    have cd := (eq i j).symm.trans ab
    simp only [Bool.and_eq_true] at ab cd
    exact Or.inr ⟨funext fun k => by simpa [ab.2,cd.2] using eq k j,
      funext fun k => by simpa [ab.1,cd.1] using eq i k⟩
  · rintro (⟨u,v⟩ | ⟨rfl,rfl⟩) i j
    · exact ((null a b).mp u i j).trans ((null c d).mp v i j).symm
    · rfl

/-- One adjacent replacement. x and y compare positively, z = x+y.
The same prefix and suffix cancel when the reading is additive. -/
theorem slot_equal (x y z : ℝ) (p : x+y=z+x) (q : z+x=y+z) :
    x = y ∧ y = z := by constructor <;> linarith

def fire (r : Bool) (x : ℝ) : ℝ := if r then x else 0

def crossing (x y z : ℝ) : Prop :=
  ∀ r s : Bool, fire (r ^^ s) x + fire s y = fire s z + fire r x

theorem fire_zero (x y z : ℝ) (p : crossing x y z) (q : crossing z x y) :
    x = 0 ∧ y = 0 ∧ z = 0 := by
  have u := p false true
  have v := p true true
  have w := q true true
  simp [fire] at u v w
  constructor
  · linarith
  constructor <;> linarith

/-- Gluing over all reachable words. No equality of costs of
different components assumed. -/
inductive Link (pair : I → I → Prop) (a : I) : I → Prop
  | here : Link pair a a
  | next {b c} : Link pair a b → pair b c → Link pair a c

theorem constant_on_component (w : I → ℝ) (pair : I → I → Prop)
    (tests : ∀ i j, pair i j → ∃ k,
      w i + w j = w k + w i ∧ w k + w i = w j + w k)
    {a b : I} (chain : Link pair a b) : w a = w b := by
  induction chain with
  | here => rfl
  | next _ h ih =>
    obtain ⟨_,p,q⟩ := tests _ _ h
    exact ih.trans (slot_equal _ _ _ p q).1

#print axioms actor_iff
#print axioms slot_equal
#print axioms fire_zero
#print axioms constant_on_component
end ParticipationLaw
