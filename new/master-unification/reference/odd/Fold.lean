/- Independent lemmas for the odd register decoder. -/
namespace Odd

def fold (x : Bool) : List Bool → Bool
  | [] => x
  | b::bs => fold (x ^^ b) bs

theorem cat (x : Bool) (a b : List Bool) : fold x (a ++ b) = fold (fold x a) b := by
  induction a generalizing x with
  | nil => rfl
  | cons h t ih => exact ih (x ^^ h)

theorem restore (x : Bool) (a : List Bool) : fold (fold x a) a.reverse = x := by
  induction a generalizing x with
  | nil => rfl
  | cons h t ih =>
    rw [List.reverse_cons, cat, fold.eq_2 x h t, ih]
    cases h <;> cases x <;> rfl

theorem splice (x y : Bool) (a : List Bool) :
    fold (x ^^ y) a = (fold x a ^^ y) := by
  induction a generalizing x with
  | nil => rfl
  | cons h t ih =>
    rw [fold, fold, ← ih]
    cases x <;> cases y <;> cases h <;> rfl

def rep (v : Bool) : Nat → Bool
  | 0 => false
  | n+1 => rep v n ^^ v

theorem parityEven (h : Bool) (n : Nat) : rep h (2*n) = false := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [Nat.mul_succ, rep, rep, ih]
    cases h <;> rfl

theorem parityOdd (h : Bool) (n : Nat) : rep h (2*n+1) = h := by
  rw [rep,parityEven]
  cases h <;> rfl

theorem differences (h : Bool) (a : List Bool) :
    fold false (a.map (fun v => v ^^ h)) = (fold false a ^^ rep h a.length) := by
  induction a with
  | nil => rfl
  | cons v t ih =>
    rw [List.map_cons, fold, fold.eq_2 false v t, splice, ih, splice, List.length_cons,rep]
    generalize fold false t = q
    generalize rep h t.length = r
    cases q <;> cases r <;> cases v <;> cases h <;> rfl

theorem inverseFirst (h : Bool) (a : List Bool) (n : Nat) (hn : a.length = 2*n) :
    (fold false (h::a) ^^ fold false (a.map (fun v => v ^^ h))) = h := by
  rw [differences,hn,parityEven,fold,splice]
  generalize fold false a = q
  cases q <;> cases h <;> rfl

#print axioms cat
#print axioms restore
#print axioms splice
#print axioms parityEven
#print axioms parityOdd
#print axioms differences
#print axioms inverseFirst
end Odd
