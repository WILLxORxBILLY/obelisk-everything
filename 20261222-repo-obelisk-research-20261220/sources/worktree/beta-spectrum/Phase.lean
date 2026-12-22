import Std
/- Zero-support cell algebra. No dimension assumptions. -/
namespace Cell
set_option autoImplicit false
variable {G : Type} [Mul G] [OfNat G 1]
structure Laws (x y z : G) : Prop where
  assoc (a b c : G) : (a*b)*c = a*(b*c)
  left (a : G) : 1*a = a
  right (a : G) : a*1 = a
  xx : x*x = 1
  yy : y*y = 1
  zz : z*z = 1
  central (a : G) : (x*y*z)*a = a*(x*y*z)

variable (x y z : G) (h : Laws x y z)
include h
theorem square : (x*y*z)*(x*y*z) = (x*y)*(x*y) := by
  rw [h.assoc (x*y) z, ← h.central z, h.assoc (x*y) z z, h.zz, h.right]

theorem exchange : ((x*y*z)*(x*y*z))*(y*x) = x*y := by
  rw [square x y z h, h.assoc (x*y) (x*y), ← h.assoc (x*y) y, h.assoc x y y,
      h.yy, h.right, h.xx, h.right]

theorem fourth : ((x*y*z)*(x*y*z))*((x*y*z)*(x*y*z)) = 1 := by
  let t := x*y*z
  have eq : (y*x)*(y*x) = t*t := by
    calc
      _ = x*((x*y)*(x*y))*x := by
        rw [← h.assoc x (x*y) (x*y), ← h.assoc x x y, h.xx, h.left,
            h.assoc y (x*y) x, h.assoc x y x, ← h.assoc y x (y*x)]
      _ = x*(t*t)*x := by rw [square x y z h]
      _ = t*t := by
        unfold t
        rw [← h.assoc x, ← h.central x, h.assoc (x*y*z) x, ← h.central x,
            h.assoc (x*y*z) ((x*y*z)*x), h.assoc (x*y*z) x x, h.xx, h.right]
  change (t*t)*(t*t) = 1
  calc
    _ = (t*t)*((y*x)*(y*x)) := congrArg (fun a => (t*t)*a) eq.symm
    _ = 1 := by
      unfold t
      rw [← h.assoc, exchange x y z h, ← h.assoc, h.assoc x y y, h.yy, h.right, h.xx]

end Cell
#print axioms Cell.fourth
