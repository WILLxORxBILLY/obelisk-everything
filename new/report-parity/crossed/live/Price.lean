import Order
import Next

/-!
The question convention of Order.price_one_pair has positive-square X
and Z. Neither admissible price equates all signed right crossings.
This reading does not use the charged subspace of OneOpposite.
-/
namespace Price
open Order
set_option autoImplicit false

abbrev Word := C × Bool
def prod (β : C → C → Bool) (x y : Word) : Word :=
  (plus x.1 y.1, x.2 ^^ y.2 ^^ β x.1 y.1)

def step (β : C → C → Bool) (x a : Word) :=
  if Bc x.1 a.1 then prod β x a else x

def neg (x : Word) : Word := (x.1, !x.2)
def x : Word := (Z,false)
def a : Word := (X,false)
def y (β : C → C → Bool) := prod β x a

def L (β : C → C → Bool) := [y β,a]
def U (β : C → C → Bool) := [a,step β (y β) a]
def view (β : C → C → Bool) (w : List Word) := (w.foldl (step β) x).2

theorem flip (β : C → C → Bool) (s t : Word) :
    step β (neg s) t = neg (step β s t) := by
  unfold step neg prod
  simp only
  cases Bc s.1 t.1 with
  | false => rfl
  | true => cases s.2 <;> cases t.2 <;> cases β s.1 t.1 <;> rfl

theorem through (β : C → C → Bool) (w : List Word) (s : Word) :
    w.foldl (step β) (neg s) = neg (w.foldl (step β) s) := by
  induction w generalizing s with
  | nil => rfl
  | cons b w ih =>
    simp only [List.foldl_cons,flip,ih]

variable (β : C → C → Bool)
  (bl : ∀ u v w, β (plus u v) w = (β u w ^^ β v w))
  (br : ∀ u v w, β u (plus v w) = (β u v ^^ β u w))
  (anti : ∀ u v, (β u v ^^ β v u) = Bc u v)
  (qX : β X X = false) (qZ : β Z Z = false)

include bl br anti qX qZ in
theorem forced :
    (L β).foldl (step β) x = a ∧ (U β).foldl (step β) x = neg a := by
  rcases price_one_pair β bl br anti qX qZ with b | b
  · have eq : β = left := funext fun u => funext (b u)
    rw [eq]
    exact ⟨rfl,rfl⟩
  · have eq : β = right := funext fun u => funext (b u)
    rw [eq]
    exact ⟨rfl,rfl⟩

include bl br anti qX qZ in
theorem opposite (w : List Word) : view β (U β ++ w) = !view β (L β ++ w) := by
  obtain ⟨h,k⟩ := forced β bl br anti qX qZ
  simp only [view,List.foldl_append,h,k,through]
  rfl

include bl br anti qX qZ in
theorem separate : (Next.f22 (view β)).run (L β) ≠ (Next.f22 (view β)).run (U β) := by
  intro eq
  have h := (Next.f22_exact _ _ _).mp eq []
  rw [opposite β bl br anti qX qZ] at h
  cases e : view β (L β ++ []) <;> rw [e] at h <;> contradiction

#print axioms flip
#print axioms through
#print axioms forced
#print axioms opposite
#print axioms separate
end Price
