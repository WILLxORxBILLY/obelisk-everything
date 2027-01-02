import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Petersen
variable {G : Type} [Group G]
def ex (x y : G) := x*y*x⁻¹*y⁻¹
theorem move (x y : G) : x*y = ex x y * y * x := by
  simp [ex,mul_assoc]
theorem alt (x y : G) : ex y x = (ex x y)⁻¹ := by
  simp [ex,mul_assoc]
theorem ex_comm (x y z : G) (p : Commute z x) (q : Commute z y) :
    Commute z (ex x y) := by
  exact ((p.mul_right q).mul_right p.inv_right).mul_right q.inv_right
theorem reroute (x y u v z : G) (sub : x = u*v) (cancel : Commute v y)
    (h : Commute z u) (k : Commute z y) : Commute z (ex x y) := by
  have eq : ex x y = ex u y := by
    rw [sub,ex,ex,mul_inv_rev, mul_assoc u v y, cancel.eq]
    simp [mul_assoc]
  rw [eq]
  exact ex_comm u y z h k
theorem endpoint (x y u v z : G) (prod : Commute x (u*v*y))
    (cu : Commute (ex x y) u) (cv : Commute (ex x y) v)
    (du : Commute (ex x v) u)
    (h : Commute z (ex x u)) (k : Commute z (ex x v)) :
    Commute z (ex x y) := by
  have eq : ex x u * ex x v * ex x y = 1 := by
    apply mul_right_cancel (b := u*v*y*x)
    calc
      _ = ex x u * ex x v * (u*v) * (ex x y*y*x) := by
        rw [mul_assoc (u*v) y x, ← mul_assoc, mul_assoc (ex x u * ex x v) (ex x y) (u*v),
          (cu.mul_right cv).eq]
        simp only [mul_assoc]
      _ = ex x u * u * (ex x v*v*x) * y := by
        rw [← move, ← mul_assoc (ex x u * ex x v) u v,
          mul_assoc (ex x u) (ex x v) u, du.eq]
        simp only [mul_assoc]
      _ = 1 * (u*v*y*x) := by
        rw [← move, ← mul_assoc, ← move,one_mul,← prod.eq]
        simp only [mul_assoc]
  have e : ex x y = (ex x u * ex x v)⁻¹ := by
    rw [← one_mul (ex x y),← inv_mul_cancel (ex x u * ex x v),mul_assoc,eq,mul_one]
  rw [e]
  exact (h.mul_right k).inv_right
theorem recovery (read : Bool → Unit) :
    ¬ ∃ f : {y : Unit // ∃ b, read b = y} → Bool, ∀ b, f ⟨read b,b,rfl⟩ = b := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read id).mp h false true (Subsingleton.elim _ _))
open Obelisk.BinarySign
theorem compiled (a b : Word 3) (v : Mask 3) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms move
#print axioms alt
#print axioms ex_comm
#print axioms reroute
#print axioms endpoint
#print axioms compiled
#print axioms recovery
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem alternate_star (x j y : G) (xx : x*x=1) (jj : j*j=1)
    (h : Commute (x*j) y) (c : Commute x j) : ex x y = ex j y := by
  have hx : x⁻¹ = x := (inv_eq_of_mul_eq_one_right xx)
  have hj : j⁻¹ = j := (inv_eq_of_mul_eq_one_right jj)
  have e : x*y*x = j*y*j := by
    calc
      _ = j*(x*j*y)*x := by
        rw [← mul_assoc j, ← mul_assoc, c.symm.eq]
        simp only [mul_assoc, jj, one_mul]
      _ = j*y*j := by
        rw [h.eq, c.eq]
        simp only [mul_assoc, xx, mul_one]
  rw [ex,ex,hx,hj,e]
#print axioms alternate_star
-- Table
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 21) 6) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

theorem row0 : check [(0, 1), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms row0
theorem row1 : check [(0, 1), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms row1
theorem row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms row2
theorem row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms row3
theorem row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms row4
theorem row5 : check [(0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row5
theorem row6 : check [(0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row6
theorem row7 : check [(0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row7
end Petersen
