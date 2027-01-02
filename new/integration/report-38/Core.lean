import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration38
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
def recover (u v b d : Bool) :=
  changeBit (changeBit (otherBit u true) (otherBit v true))
            (changeBit (otherBit b true) (otherBit d true))
theorem repair (u v b d : Bool) :
    recover u v b d = !(u || v || b || d) := by
  cases u <;> cases v <;> cases b <;> cases d <;> decide
theorem blank (s z m r d t : Nat) (h : 6 + s ≤ m + z) (h' : z ≤ s)
    (p : m ≤ r + 1) (q : m ≤ d + 4) (f : t = r+d) (w : t ≤ 8) : m = 6 ∧ z = s := by
  omega
theorem pivots (m r d t : Nat) (hm : m = 6)
    (p : m ≤ r + 1) (q : m ≤ d + 3) (f : t = r+d) (w : t ≤ 8) :
    r = 5 ∧ d = 3 ∧ t = 8 := by omega
theorem budget (m b r d t : Nat) (p : 6+b ≤ m) (w : m ≤ r)
    (q : m ≤ d+4) (f : t = r+d) : 8 + 2*b ≤ t := by omega
theorem cut (kx kj km : Nat) (a : kx = km) (b : km ≤ kj)
    (p : kj + 1 ≤ kx + 1) : kj = km := by omega
def den (n : Nat) := n*(n-1)
def sw (n r : Nat) :=
  let m := n / r
  let t := n % r
  r*m*(m-r)+t*(2*m+1-t)
-- Used only above r^2, where subtraction is exact.
def accepts (n r : Nat) :=
  decide (96 * (32 * den n - sw n 32) * den n <
    (den n - 32 * sw n 32) * (18495 * den n - 1080 * sw n r))
theorem twirl : (decide (256*sw 1162 32 < den 1162), decide (256*sw 1163 32 > den 1163)) = (true,true) := by decide
theorem full : (accepts 6067 4, accepts 6068 4) = (true,false) := by decide
theorem square : (accepts 6116 8, accepts 6117 8) = (true,false) := by decide
theorem upper : (accepts 6149 28, accepts 6150 28) = (true,false) := by decide
theorem counts : 79387648 - 24474412 - 43611712 = 11301524 := by decide
theorem splits : 73510 + 5226 + 960 + 504 = 80200 := by decide
theorem probes : 3*16*16 = 768 := by decide
theorem prices : [7072,5000,3536,2500,1768,1250,884,625].zipIdx.all (fun (k,i) => decide (10000^2 ≤ k*k*2^(i+1))) = true := by decide
#print axioms repair
#print axioms upper
#print axioms pivots
#print axioms blank
end Integration38
