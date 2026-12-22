import Mathlib.Algebra.Group.Defs
import Obelisk
import Obelisk.Readings.BinarySign
namespace Incidence
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
abbrev Mask := List Nat
def adjacent (c : Mask) (x y : Nat) := (c[x]?.getD 0).testBit y
def push (c : Mask) (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::t => if x=y then t else if adjacent c x y then y :: push c x t else x :: y :: t
def normal (c : Mask) : List Nat → List Nat
  | [] => []
  | x::t => push c x (normal c t)
def value {G : Type} [Monoid G] (a : Nat → G) : List Nat → G
  | [] => 1
  | x::t => a x * value a t

variable {G : Type} [Monoid G] (a : Nat → G) (c : Mask)
theorem push_ok (inv : ∀ i, a i * a i = 1)
    (swap : ∀ i j, adjacent c i j = true → a i * a j = a j * a i) (x : Nat) (w : List Nat) :
    value a (push c x w) = a x * value a w := by
  induction w with
  | nil => rfl
  | cons y t ih =>
    rw [push,value]
    split
    · next e => subst y; rw [← mul_assoc,inv,one_mul]
    split
    · next h => rw [value,ih,← mul_assoc,← swap _ _ h,mul_assoc]
    · rfl

theorem normal_ok (inv : ∀ i, a i * a i = 1)
    (swap : ∀ i j, adjacent c i j = true → a i * a j = a j * a i) (w : List Nat) :
    value a (normal c w) = value a w := by
  induction w with
  | nil => rfl
  | cons x t ih => rw [normal,push_ok a c inv swap,ih,value]

def casesTable : List (Mask × List Nat) := [
([2019, 2019, 1788, 1788, 252, 255, 255, 255, 1795, 1807, 1807], [10, 8, 1, 9, 8, 0, 10, 9, 3, 2, 7, 6, 5, 7, 4, 3, 7, 6, 4, 2, 7, 5, 1, 0]),
([2019, 2019, 1532, 1532, 252, 255, 255, 255, 1807, 1795, 1807], [10, 9, 1, 9, 8, 0, 10, 8, 3, 2, 7, 6, 5, 7, 4, 3, 7, 6, 4, 2, 7, 5, 1, 0]),
([2019, 2019, 1532, 1532, 252, 255, 255, 255, 1807, 1795, 1807], [10, 9, 0, 9, 8, 1, 10, 8, 3, 2, 7, 6, 5, 7, 4, 3, 7, 6, 4, 2, 7, 5, 1, 0]),
([1939, 1939, 1788, 1788, 255, 252, 252, 255, 1795, 1807, 1807], [10, 8, 1, 9, 8, 0, 10, 9, 3, 2, 7, 6, 5, 4, 7, 6, 3, 7, 5, 2, 7, 4, 1, 0]),
([1939, 1939, 1532, 1532, 255, 252, 252, 255, 1807, 1795, 1807], [10, 9, 1, 9, 8, 0, 10, 8, 3, 2, 7, 6, 5, 4, 7, 6, 3, 7, 5, 2, 7, 4, 1, 0]),
([1939, 1939, 1532, 1532, 255, 252, 252, 255, 1807, 1795, 1807], [10, 9, 0, 9, 8, 1, 10, 8, 3, 2, 7, 6, 5, 4, 7, 6, 3, 7, 5, 2, 7, 4, 1, 0]),
([1949, 1766, 255, 1949, 157, 1766, 230, 255, 1801, 1835, 1835], [7, 4, 3, 10, 8, 3, 9, 8, 0, 10, 9, 5, 1, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([1949, 1510, 255, 1949, 157, 1510, 230, 255, 1835, 1801, 1835], [7, 4, 3, 10, 9, 3, 9, 8, 0, 10, 8, 5, 1, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([1437, 2022, 255, 1437, 157, 2022, 230, 255, 1835, 1826, 1835], [7, 4, 3, 10, 8, 3, 0, 10, 9, 5, 9, 8, 1, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([1693, 2022, 255, 1693, 157, 2022, 230, 255, 1826, 1835, 1835], [7, 4, 3, 10, 9, 3, 0, 10, 8, 5, 9, 8, 1, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([1949, 1510, 255, 1949, 157, 1510, 230, 255, 1835, 1801, 1835], [7, 4, 3, 10, 9, 0, 9, 8, 3, 10, 8, 5, 1, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([925, 2022, 255, 925, 157, 2022, 230, 255, 1835, 1835, 1826], [7, 4, 3, 9, 8, 3, 0, 10, 9, 1, 10, 8, 5, 7, 6, 5, 7, 6, 2, 1, 7, 4, 2, 0]),
([63, 63, 63, 63, 63, 63, 64, 128, 256, 512, 1024], [5, 4, 2, 5, 3, 1, 4, 3, 0, 2, 1, 0]),
([255, 255, 255, 255, 255, 255, 255, 255, 256, 512, 1024], [7, 6, 3, 7, 5, 2, 6, 4, 1, 5, 4, 0, 3, 2, 1, 0]),
([511, 511, 511, 511, 511, 511, 511, 511, 511, 512, 1024], [8, 6, 3, 7, 5, 2, 8, 7, 4, 1, 6, 5, 4, 0, 3, 2, 1, 0]),
([63, 63, 511, 63, 511, 511, 500, 500, 500, 512, 1024], [8, 7, 5, 8, 6, 4, 7, 6, 2, 5, 3, 1, 4, 3, 0, 2, 1, 0]),
([1023, 1023, 1023, 1023, 1023, 1023, 1023, 1023, 1023, 1023, 1024], [9, 8, 4, 9, 7, 3, 8, 6, 2, 7, 5, 1, 6, 5, 0, 4, 3, 2, 1, 0]),
([1023, 671, 1023, 671, 1023, 885, 885, 671, 885, 1023, 1024], [9, 7, 3, 7, 4, 1, 9, 8, 6, 8, 5, 2, 6, 5, 4, 0, 3, 2, 1, 0]),
([127, 127, 911, 911, 115, 883, 883, 908, 1004, 1004, 1024], [9, 7, 3, 8, 7, 2, 9, 8, 6, 5, 6, 4, 1, 5, 4, 0, 3, 2, 1, 0]),
([2047, 639, 639, 1439, 1439, 999, 999, 1529, 1529, 615, 1433], [10, 8, 4, 10, 7, 3, 8, 7, 6, 5, 0, 9, 6, 2, 9, 5, 1, 4, 3, 2, 1, 0]),
([2047, 2047, 2047, 1695, 1695, 999, 999, 2047, 999, 2047, 1695], [10, 9, 4, 10, 7, 3, 8, 6, 2, 9, 8, 5, 1, 7, 6, 5, 0, 4, 3, 2, 1, 0]),
([2047, 927, 1711, 655, 1523, 1909, 1393, 927, 1523, 1711, 1909], [9, 7, 3, 10, 9, 5, 2, 10, 8, 6, 6, 5, 4, 0, 8, 7, 4, 1, 3, 2, 1, 0]),
([255, 255, 255, 2047, 255, 255, 2047, 2047, 1992, 1992, 1992], [10, 9, 7, 10, 8, 6, 9, 8, 3, 7, 5, 2, 6, 4, 1, 5, 4, 0, 3, 2, 1, 0]),
([1151, 1151, 1935, 1935, 1139, 1139, 1139, 1932, 1932, 1932, 2047], [10, 9, 8, 9, 7, 3, 8, 7, 2, 10, 6, 5, 6, 4, 1, 5, 4, 0, 3, 2, 1, 0]),
([127, 127, 911, 911, 115, 1907, 1907, 908, 2028, 2028, 1888], [9, 7, 3, 8, 7, 2, 10, 9, 6, 10, 8, 5, 6, 4, 1, 5, 4, 0, 3, 2, 1, 0])]

theorem cancels : (casesTable.all fun t => (normal t.1 t.2).isEmpty) = true := by decide +kernel
theorem exclusion (w : List Nat) (h : (c,w) ∈ casesTable) (inv : ∀ i, a i * a i = 1)
    (swap : ∀ i j, adjacent c i j = true → a i * a j = a j * a i) :
    value a w = 1 := by
  have z : (normal c w).isEmpty = true := List.all_eq_true.mp cancels (c,w) h
  rw [← normal_ok a c inv swap,List.isEmpty_iff.mp z]
  rfl

theorem collision :
    (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Bool, ∀ b : Bool, f ⟨(),b,rfl⟩ = b) ∧
    (∃ f : Bool → Bool, ∀ b, f b = b) := by
  refine ⟨fun h => ?_,id,fun _ => rfl⟩
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms collision
#print axioms push_ok
#print axioms normal_ok
#print axioms cancels
#print axioms exclusion
end Incidence
