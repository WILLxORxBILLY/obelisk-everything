import Chain
open ObeliskChain
namespace Extension
variable {W U : Type} (C : Comparison W)

-- A comparison extension which identifies every old silent sum gains no new readings.
theorem blocked (z : W) (silent : z = C.zero) (q : W)
    (sees : C.B q z = true) : False := by
  rw [silent,C.B_zero_right] at sees
  contradiction

-- Even one new product on a positive pair cannot be a comparison on ALL generated probes.
theorem no_global_product (a b : W) (hit : C.B a b = true) (p : W)
    (law : ∀ x, C.B p x = (C.B a x && C.B b x)) : False := by
  have x := law a
  have y := law b
  have z := law (C.add a b)
  rw [C.B_self] at x
  rw [C.B_self] at y
  simp only [C.B_add_right,x,y,C.B_self,C.B_symm b a,hit] at z
  contradiction

-- A binary relation among old anchors is broken exactly by an odd evaluation.
def combine (a : U → W) : List U → W
  | [] => C.zero
  | i :: l => C.add (a i) (combine a l)
def parity (t : U → Bool) : List U → Bool
  | [] => false
  | i :: l => xor (t i) (parity t l)
theorem eval_sum (a : U → W) (p : W) (t : U → Bool)
    (h : ∀ i, C.B p (a i) = t i) (l : List U) :
    C.B p (combine C a l) = parity t l := by
  induction l with
  | nil => exact C.B_zero_right p
  | cons i l e => simp only [combine,parity,C.B_add_right,h,e]

theorem must_split (a : U → W) (p : W) (t : U → Bool)
    (h : ∀ i, C.B p (a i) = t i) (l : List U) (odd : parity t l = true) :
    combine C a l ≠ C.zero :=
  fun e => blocked C _ e p ((eval_sum C a p t h l).trans odd)

-- Two extensions of the same old sum remain indistinguishable to old probes.
theorem hidden (a : U → W) (z : W)
    (silent : ∀ i, C.B (a i) z = false) (p : W) (i : U) :
    C.B (C.add p z) (a i) = C.B p (a i) := by
  rw [C.B_add_left,C.B_symm z,silent];simp
end Extension
#print axioms Extension.no_global_product
#print axioms Extension.must_split
#print axioms Extension.hidden
