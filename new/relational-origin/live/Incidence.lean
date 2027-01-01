import Std

namespace Incidence

-- c,d are the two coefficients in the grade dependence, x,y any component.
def pair (c d x y : Bool) := (c && x) ^^ (d && y)

theorem relation (c d x y : Bool) :
    pair (c ^^ d) d x (y ^^ x) = pair c d x y := by
  cases c <;> cases d <;> cases x <;> cases y <;> rfl

-- x and y are the q values. The final lifted bit is !q. Outside summands are arbitrary.
def weight (outside c d x y : Bool) := outside ^^ pair c d (!x) (!y)

theorem defect (outside c d x y hit : Bool) :
    weight outside (c ^^ d) d x (y ^^ x ^^ hit) =
    (weight outside c d x y ^^ (d && !hit)) := by
  cases outside <;> cases c <;> cases d <;> cases x <;> cases y <;> cases hit <;> rfl

theorem birth (x y hit : Bool) :
    ((!x) ^^ (!y) ^^ (!(x ^^ y ^^ hit))) = !hit := by
  cases x <;> cases y <;> cases hit <;> rfl

inductive Walk : Bool → Bool → List Bool → Prop
| idle (a : Bool) : Walk a a []
| step (rest c d x y hit b : Bool) (l : List Bool)
    (tail : Walk (weight rest (c ^^ d) d x (y ^^ x ^^ hit)) b l) :
    Walk (weight rest c d x y) b ((d && !hit) :: l)
| quiet (a b : Bool) (l : List Bool) (tail : Walk a b l) : Walk a b (false :: l)

def parity : List Bool → Bool
| [] => false
| a :: l => a ^^ parity l

theorem telescope {a b l} (w : Walk a b l) : b = (a ^^ parity l) := by
  induction w with
  | idle a => cases a <;> rfl
  | step rest c d x y hit b l _ ih =>
      rw [ih, defect, parity, Bool.xor_assoc]
  | quiet a b l _ ih => simpa [parity] using ih

theorem necessary {l} (w : Walk false true l) : parity l = true := by
  simpa using (telescope w).symm

theorem evens {l} (w : Walk false false l) : parity l = false := by
  simpa using (telescope w).symm

section
variable {V : Type} (plus : V → V → V) (b : V → V → Bool)
  (lin : ∀ a x y, b a (plus x y) = (b a x ^^ b a y))
  (symm : ∀ a x, b a x = b x a) (alt : ∀ a, b a a = false)
  (assoc : ∀ a x y, plus (plus a x) y = plus a (plus x y))
  (undo : ∀ a x, plus a (plus a x) = x)

include lin symm alt assoc undo in
theorem wedge (a x y : V) (ax : b a x = true) (ay : b a y = true) (xy : b x y = false) :
    b y (plus a x) = true ∧ b a (plus (plus a x) y) = false ∧
    plus a (plus (plus a x) y) = plus x y ∧
    plus a (plus x y) = plus (plus a x) y := by
  constructor
  · rw [lin, symm y a, symm y x, ay, xy]; rfl
  constructor
  · rw [lin, lin, alt, ax, ay]; rfl
  rw [assoc, undo]
  exact ⟨rfl,rfl⟩
end

-- Physical alternatives in a single visible offer fibre, including same-profile copies.
variable {S A : Type}
def sound (possible : S → A → Prop) (good : S → A → Prop) (s : S) :=
  (∃ a, possible s a) ∧ ∀ a, possible s a → good s a

theorem noSubstitute {possible good : S → A → Prop} {s : S} {a : A}
    (h : sound possible good s) (ok : possible s a) (bad : ¬ good s a) : False :=
  bad (h.2 a ok)

theorem noDecoder {obs : S → A} {paid : S → Bool} {x y : S}
    (same : obs x = obs y) (different : paid x ≠ paid y) :
    ¬ ∃ f : A → Bool, ∀ s, f (obs s) = paid s := by
  rintro ⟨f,h⟩
  exact different ((h x).symm.trans ((congrArg f same).trans (h y)))

#print axioms relation
#print axioms defect
#print axioms necessary
#print axioms evens
#print axioms wedge
#print axioms noSubstitute
#print axioms noDecoder
end Incidence
