import Std

/- Erase an arbitrary combination of multiplicative bits from the record.
   The resulting record still determines the whole row of the square. -/
set_option autoImplicit false
namespace Square
variable {A : Type}
abbrev W (A : Type) := List A
abbrev Bit (A : Type) := W A → Bool
def add (p q : Bit A) : Bit A := fun t => p t ^^ q t
def row (v : Bit A) (x : W A) : Bit A := fun t => v (x ++ t)
def Cyclic (v : Bit A) := ∀ x y, v (x ++ y) = v (y ++ x)
def Silent (v : Bit A) := ∀ x, v (x ++ x) = false
def Mult (b : Bit A) := ∀ x y, b (x ++ y) = (b x && b y)
def Flat (d : Bit A) := ∀ p t,
  d (p ++ t) = d (t ++ p ++ t) ∧ d (t ++ p) = d (t ++ p ++ t)
def Respects (v b : Bit A) := ∀ x y, row v x = row v y → b x = b y

variable {v d f b : Bit A} {x y : W A}
theorem simple (m : Mult b) : Flat b := by
  intro p t
  rw [m p t,m (t++p) t,m t p]
  cases b p <;> cases b t <;> decide

theorem linear (a : Flat d) (c : Flat f) : Flat (add d f) := by
  intro p t
  unfold add
  rw [(a p t).1,(a p t).2,(c p t).1,(c p t).2]
  exact ⟨rfl,rfl⟩

private theorem cancel (a b c : Bool) : (a ^^ b) = (b ^^ c) → a=c := by
  cases a <;> cases b <;> cases c <;> decide

theorem square (r : Cyclic v) (q : Silent v) (h : Flat (add (row v x) (row v y))) :
    row v (x++x) = row v (y++y) := by
  funext t
  have l := (h x t).1
  have w := (h y t).2
  simp only [row,add] at l w ⊢
  have mute (z : W A) : v (z ++ (t ++ z ++ t)) = false := by
    simpa only [List.append_assoc] using q (z ++ t)
  have cross : v (y ++ (t ++ x ++ t)) = v (x ++ (t ++ y ++ t)) := by
    simpa only [List.append_assoc] using r (y ++ t) (x ++ t)
  rw [mute x,cross,Bool.false_xor] at l
  rw [mute y,Bool.xor_false] at w
  rw [← List.append_assoc x t y,r (x++t) y,← List.append_assoc y t y,
      r (y++t) y] at w
  rw [List.append_assoc x x t,List.append_assoc y y t]
  exact cancel _ _ _ (l.trans w.symm)

theorem sameBits (r : Cyclic v) (q : Silent v) (h : Flat (add (row v x) (row v y)))
    (m : Mult b) (ok : Respects v b) : b x = b y := by
  have e := ok _ _ (square r q h)
  rw [m x x,m y y,Bool.and_self,Bool.and_self] at e
  exact e

theorem faithful (r : Cyclic v) (q : Silent v) (a : Flat d) (c : Flat f)
    (eq : add (row v x) d = add (row v y) f)
    (m : Mult b) (ok : Respects v b) : b x = b y := by
  have e : add (row v x) (row v y) = add d f := by
    funext z
    have k := congrFun eq z
    unfold add at *
    revert k
    cases row v x z <;> cases row v y z <;> cases d z <;> cases f z <;> decide
  exact sameBits r q (e ▸ linear a c) m ok

#print axioms simple
#print axioms linear
#print axioms square
#print axioms faithful
end Square
