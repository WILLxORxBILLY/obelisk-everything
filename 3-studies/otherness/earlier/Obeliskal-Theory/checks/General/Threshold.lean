import Necessary
import Seeds

/-!
For any natural counts d and m the six optional XOR pairs are freely
selectable exactly above the two thresholds. The formula (3*m+1)/2 uses
natural integer division, i.e. the ceiling of 3*m/2.
-/
set_option autoImplicit false
namespace OthernessThreshold

theorem sufficient {d m : Nat} (hm : 3 ≤ m) (hd : 1 + (3*m+1)/2 ≤ d) : Free d m := by
  by_cases odd : m % 2 = 1
  · let n := (m-3)/2
    let t := d-(6+3*n)
    have seed := free_step (free_step free3 double_step n) constant_step t
    have dEq : 6 + n*3 + t*1 = d := by unfold t n; omega
    have mEq : 3 + n*2 + t*0 = m := by unfold t n; omega
    rwa [dEq,mEq] at seed
  · let n := (m-4)/2
    let t := d-(7+3*n)
    have seed := free_step (free_step free4 double_step n) constant_step t
    have dEq : 7 + n*3 + t*1 = d := by unfold t n; omega
    have mEq : 4 + n*2 + t*0 = m := by unfold t n; omega
    rwa [dEq,mEq] at seed

/-- All 64 optional supports at a common pair record. -/
theorem threshold (d m : Nat) : Free d m ↔ 3 ≤ m ∧ 1 + (3*m+1)/2 ≤ d :=
  ⟨necessary,fun ⟨hm,hd⟩ => sufficient hm hd⟩

def size (b : Bag) := sum4 (fun i => sum4 (fun j => sum4 (b i j)))

theorem size_formula {b : Bag} {d m : Nat} (h : Legal b d m) : size b = 4*d+12*m := by
  have ht : ∀ i j, sum4 (b i j) = target d m i j := fun i j => (h.1 i j).1
  unfold size
  simp only [ht]
  unfold sum4 target
  simp
  <;> omega

theorem minimum (d m : Nat) (h : Free d m) :
    60 ≤ 4*d+12*m ∧ (4*d+12*m = 60 ↔ d = 6 ∧ m = 3) := by
  obtain ⟨a,b⟩ := necessary h
  omega

theorem ratio (m : Nat) : Free (3*m) m ↔ 3 ≤ m := by
  rw [threshold]
  omega

theorem ratio_minimum (m : Nat) (h : Free (3*m) m) :
    72 ≤ 4*(3*m)+12*m ∧ (4*(3*m)+12*m = 72 ↔ m = 3) := by
  have hm := (ratio m).mp h
  omega

theorem attaining : Free 6 3 ∧ Free 9 3 ∧ Free 12 4 :=
  ⟨free3,(ratio 3).mpr (by decide), (ratio 4).mpr (by decide)⟩

#print axioms sufficient
#print axioms threshold
#print axioms size_formula
#print axioms minimum
#print axioms ratio
#print axioms ratio_minimum
#print axioms attaining
end OthernessThreshold
