import Std

namespace Sign
-- Two coexisting sign assignments differing by an additive character.
def prod (s t cocycle : Bool) := s ^^ t ^^ cocycle
theorem transport (s t x y c : Bool) :
    prod (s ^^ x) (t ^^ y) c = (prod s t c ^^ (x ^^ y)) := by
  cases s <;> cases t <;> cases x <;> cases y <;> cases c <;> rfl

def syndrome (r a b i j : Bool) := r ^^ (a && i) ^^ (b && j)
theorem advance (r a b i j c : Bool) :
    syndrome r (a ^^ b) b i (prod j i c) =
    (syndrome r a b i j ^^ (b && c)) := by
  cases r <;> cases a <;> cases b <;> cases i <;> cases j <;> cases c <;> rfl

theorem discharge (s t u x y c : Bool) :
    (prod (s ^^ x) (t ^^ y) c ^^ (u ^^ (x ^^ y))) =
      (prod s t c ^^ u) := by
  rw [transport]
  generalize prod s t c = v
  generalize (x ^^ y) = w
  cases v <;> cases w <;> cases u <;> rfl

variable {V : Type} (plus : V → V → V) (zero : V) (chi : V → Bool)
  (trivial : chi zero = false) (linear : ∀ x y, chi (plus x y) = (chi x ^^ chi y))

include trivial linear in
theorem invisible (l : List V) :
    (l.map chi).foldr Bool.xor false = chi (l.foldr plus zero) := by
  induction l with
  | nil => exact trivial.symm
  | cons a l ih => simp only [List.map_cons, List.foldr_cons, ih, linear]

include trivial linear in
theorem closed (l : List V) (h : l.foldr plus zero = zero) :
    (l.map chi).foldr Bool.xor false = false := by
  rw [invisible plus zero chi trivial linear, h, trivial]

#print axioms transport
#print axioms advance
#print axioms discharge
#print axioms closed
end Sign
