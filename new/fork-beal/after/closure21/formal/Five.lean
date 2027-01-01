import Kernel

/- Five-state example. Product-free arbitrary-width rows have affine parity. -/
set_option autoImplicit false
namespace Repair21.Example

abbrev X := Fin 5

def a (i : X) : Bool := decide (i = 3 ∨ i = 4)
def b (i : X) : Bool := decide (i = 2 ∨ i = 4)
def target (i : X) := decide (i = 4)
def now (i : X) := (a i,b i)
def repair (i : X) := a i && b i

/-- False selects turn, true selects produce on the given five profiles. -/
def jump (prod : Bool) (i : X) : X :=
  if i = 1 then 2 else if i = 2 then 1 else if prod then 0 else i
def go (prod : Bool) (_ : Unit) (i : X) := some (jump prod i)

theorem step : ∀ i, jump false (jump false i) = i := by decide

theorem exact_repair : ∀ i, repair i = target i ∧ repair (jump false i) = repair i ∧
    repair (jump true i) = false := by decide

theorem least_static : ∀ i j, now i = now j → target i = target j := by decide

theorem fails (prod : Bool) : ¬Ready (go prod) target now := by
  intro h
  have hh : ∀ t, (go t () 0).map now ≠ (go t () 1).map now := by decide
  exact hh prod ((h (x:=0) (y:=1) rfl).2 ())

theorem serves : Ready (fun t i => some (jump t i)) target repair := by
  intro i j e
  refine ⟨(exact_repair i).1.symm.trans (e.trans (exact_repair j).1),?_⟩
  rintro (_|_)
  · exact congrArg some ((exact_repair i).2.1.trans (e.trans (exact_repair j).2.1.symm))
  · exact congrArg some ((exact_repair i).2.2.trans (exact_repair j).2.2.symm)

def row (p q c : Bool) (i : X) := c ^^ (p && a i) ^^ (q && b i)

theorem obstruction {J : Type} (p q c : J → Bool) (prod : Bool) :
    ¬ Ready (go prod) target (fun i j => row (p j) (q j) (c j) i) := by
  let w := fun i j => row (p j) (q j) (c j) i
  intro h
  have h01 : w 0 = w 1 := rfl
  have h02 : w 0 = w 2 := by
    cases prod <;> exact Option.some.inj ((h h01).2 ())
  have rect : ∀ p q c : Bool, row p q c 0 = row p q c 2 → row p q c 3 = row p q c 4 := by
    decide
  have h34 : w 3 = w 4 := funext (fun j => rect _ _ _ (congrFun h02 j))
  exact (by decide : target 3 ≠ target 4) (h h34).1

#print axioms step
#print axioms exact_repair
#print axioms least_static
#print axioms fails
#print axioms serves
#print axioms obstruction
end Repair21.Example
