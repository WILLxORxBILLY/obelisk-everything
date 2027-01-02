import Std
namespace Guard
set_option maxRecDepth 8000
set_option maxHeartbeats 10000000

-- Scale all posterior weights by a common positive denominator d.
theorem posterior (d p m : Nat) (a : p ≤ d) (b : m=0 → p=0)
    (c : m=1 → 256*p ≤ 255*d) :
    d ≤ 255*(d-p) + (m*d-p) := by
  by_cases e : m=0
  · specialize b e; omega
  by_cases f : m=1
  · specialize c f; rw [f, Nat.one_mul]; omega
  have h := Nat.mul_le_mul_right d (show 2 ≤ m by omega)
  omega

theorem quantum (d e : Nat) (h : d-e ≤ 255*255*e) : d ≤ 65026*e := by omega
theorem immediate (d e : Nat) (h : d ≤ 255*e+255*e) : d ≤ 510*e := by omega
theorem mix : 256*1 + (510-256)*256 = 255*256 := by decide +kernel

def graph := [288,576,1152,768,512,1025,2,1028,9,26,164]
def parity (x : Nat) : Nat :=
 ((x ^^^ (x >>> 1) ^^^ (x >>> 2) ^^^ (x >>> 3) ^^^ (x >>> 4) ^^^ (x >>> 5) ^^^
   (x >>> 6) ^^^ (x >>> 7) ^^^ (x >>> 8) ^^^ (x >>> 9) ^^^ (x >>> 10)) &&& 1)
def step (j x i : Nat) := x ^^^ (((if i=j then 1 else 0) ^^^ parity (x &&& graph[i]!)) <<< i)
def w : List Nat := [6, 1, 9, 3, 8, 0, 5, 7, 10, 1, 9, 3, 8, 0, 5, 2, 10, 1, 9, 3, 8, 0, 5, 7, 10, 1, 9, 3, 8, 0, 5, 1, 4, 9, 3, 8, 0, 5, 10, 1, 4, 9, 3, 8, 0, 5, 7, 10, 1, 4, 9, 3, 8, 0, 5, 2, 10, 6, 1, 4, 9, 3, 8, 0, 5, 7, 10, 6, 1, 4, 9, 3, 8, 0, 5, 2, 10, 6, 1, 4, 9, 3, 8, 0, 5, 7, 10, 4, 9, 3, 8, 0, 5, 1, 9, 3, 8, 0, 5, 2, 10, 4, 9, 3, 8, 0, 5, 1, 9, 3, 8, 0, 5, 6, 1, 4, 9, 3, 8, 0, 5, 10, 1, 4, 9, 3, 8, 0, 5, 7, 10, 6, 1, 4, 9, 3, 8, 0, 5, 2, 10, 4, 9, 3, 8, 0, 5, 1, 9, 3, 8, 0, 5, 2, 10]
def col (j : Nat) := w.foldl (step j) 0
theorem calibration : w.length = 155 ∧ (List.range 11).map col =
   [1181, 2, 1181, 1181, 1181, 0, 770, 1181, 576, 832, 1181] := by decide +kernel
#print axioms calibration
#print axioms posterior
#print axioms quantum
#print axioms immediate
end Guard

namespace Guard
-- At 254 active labels or fewer use sqrt(2/256) > 1/12.
theorem sqrtCut : 256 < 2*12^2 := by decide +kernel
theorem normCost : (255*13 + 1)^2 > (255^2+1)*13^2 := by decide +kernel
-- With C positive weight, inequality on the sum of branch norms
-- contradicts the available total mass.
theorem memory (C budget : Nat) (hC : C > 0)
    (low : (255*13 + 1)^2*C ≤ (255*13)^2*budget)
    (high : 255^2*budget ≤ (255^2+1)*C) : False := by
  simp only [Nat.reducePow, Nat.reduceMul, Nat.reduceAdd] at *
  omega
#print axioms memory
end Guard
