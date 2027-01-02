import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration34
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
theorem charged : (1 ^^^ 8 ^^^ (97:Nat)) = 104 := by decide
theorem diagonal : 50*2916 = 145800 := by decide
theorem four : 136*136 - 1 = 18495 := by decide
theorem upper : 39*(64+39) = 4017 := by decide
theorem lower : 40*(64+40) = 4160 := by decide
theorem total : 8*4*2 = 64 := by decide
theorem obstruction : 64%128 = 64 := by decide
theorem fourth (t a b c : Bool) (h : (t ^^ a ^^ b ^^ c) = false)
    (u : a = true) (v : b = true) (w : c = true) : t = true := by
  cases t <;> simp_all
theorem affine (t u v : Bool) :
    (t ^^ (t ^^ u) ^^ (t ^^ v) ^^ (t ^^ u ^^ v)) = false := by
  cases t <;> cases u <;> cases v <;> decide
theorem hit (a b : Bool) : ((a ^^ b) ^^ (a && b)) = (a || b) := by
  cases a <;> cases b <;> decide
theorem skew (q : Nat) (h : 4096 ≤ q*(64+q)) : 40 ≤ q := by
  apply Classical.byContradiction
  intro s
  have c := Nat.mul_le_mul (show q ≤ 39 by omega) (show 64+q ≤ 103 by omega)
  omega
theorem mixed (q a b : Nat) (h : q ≤ 32) (p : 8*a ≤ q) (n : 8*b ≤ q)
    (r : 256 ≤ q*(a+b)) : q = 32 ∧ a = 4 ∧ b = 4 := by
  have i := Nat.mul_le_mul h (Nat.le_refl (a+b))
  have j := Nat.mul_le_mul (Nat.le_refl q) (show a+b ≤ 8 by omega)
  omega
theorem rotation (t r m : Nat) (h : m ≥ 6) (f : m ≤ r+1) (g : m+r ≤ t+4) : 7 ≤ t := by omega
#print axioms skew
#print axioms mixed
#print axioms tokens
end Integration34
