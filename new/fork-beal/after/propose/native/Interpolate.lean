import Init
set_option autoImplicit false

namespace Interpolate

abbrev Vec (I : Type) := I → Bool
variable {I J R : Type}

def add (x y : Vec I) : Vec I := fun i => x i ^^ y i

def zero : Vec I := fun _ => false

def total (φ : R → Vec I) : List R → Vec I
  | [] => zero
  | t :: ts => add (φ t) (total φ ts)

def Linear (F : Vec I → Vec J) : Prop :=
  ∀ x y, F (add x y) = add (F x) (F y)

theorem atZero {F : Vec I → Vec J} (lin : Linear F) : F zero = zero := by
  have h := lin zero zero
  have z : add (zero : Vec I) zero = zero := rfl
  rw [z] at h
  exact h.trans (by funext i; simp [add, zero])

/-- Lists encode arbitrary choices of XOR summands, repetitions allowed. -/
theorem interpolate {φ : R → Vec I} {observed : R → Vec J} {F : Vec I → Vec J}
    (lin : Linear F) (ts : List R) (ok : ∀ t ∈ ts, observed t = F (φ t)) :
    total observed ts = F (total φ ts) := by
  induction ts with
  | nil => exact (atZero lin).symm
  | cons t ts ih =>
    rw [total, total, lin, ok t (by simp), ih (by intro x hx; exact ok x (by simp [hx]))]

/-- Two independent runs need only agree with one common extension on their respective live rows. -/
theorem single {φ : R → Vec I} {observed : R → Vec J} {F : Vec I → Vec J}
    (lin : Linear F) (xs ys : List R)
    (hx : ∀ t ∈ xs, observed t = F (φ t))
    (hy : ∀ t ∈ ys, observed t = F (φ t))
    (same : total φ xs = total φ ys) : total observed xs = total observed ys := by
  rw [interpolate lin xs hx, interpolate lin ys hy, same]

def hold (i : I) (w : Vec J) (x : Vec I) : Vec J := fun j => x i && w j

theorem holdLinear (i : I) (w : Vec J) : Linear (hold i w) := by
  intro x y
  funext j
  simp only [hold,add]
  cases x i <;> cases y i <;> cases w j <;> decide

/-- The constant coordinate of φ makes the number of summands odd. -/
theorem preserved {φ : R → Vec I} {observed : R → Vec J} (i : I)
    (constant : ∀ t, φ t i = true) (x : R) (w : Vec J)
    (ts : List R) (heavy : ∀ t ∈ ts, observed t = w)
    (anchor : total φ ts = φ x) : total observed ts = w := by
  have h : ∀ t ∈ ts, observed t = hold i w (φ t) := by
    intro t ht
    rw [heavy t ht]
    funext j
    simp [hold,constant]
  rw [interpolate (holdLinear i w) ts h, anchor]
  funext j
  simp [hold,constant]

/-- The program can use any decomposition even when the heavy rows are unknown. -/
theorem recover {φ : R → Vec I} {observed : R → Vec J} {F : Vec I → Vec J}
    (lin : Linear F) (i : I) (constant : ∀ t, φ t i = true)
    (x : R) (w : Vec J) (xs ys : List R)
    (hx : ∀ t ∈ xs, observed t = F (φ t))
    (hy : ∀ t ∈ ys, observed t = F (φ t))
    (heavy : ∀ t ∈ ys, observed t = w)
    (a : total φ xs = φ x) (b : total φ ys = φ x) : total observed xs = w :=
  (single lin xs ys hx hy (a.trans b.symm)).trans (preserved i constant x w ys heavy b)

#print axioms atZero
#print axioms interpolate
#print axioms single
#print axioms holdLinear
#print axioms preserved
#print axioms recover

end Interpolate
