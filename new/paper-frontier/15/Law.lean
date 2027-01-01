import Std
namespace Guarded
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 12000000

-- Independent row reduction. Five discovered vectors, restricted to the five
-- Core probes. Distinct mixtures differ by a nonzero mixture.
def mix (i : Nat) : Nat :=
  ((i%2)*46) ^^^ ((i/2%2)*804) ^^^ ((i/4%2)*163) ^^^
  ((i/8%2)*480) ^^^ ((i/16%2)*277)
theorem minor : ∀ i : Fin 32, i.val ≠ 0 → (mix i.val &&& 47) ≠ 0 := by decide +kernel
def row (i : Nat) : Nat :=
   (46 >>> i)%2 + 2*((804 >>> i)%2) + 4*((163 >>> i)%2) + 8*((480 >>> i)%2)
theorem dual : ∀ i j : Fin 10, row i.val = row j.val → i = j := by decide +kernel

-- Spoke count after the odd closed walk and equality obstruction.
theorem forkBound (L w t m extra : Nat) (odd : t%2 = 1)
    (noOne : t ≠ 1) (price : 2*t+2*w+2*m+extra ≤ L)
    (even : L%2 = 0) (bad : t=3 → 0 < extra) :
    8+2*(w+m) ≤ L := by omega

-- For two extremes of the winding vector, all pair separations
-- incident to at least one of them already cost 4(n-1).
def dist (u v : Int) : Int := if u ≥ v then u-v else v-u
def charge (a b : Int) (xs : List Int) : Int :=
  ((xs.map (fun x => dist a x + dist x b)).sum + dist a b)
theorem ring (a b : Int) (xs : List Int) (pos : a ≥ 2) (neg : b ≤ -2) :
    charge a b xs ≥ 4*((xs.length : Int)+1) := by
  unfold charge
  induction xs with
  | nil => simp [dist,show a ≥ b by omega]; omega
  | cons x xs ih =>
    have h : dist a x + dist x b ≥ 4 := by
      unfold dist
      split <;> split <;> omega
    simp only [List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one]
    omega

-- Total price. Adding broom depth i+1 adds two edges of
-- price 8+2i and i edges with total i*(8+2i)+i*(i+1).
def total : Nat → Nat
 | 0 => 0
 | i+1 => total i + (i+2)*(8+2*i)+i*(i+1)
theorem bill (m : Nat) : total m + 2*m = m*m*m + 5*m*m + 12*m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [total]
    -- use semiring normalization to avoid truncated subtraction
    have t : total m + 2*m + ((m+2)*(8+2*m)+m*(m+1)+2) =
        (m+1)*(m+1)*(m+1)+5*(m+1)*(m+1)+12*(m+1) := by
      rw [ih]
      grind
    omega
#print axioms minor
#print axioms dual
#print axioms forkBound
#print axioms ring
#print axioms bill
end Guarded
