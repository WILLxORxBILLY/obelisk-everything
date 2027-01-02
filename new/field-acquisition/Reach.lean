import Std
namespace Reach

-- Terminal rank r is visible at the old rows when all k charges survive.
theorem oldProjection (h k r actual : Nat)
    (large : h+k ≤ actual) (transport : actual ≤ k+r)
    (small : r ≤ h) : r = h ∧ actual = h+k := by omega

-- At the failed lift the visible rank is p. The suffix rows absorb
-- all but at most p dimensions of the narrow displacement.
theorem suffix (m k t p s a lost : Nat) (before : k+1 ≤ t)
    (clock : t+s = m) (kernel : lost ≤ p)
    (old : k+p ≤ a+lost) (fresh : k+a ≤ s) : 3*k+1 ≤ m := by omega

theorem oneColumn (u r x : Bool) (allowed : (u && x && !r) = false) :
    let beta := (u || r) ^^ (u && x)
    (u && (true ^^ x ^^ beta)) = false ∧
    (r ^^ (u && x) ^^ (beta && r)) = false := by
  cases u <;> cases r <;> cases x <;> revert allowed <;> decide

theorem matchCell (x t : Bool) :
    (((x ^^ t) ^^ (!x)) && t) = false := by
  cases x <;> cases t <;> decide

theorem firstTest (u x : Bool) (hit : u = true → x = true) :
    (u && (true ^^ x)) = false := by
  cases u <;> cases x <;> simp_all

theorem forceCell (u g v : Bool) (on : u = true)
    (pass : ((!u) || (true ^^ g ^^ v)) = true) : g = v := by
  cases u <;> cases g <;> cases v <;> simp_all

theorem forceSum (g v : Bool) (same : g = v)
    (pass : (g ^^ v) = true) : False := by
  cases g <;> cases v <;> simp_all

theorem pivot (u q : Bool) (active : u = true → q = true) :
    ((u && q) ^^ u) = false := by
  cases u <;> cases q <;> simp_all

theorem oneSlot (full cut left : Nat)
    (kept : full ≤ cut+1)
    (joint : left ≤ full) : left ≤ cut+1 := by omega

theorem cost (m l w : Nat) (fit : 2*l+w ≤ m+2) (tight : m < 2*l+w) :
    9*l+2*w ≤ 2*m+4+5*l ∧ 2*m+4+5*l ≤ 9*l+2*w+2 := by omega

#print axioms oldProjection
#print axioms suffix
#print axioms oneColumn
#print axioms matchCell
#print axioms firstTest
#print axioms forceCell
#print axioms forceSum
#print axioms pivot
#print axioms oneSlot
#print axioms cost
end Reach
