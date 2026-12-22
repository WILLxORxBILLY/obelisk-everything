import Std

/-! An edge supplies a representative of the pointwise difference of
its ends. Only edges from the two chosen rows to a shared probe are used.
No finiteness, counting, separation or silent row is required here. -/
set_option autoImplicit false
namespace Spread
variable {W : Type} {D : W → W → Bool} {a b c : W}

def Represents (f : W → W → Bool) (x y z : W) :=
  ∀ t, f z t = xor (f x t) (f y t)

def SameDifference (f : W → W → Bool) (a b x y : W) :=
  ∀ t, xor (f x t) (f y t) = xor (f a t) (f b t)

def EdgeClosed (f : W → W → Bool) :=
  ∀ x y, f x y = true → ∃ z, Represents f x y z

private theorem cancel_common (u v w : Bool) :
    xor (xor u w) (xor v w) = xor u v := by
  cases u <;> cases v <;> cases w <;> rfl

/-- It suffices that the first row of each ordered representation misses c.
Translate the two rows by a shared witness w. Their difference is unchanged.
The first rows, before and after translation, agree at c, so w misses c. -/
theorem misses_shared (closed : EdgeClosed D)
    (miss : ∀ x y, SameDifference D a b x y → D x c = false)
    (w : W) (aw : D a w = true) (bw : D b w = true) : D w c = false := by
  obtain ⟨x,hx⟩ := closed a w aw
  obtain ⟨y,hy⟩ := closed b w bw
  have same : SameDifference D a b x y := by
    intro t
    rw [hx t,hy t,cancel_common]
  have ac := miss a b (fun _ => rfl)
  have xc := miss x y same
  simpa only [hx c,ac,Bool.false_xor] using xc

/-- Shared Witness Theorem. Under symmetry no probe detects all three. -/
theorem no_common (sym : ∀ x y, D x y = D y x) (closed : EdgeClosed D)
    (miss : ∀ x y, SameDifference D a b x y → D x c = false) :
    ¬∃ w, D a w = true ∧ D b w = true ∧ D c w = true := by
  rintro ⟨w,aw,bw,cw⟩
  exact Bool.false_ne_true ((misses_shared closed miss w aw bw).symm.trans
    ((sym w c).trans cw))

end Spread
#print axioms Spread.misses_shared
#print axioms Spread.no_common
