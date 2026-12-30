import Init

/- An integral cycle need not be a single feasible difference.
   Given a decomposition of the two augmented tables, equality of all
   answers transfers to this cycle. The combinatorial existence proof
   for the decomposition is in INTEGER.md. -/
namespace Blueprint.Integral
variable {E : Type}
abbrev Cells (E : Type) := E → Nat

def value (es : List E) (f x : Cells E) := (es.map fun e => f e * x e).sum
def columns (xs : List (Cells E)) : Cells E := fun e => (xs.map (· e)).sum

theorem add (es : List E) (f x y : Cells E) :
    value es f (fun e => x e + y e) = value es f x + value es f y := by
  induction es with
  | nil => rfl
  | cons e l ih =>
    simp only [value, List.map_cons, List.sum_cons, Nat.mul_add] at *
    rw [ih]
    omega

theorem batch (xs : List (Cells E)) (es : List E) (f : Cells E) :
    value es f (columns xs) = (xs.map (value es f)).sum := by
  induction xs with
  | nil =>
    simp [value, columns]
    induction es <;> simp_all
  | cons x xs ih =>
    change value es f (fun e => x e + columns xs e) = _
    rw [add, ih]
    rfl

def same (parity : Bool) (a b : Nat) : Prop :=
  if parity then a % 2 = b % 2 else a = b

theorem flat (xs : List (Cells E)) (es : List E) (f : Cells E)
    (p : Bool) (k : Nat) (h : ∀ x ∈ xs, same p (value es f x) k) :
    same p (value es f (columns xs)) (xs.length * k) := by
  rw [batch]
  induction xs with
  | nil => cases p <;> simp [same]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    rw [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
    cases p <;> simp only [same, Bool.false_eq_true, ↓reduceIte] at * <;> omega

theorem cycle_test (es : List E) (f plus minus : Cells E)
    (xs ys : List (Cells E)) (len : xs.length = ys.length)
    (balance : ∀ e, columns xs e + plus e = columns ys e + minus e)
    (p : Bool) (k : Nat)
    (hx : ∀ x ∈ xs, same p (value es f x) k)
    (hy : ∀ y ∈ ys, same p (value es f y) k) :
    same p (value es f plus) (value es f minus) := by
  have h := congrArg (value es f) (funext balance)
  rw [add, add] at h
  have a := flat xs es f p k hx
  have b := flat ys es f p k hy
  rw [len] at a
  cases p <;> simp only [same, Bool.false_eq_true, ↓reduceIte] at a b ⊢ <;> omega

/-- A two-by-two matrix with fixed margins is constant on a target
    if the two diagonal target sums coincide. -/
theorem square (a b c d t u : Nat) (h : a+d=b+c) (m : Nat)
    (ht : t ≤ m) (hu : u ≤ m) :
    (a+d)*t + (b+c)*(m-t) = (a+d)*u + (b+c)*(m-u) := by
  rw [h, ← Nat.left_distrib, ← Nat.left_distrib, Nat.add_sub_of_le ht, Nat.add_sub_of_le hu]

#print axioms add
#print axioms batch
#print axioms flat
#print axioms cycle_test
#print axioms square
end Blueprint.Integral
