import Std
set_option autoImplicit false
namespace Distinction
variable {X Y : Type}
inductive Walk (E : X → X → Prop) : Nat → X → X → Prop where
  | nil (x : X) : Walk E 0 x x
  | cons {n : Nat} {x y z : X} : E x y → Walk E n y z → Walk E (n+1) x z

variable {E : X → X → Prop} {f : X → Y} {u : Y → Y}
def iter (u : Y → Y) : Nat → Y → Y
  | 0, a => a
  | n+1, a => iter u n (u a)
theorem transport (h : ∀ x y, E x y → f y = u (f x)) {x y : X} {n : Nat}
    (w : Walk E n x y) : f y = iter u n (f x) := by
  induction w with
  | nil => rfl
  | cons e _ ih => rw [ih,h _ _ e]; rfl

theorem forced (h : ∀ x y, E x y → f y = u (f x))
    (inj : ∀ a b, u a = u b → a = b)
    (p : X → X) (n : Nat) (sync : ∀ x, Walk E n x (p x))
    (x y : X) (eq : p x = p y) : f x = f y := by
  have cancel : ∀ k a b, iter u k a = iter u k b → a = b := by
    intro k
    induction k with
    | zero => exact fun _ _ t => t
    | succ _ ih => exact fun a b t => inj a b (ih _ _ t)
  apply cancel n
  rw [← transport h (sync x), ← transport h (sync y), eq]

theorem factor (h : ∀ x y, E x y → f y = u (f x))
    (inj : ∀ a b, u a = u b → a = b)
    (p : X → X) (n : Nat) (sync : ∀ x, Walk E n x (p x))
    (idem : ∀ x, p (p x) = p x) : ∀ x, f x = f (p x) :=
  fun x => forced h inj p n sync x (p x) (idem x).symm

theorem projector (t : X → X) (h : ∀ x, iter t 10 x = iter t 6 x) (x : X) :
    iter t 8 (iter t 8 x) = iter t 8 x := by
  calc
    _ = iter t 10 (iter t 6 x) := rfl
    _ = iter t 6 (iter t 6 x) := h _
    _ = iter t 10 (iter t 2 x) := rfl
    _ = iter t 8 x := h _
#print axioms factor
#print axioms projector
end Distinction
