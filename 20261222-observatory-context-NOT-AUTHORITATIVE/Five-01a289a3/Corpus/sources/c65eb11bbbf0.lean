import Std
set_option autoImplicit false
namespace Nine
def pair : Bool → Bool := Bool.not

-- The identical exchange table admits both truth values of an extra bit.
structure Extension where
  mate : Bool → Bool
  law : ∀ a b, mate a = b ↔ a ≠ b
  active : Bool

def extend (choice : Bool) : Extension := ⟨pair, by decide, choice⟩

theorem independent :
    (extend true).mate = (extend false).mate ∧
    (extend true).active ≠ (extend false).active := by exact ⟨rfl, by decide⟩

-- Multiply the final three normalized null contractions by 25.
def readings (u x y z a b c d e f : Int) : Prop :=
  u + 2*x + a = 0 ∧ u - 2*x + a = 0 ∧
  u + 2*y + b = 0 ∧ u - 2*y + b = 0 ∧
  u + 2*z + c = 0 ∧ u - 2*z + c = 0 ∧
  25*u + 30*x + 40*y + 9*a + 16*b + 24*d = 0 ∧
  25*u + 30*x + 40*z + 9*a + 16*c + 24*e = 0 ∧
  25*u + 30*y + 40*z + 9*b + 16*c + 24*f = 0

theorem kernel (u x y z a b c d e f : Int)
    (h : readings u x y z a b c d e f) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ a = -u ∧ b = -u ∧ c = -u ∧
    d = 0 ∧ e = 0 ∧ f = 0 := by
  unfold readings at h
  omega

def eight (u x y z a b c d e : Int) : Prop :=
  u + 2*x + a = 0 ∧ u - 2*x + a = 0 ∧
  u + 2*y + b = 0 ∧ u - 2*y + b = 0 ∧
  u + 2*z + c = 0 ∧ u - 2*z + c = 0 ∧
  25*u + 30*x + 40*y + 9*a + 16*b + 24*d = 0 ∧
  25*u + 30*x + 40*z + 9*a + 16*c + 24*e = 0

theorem missed :
    eight 0 0 0 0 0 0 0 0 0 ∧ ¬ readings 0 0 0 0 0 0 0 0 0 1 := by unfold eight readings; decide

-- Integer coordinates stand for a common rescaling of rational data.
theorem distinguish (x y u v : Int) (p : 4*x = 4*u) (q : 4*y = 4*v) :
    x = u ∧ y = v := by omega

-- No crossed order on a strictly ordered focus pair.
theorem order (a b c d : Int) (h : (a ≤ b ∧ c ≤ d) ∨ (b ≤ a ∧ d ≤ c))
    (lt : c < d) : a ≤ b := by omega
end Nine
#print axioms Nine.independent
#print axioms Nine.kernel
#print axioms Nine.missed
#print axioms Nine.distinguish
#print axioms Nine.order
