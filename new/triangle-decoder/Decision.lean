import Std
namespace Tri
inductive Tree where
| keep (i j : Nat) (a b : Bool)
| ask (q : List Nat) (left right : Tree)

def tree : Tree :=
(.ask [0, 4, 8]
 (.ask [1, 10]
 (.ask [2, 5]
 (.ask [9]
 (.keep 3 11 false false)
 (.ask [3]
 (.keep 12 13 false false)
 (.keep 6 7 false false)))
 (.ask [3]
 (.keep 6 7 false false)
 (.keep 9 11 false false)))
 (.ask [2, 12]
 (.ask [3, 5]
 (.ask [9]
 (.keep 11 13 true false)
 (.keep 11 13 false false))
 (.ask [13]
 (.keep 6 7 false false)
 (.keep 9 11 false true)))
 (.ask [3, 9]
 (.ask [5]
 (.keep 11 13 true true)
 (.keep 6 7 false false))
 (.ask [11]
 (.keep 5 13 false true)
 (.keep 5 13 false false)))))
 (.ask [9]
 (.ask [1]
 (.keep 6 7 false false)
 (.keep 2 3 false false))
 (.ask [2, 10]
 (.ask [1, 3]
 (.keep 5 11 false false)
 (.ask [5]
 (.keep 12 13 false false)
 (.keep 6 7 false false)))
 (.ask [3]
 (.keep 12 13 false false)
 (.keep 1 5 false false)))))

def port (w j : Nat) := w.testBit (j / 2)
def check (w : Nat) (live : List Nat) : Tree → Bool
| .keep i j a b =>
  i != j && live.contains i && live.contains j &&
    port w i == a && port w j == b
| .ask q l r =>
  let next := live.filter (fun i => !(q.contains i))
  let x := q.foldl (fun b i => xor b (port w i)) false
  q.all (fun i => live.contains i) && q.length == q.eraseDups.length &&
    (if x then check w next r else check w next l)

def admitted (w : Nat) :=
  !(port w 0 && port w 2) && !(port w 4 && port w 6) &&
  !(port w 8 && port w 10 && port w 12)

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem decoder : ∀ w : Fin 128, admitted w.val = true →
    check w.val (List.range 14) tree = true := by decide +kernel

theorem capacity (p t : Nat) (h : 14*p + 10*t < 38) :
    2 * 3^p * 7^t > 4^p * 8^t := by
  have hp : p = 0 ∨ p = 1 ∨ p = 2 := by omega
  have ht : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by omega
  rcases hp with h0|h0|h0 <;> rcases ht with h1|h1|h1|h1 <;>
    subst p <;> subst t <;> first | decide | omega
#print axioms decoder
#print axioms capacity
end Tri
