import Std
set_option autoImplicit false

namespace Radial50

/- These are consequences of a character-sum table on the actual 56.
   Assume the shell identities on functions and derive the price projector.
   No statement identifies a matrix spectrum by search inside Lean. -/

structure Shell (I : Type) where
  P : I → I
  H : (I → Int) → I → Int
  involution (i : I) : P (P i) = i
  linear (a : Int) (f g : I → Int) (i : I) :
    H (fun j => a * f j - g j) i = a * H f i - H g i
  hp (f : I → Int) (i : I) : H (fun j => f (P j)) i = -H f i
  ph (f : I → Int) (i : I) : H f (P i) = -H f i
  square (f : I → Int) (i : I) :
    H (H f) i = 64 * (f i - f (P i)) - 8 * H f i

variable {I : Type} (S : Shell I)

def K (f : I → Int) (i : I) : Int :=
  4 * (f i - f (S.P i)) - S.H f i

theorem price_odd (f : I → Int) (i : I) :
    K S f (S.P i) = -K S f i := by
  unfold K
  rw [S.involution,S.ph]
  omega

theorem cost_character (f : I → Int) (i : I) :
    S.H (K S f) i = -16 * K S f i := by
  have difference : S.H (fun j => f j - f (S.P j)) i = 2 * S.H f i := by
    have h := S.linear 1 f (fun j => f (S.P j)) i
    rw [S.hp] at h
    simp only [Int.one_mul] at h
    omega
  change S.H (fun j => 4 * (f j - f (S.P j)) - S.H f j) i = _
  rw [S.linear 4 (fun j => f j - f (S.P j)) (S.H f) i, difference,S.square]
  unfold K
  omega

theorem price_square (f : I → Int) (i : I) :
    K S (K S f) i = 24 * K S f i := by
  change 4 * (K S f i - K S f (S.P i)) - S.H (K S f) i = _
  rw [price_odd, cost_character]
  omega

theorem odd_operator_factor (f : I → Int) (odd : ∀ j, f (S.P j) = -f j)
    (i : I) : S.H (fun j => 8 * f j - S.H f j) i +
      16 * (8 * f i - S.H f i) = 0 := by
  rw [S.linear 8 f (S.H f), S.square, odd]
  omega

theorem odd_factor (h : Int) :
    (h*h + 8*h = 128) ↔ (h = -16 ∨ h = 8) := by
  have poly : (h+16)*(h-8)=h*h+8*h-128 := by grind
  have zero : (h+16)*(h-8)=0 ↔ (h+16=0 ∨ h-8=0) := Int.mul_eq_zero
  omega

theorem forced_multiplicities (p q : Nat) (dim : p+q=28)
    (tr : -16 * (p : Int) + 8 * (q : Int) = 56) : p=7 ∧ q=21 := by
  omega

end Radial50
#print axioms Radial50.price_odd
#print axioms Radial50.cost_character
#print axioms Radial50.price_square
#print axioms Radial50.odd_operator_factor
#print axioms Radial50.odd_factor
#print axioms Radial50.forced_multiplicities
