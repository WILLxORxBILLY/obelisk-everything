import Std
set_option autoImplicit false
namespace PairReceiver
abbrev W := BitVec 6
abbrev Labels := Fin 4
def dot (a b : W) : Bool :=
  let x := a &&& b
  x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5]
def bank (i : Labels) : List W :=
  match i.val with
  | 0 => [1,2,4,8,16,32,16,16]
  | 1 => [14,13,11,7,16,32,16,16]
  | 2 => [1,2,8,11,31,47,52,59]
  | _ => [1,2,4,7,31,47,55,56]
def app (i : Labels) (a b : W) : W :=
  (bank i).foldl (fun w v => if dot a v && dot b v then w ^^^ v else w) 0
def first (i : Labels) (a b z : W) := dot z (app i a b)
def next (i j : Labels) (a b z : W) := dot z (app j a (app i a b))
def code (i : Labels) := (first i 57 17 11,first i 53 20 7)
def reply (i j : Labels) := (next i j 57 17 11,next i j 53 20 7)
def sCode (i : Labels) := (first i 22 59 15,first i 22 59 35)
def other (i j : Labels) := (next i j 22 59 15,next i j 22 59 35)
def good (i j : Labels) := i = j ∧ i.val < 2

set_option maxHeartbeats 2500000
set_option maxRecDepth 50000
theorem recover : ∀ i j, code i = code j → i=j := by decide
theorem second : ∀ i j, reply i j = code j := by decide
theorem long_exact : ∀ i j, (code i = reply i j ∧
    first i 22 59 35 = next i j 22 59 35) ↔ good i j := by
  intro i j
  rw [second]
  by_cases same : i=j
  · subst j
    simp only [good, true_and]
    exact (by decide : ∀ k : Labels, (first k 22 59 35 = next k k 22 59 35) ↔ k.val < 2) i
  have ne : code i ≠ code j := fun h => same (recover i j h)
  simp [good,ne,same]
theorem short_first : ∀ i j, sCode i = sCode j → i=j := by decide
theorem short_exact : ∀ i j, sCode i = other i j ↔ good i j := by
  unfold good
  decide
theorem switched : ∀ i j, code i = reply i j ↔ i=j := by
  intro i j
  rw [second]
  exact ⟨recover i j, fun h => congrArg code h⟩
#print axioms recover
#print axioms second
#print axioms long_exact
#print axioms short_first
#print axioms short_exact
#print axioms switched
end PairReceiver
