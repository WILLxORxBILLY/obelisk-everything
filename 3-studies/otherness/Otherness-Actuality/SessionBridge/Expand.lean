import Bridge
namespace Expand
set_option maxHeartbeats 10000000
set_option maxRecDepth 4096
abbrev J := Fin 16
def D : J → J → Bool := ![![false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],![false,false,true,true,true,true,true,true,false,false,false,true,true,false,false,false],![false,true,false,true,true,true,false,false,true,true,false,true,false,true,false,false],![false,true,true,false,true,false,true,false,true,false,true,true,false,false,true,false],![false,true,true,true,false,false,false,true,false,true,true,true,false,false,false,true],![false,true,true,false,false,false,true,true,true,true,false,false,true,true,false,false],![false,true,false,true,false,true,false,true,true,false,true,false,true,false,true,false],![false,true,false,false,true,true,true,false,false,true,true,false,true,false,false,true],![false,false,true,true,false,true,true,false,false,true,true,false,false,true,true,false],![false,false,true,false,true,true,false,true,true,false,true,false,false,true,false,true],![false,false,false,true,true,false,true,true,true,true,false,false,false,false,true,true],![false,true,true,true,true,false,false,false,false,false,false,false,true,true,true,true],![false,true,false,false,false,true,true,true,false,false,false,true,false,true,true,true],![false,false,true,false,false,true,false,false,true,true,false,true,true,false,true,true],![false,false,false,true,false,false,true,false,true,false,true,true,true,true,false,true],![false,false,false,false,true,false,false,true,false,true,true,true,true,true,true,false]]
def op : J → J → J := ![![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],![1,0,5,6,7,2,3,4,15,14,13,12,11,10,9,8],![2,5,0,8,9,1,15,14,3,4,12,13,10,11,7,6],![3,6,8,0,10,15,1,13,2,12,4,14,9,7,11,5],![4,7,9,10,0,14,13,1,12,2,3,15,8,6,5,11],![5,2,1,15,14,0,8,9,6,7,11,10,13,12,4,3],![6,3,15,1,13,8,0,10,5,11,7,9,14,4,12,2],![7,4,14,13,1,9,10,0,11,5,6,8,15,3,2,12],![8,15,3,2,12,6,5,11,0,10,9,7,4,14,13,1],![9,14,4,12,2,7,11,5,10,0,8,6,3,15,1,13],![10,13,12,4,3,11,7,6,9,8,0,5,2,1,15,14],![11,12,13,14,15,10,9,8,7,6,5,0,1,2,3,4],![12,11,10,9,8,13,14,15,4,3,2,1,0,5,6,7],![13,10,11,7,6,12,4,3,14,15,1,2,5,0,8,9],![14,9,7,11,5,4,12,2,13,1,15,3,6,8,0,10],![15,8,6,5,11,3,2,12,1,13,14,4,7,9,10,0]]
def inc (i : Bridge.I) : J := ⟨i.val,by have := i.isLt; omega⟩
theorem preserves : ∀ x y, D (inc x) (inc y) = Bridge.B x y ∧
    (Bridge.B x y = true → op (inc x) (inc y) = inc (Bridge.third x y)) := by decide +kernel
theorem separated : ∀ x y, (∀ p, D x (inc p) = D y (inc p)) → x = y := by decide +kernel
theorem total : ∀ x y z, op (op x y) z = op x (op y z) ∧
    D (op x y) z = (D x z ^^ D y z) := by decide +kernel
theorem oneNew : ∀ x y : J, 11 ≤ x.val → 11 ≤ y.val → x ≠ y →
    ∃ i, D x (inc i) = true ∧ op x (inc i) = y := by decide +kernel
theorem generated : ∀ x : J, ∃ i j, op (inc i) (inc j) = x := by decide +kernel
end Expand
#print axioms Expand.preserves
#print axioms Expand.separated
#print axioms Expand.total
#print axioms Expand.oneNew
#print axioms Expand.generated
