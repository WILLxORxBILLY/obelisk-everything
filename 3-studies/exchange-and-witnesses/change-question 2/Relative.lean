import Echo

/-!
Observe only which answers differ along each run. Different runs need
no matched initial states. The size bound concerns the whole deterministic
state, including any persistent memory influencing answers or transitions.
-/
set_option autoImplicit false
namespace ChangeQuestion.Relative
open Function

variable {P Q : Type} (a : Q → P → Bool) (F : Q → P → P)

def repeatable (q : Q) : Prop := ∀ p, a q (F q p) = a q p

/-- The two adjacent disagreements in temporal order. -/
def record (y x z : Q) (p : P) : Bool × Bool :=
  (xor (a y p) (a x (F y p)), xor (a x (F y p)) (a z (F x (F y p))))

/-- The first and last answers on YXY differ by a constant bit. -/
def fixed (y x : Q) (d : Bool) : Prop :=
  ∀ p, xor (a y p) (a y (F x (F y p))) = d

/-- Static coordinates relative to question X. -/
def code (x y z : Q) (p : P) : Bool × Bool :=
  (xor (a y p) (a x p), xor (a z p) (a x p))

def shift (u v : Bool) (w : Bool × Bool) := (xor w.1 u, xor w.2 v)

theorem shift_twice (u v : Bool) (w : Bool × Bool) : shift u v (shift u v w) = w := by
  rcases w with ⟨i,j⟩
  cases i <;> cases j <;> cases u <;> cases v <;> rfl

variable {a F} {x y z : Q} {d dY dZ : Bool}

/-- Repeating the initial question means the entire record factors
through the state just after that question. All four distinct records
therefore require four distinct states in the image of its update. -/
theorem first_onto (small : Echo.AtMostFour P) (ry : repeatable a F y)
    (full : Surjective (record a F y x z)) : Surjective (F y) := by
  let tail (p : P) := (xor (a y p) (a x p), xor (a x p) (a z (F x p)))
  have factor (p : P) : tail (F y p) = record a F y x z p := by
    simp only [tail, record, ry p]
  have onto : Surjective tail := by
    intro w
    obtain ⟨p,hp⟩ := full w
    exact ⟨F y p, (factor p).trans hp⟩
  intro q
  obtain ⟨p,hp⟩ := full (tail q)
  exact ⟨p, Echo.injective_of_onto small onto ((factor p).trans hp)⟩

/-- The repeated endpoint experiment now constrains the effect of X
on every state, since every state occurs after the initial Y. -/
theorem effect (ry : repeatable a F y) (onto : Surjective (F y))
    (test : fixed a F y x d) : ∀ p, a y (F x p) = xor (a y p) d := by
  intro p
  obtain ⟨q,rfl⟩ := onto p
  rw [ry q, ← test q]
  cases a y q <;> cases a y (F x (F y q)) <;> rfl

theorem record_code (ry : repeatable a F y)
    (ez : ∀ p, a z (F x p) = xor (a z p) dZ) (p : P) :
    record a F y x z p = shift false dZ (code a x y z (F y p)) := by
  simp only [record, shift, code, ry p, ez (F y p), Bool.xor_false]
  cases a x (F y p) <;> cases a z (F y p) <;> cases dZ <;> rfl

theorem code_onto (ry : repeatable a F y)
    (ez : ∀ p, a z (F x p) = xor (a z p) dZ)
    (full : Surjective (record a F y x z)) : Surjective (code a x y z) := by
  intro w
  obtain ⟨p,hp⟩ := full (shift false dZ w)
  rw [record_code ry ez] at hp
  have twice := congrArg (shift false dZ) hp
  rw [shift_twice, shift_twice] at twice
  exact ⟨F y p, twice⟩

theorem translation (rx : repeatable a F x)
    (ey : ∀ p, a y (F x p) = xor (a y p) dY)
    (ez : ∀ p, a z (F x p) = xor (a z p) dZ) (p : P) :
    code a x y z (F x p) = shift dY dZ (code a x y z p) := by
  have swap (u v w : Bool) : xor (xor u v) w = xor (xor u w) v := by
    cases u <;> cases v <;> cases w <;> rfl
  simp only [code, shift, rx p, ey p, ez p]
  exact Prod.ext (swap _ _ _) (swap _ _ _)

/-- Two full adjacent-disagreement records and two constant endpoint
disagreements identify the action of X in a bijective relative code.
Two applications of X restore the entire state. -/
theorem relative_return (small : Echo.AtMostFour P)
    (rx : repeatable a F x) (ry : repeatable a F y) (rz : repeatable a F z)
    (yxz : Surjective (record a F y x z)) (zxy : Surjective (record a F z x y))
    (yxy : fixed a F y x dY) (zxz : fixed a F z x dZ) :
    Surjective (F y) ∧ Surjective (F z) ∧
    (∀ p, a y (F x p) = xor (a y p) dY) ∧ (∀ p, a z (F x p) = xor (a z p) dZ) ∧
    Surjective (code a x y z) ∧ Injective (code a x y z) ∧
    (∀ p, code a x y z (F x p) = shift dY dZ (code a x y z p)) ∧
    ∀ p, F x (F x p) = p := by
  have ontoY := first_onto small ry yxz
  have ontoZ := first_onto small rz zxy
  have ey := effect ry ontoY yxy
  have ez := effect rz ontoZ zxz
  have onto := code_onto ry ez yxz
  have inj := Echo.injective_of_onto small onto
  have move := translation rx ey ez
  refine ⟨ontoY, ontoZ, ey, ez, onto, inj, move, ?_⟩
  intro p
  apply inj
  rw [move, move, shift_twice]

end ChangeQuestion.Relative

#print axioms ChangeQuestion.Relative.shift_twice
#print axioms ChangeQuestion.Relative.first_onto
#print axioms ChangeQuestion.Relative.effect
#print axioms ChangeQuestion.Relative.record_code
#print axioms ChangeQuestion.Relative.code_onto
#print axioms ChangeQuestion.Relative.translation
#print axioms ChangeQuestion.Relative.relative_return
