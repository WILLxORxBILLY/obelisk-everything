import Quotient
namespace Blueprint18.Pivots
open Blueprint18
set_option autoImplicit false

variable {A I J : Type}
abbrev Vec (A : Type) := A → Bool
def add (v w : Vec A) : Vec A := fun i => v i ^^ w i
def unit : Vec A := fun _ => true

/-- Remove pivot coordinates a and b on the two level sets of x. -/
def reduce (x : Vec A) (a b : A) (y : Vec A) : Vec A :=
  fun i => y i ^^ (if x i then y a else y b)

theorem zeros (x y : Vec A) (a b : A) (ha : x a = true) (hb : x b = false) :
    reduce x a b y a = false ∧ reduce x a b y b = false := by
  simp [reduce,ha,hb]

theorem decomposition (x y : Vec A) (a b : A) :
    reduce x a b y =
      (if y b then (if y a then add y unit else add (add y x) unit)
       else (if y a then add y x else y)) := by
  funext i
  cases ha : y a <;> cases hb : y b <;> cases hi : x i <;>
    simp [reduce,ha,hb,hi,add,unit]

variable {g : Vec A → Vec A → Bool}
    (F : Chart I add g unit) (G : Chart J add g unit)

theorem eliminate (x y z : Vec A) (a b : A) :
    delta F G x (reduce x a b y) z = delta F G x y z := by
  have h := bothRadicals F G x z
  rw [decomposition]
  cases h1 : y a <;> cases h2 : y b <;> simp [additive,h.1,h.2]

theorem sandwich (x y z : Vec A) (a b : A) :
    delta F G x (reduce x a b y) (reduce x a b z) = delta F G x y z := by
  rw [eliminate,swap,eliminate,swap]

variable [DecidableEq A]
def axis (a : A) : Vec A := fun i => decide (i = a)

/-- Entries of the transported rows off the two pivots. -/
theorem rows (x : Vec A) (a b i : A) (h : a ≠ b) (ia : i ≠ a) (ib : i ≠ b) :
    reduce x a b (axis a) i = x i ∧
    reduce x a b (axis b) i = (!x i) ∧
    ∀ j, j ≠ a → j ≠ b → reduce x a b (axis j) i = axis j i := by
  refine ⟨?_,?_,?_⟩
  · simp [reduce,axis,ia,Ne.symm h]
  · cases e : x i <;> simp [reduce,axis,ib,h,e]
  · intro j ja jb
    simp [reduce,axis,Ne.symm ja,Ne.symm jb]

#print axioms zeros
#print axioms decomposition
#print axioms sandwich
#print axioms rows
end Blueprint18.Pivots
