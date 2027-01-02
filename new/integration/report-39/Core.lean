import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration39
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
def f (u v b d : Bool) := otherBit (changeBit u v) (changeBit b d)
theorem polar (a b c d i j k l : Bool) :
  otherBit (otherBit (f (xor a i) (xor b j) (xor c k) (xor d l)) (f a b c d)) (f i j k l)
    = xor (xor (a && j) (b && i)) (xor (c && l) (d && k)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases i <;> cases j <;> cases k <;> cases l <;> decide
def bin (n j : Nat) : Nat :=
  match j with
  | 0 => 1
  | m+1 => if n = 0 then 0 else (n * bin (n-1) m) / (m+1)
def residue (n j modulus : Nat) := (bin n j * 2^(n-j)) % modulus
theorem parity : 2^7 = (128 : Nat) := by decide
theorem sub : ((List.range 6).map (fun n => residue n 0 64),residue 6 2 64,residue 7 2 64) = ([1,2,4,8,16,32],48,32) := by decide
theorem cuts : [residue 17 12 256, residue 16 12 256,residue 15 8 256,residue 11 5 256] = [128,192,128,128] := by decide
theorem census : 2 + 30 + 280 + 2760 + 62464 = 2^16 := by decide
theorem descent (q r p d b : Nat) (budget : q ≤ 32) (split : 2*p ≤ q)
    (pair : 2*d ≤ p) (corner : 2*p = q → 2*d = p → 128 ≤ q)
    (transport : r ≤ p+d+b) (exterior : d ≤ 7 → b ≤ 2) :
    r ≤ 25 ∧ (r = 25 → q = 32 ∧ p = 16 ∧ d = 7 ∧ b = 2) := by omega
theorem common (m n j : Nat) (a : 18 ≤ m) (b : 18 ≤ n)
    (u : m + n ≤ 32 + j) : 4 ≤ j := by omega
theorem thin (m s : Nat) (k : m ≤ 7) (split : s = 2*m) (l : 12 ≤ s) :
    (m = 6 ∧ s = 12) ∨ (m = 7 ∧ s = 14) := by omega
theorem complexCut (r : Nat) (bound : 10*r ≤ 224) : r ≤ 22 := by omega
#print axioms descent
#print axioms polar
end Integration39
