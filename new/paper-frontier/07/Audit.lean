import Std
/- Cleared units. p,q are marginal numerators and paired assignment mass
   in the same denominator d. gx, gy control the two scaled errors. -/
namespace Audit
set_option autoImplicit false
theorem reversals (d x y z w q : Int) :
    (d-w)*((d-x)*q-y*z) - (d-x)*((d-w)*q-y*z) = (w-x)*(y*z) := by grind

theorem overlap (d x y z w q err : Int) (dx : x ≤ d) (dw : w ≤ d)
    (x0 : 0 ≤ x) (w0 : 0 ≤ w) (h : 0 ≤ err)
    (first : -err ≤ (d-x)*q-y*z)
    (back : (d-w)*q-y*z ≤ err) :
    (x-w)*(y*z) ≤ 2*d*err := by
  have a := Int.mul_le_mul_of_nonneg_left first (Int.sub_nonneg.mpr dw)
  have b := Int.mul_le_mul_of_nonneg_left back (Int.sub_nonneg.mpr dx)
  have c := Int.mul_nonneg x0 h
  have e := Int.mul_nonneg w0 h
  grind

-- No factor depending on the number of rows is needed to sum the squared estimates.
theorem charge (a b c d : Int) :
    (2*a+b+2*c+d)^2 ≤ 10*((a^2+b^2)+(c^2+d^2)) := by
  have sq (x : Int) : 0 ≤ x^2 := by
    rw [Int.pow_succ,Int.pow_one]
    rcases Int.le_total 0 x with h|h
    · exact Int.mul_nonneg h h
    · have t := Int.mul_nonneg (Int.neg_nonneg.mpr h) (Int.neg_nonneg.mpr h)
      grind
  have h := sq (a-2*b)
  have i := sq (c-2*d)
  have j := sq (2*a+b-2*c-d)
  grind

theorem multiplier (T row col score : Nat) (r : 2*row ≤ T) (c : col ≤ T)
    (s : score ≤ 12^2*10*(row+col)) : score ≤ 2160*T := by omega

theorem optimizer (b t : Nat) :
    (b + 4*t)^2 * 2160 ≤ 2224*(b^2 + 540*t^2) := by
  rcases Nat.le_total b (135*t) with h|h
  · obtain ⟨u,e⟩ := Nat.exists_eq_add_of_le h
    have id : 2224*(b^2 + 540*t^2) = (b+4*t)^2*2160+64*u^2 := by grind
    omega
  · obtain ⟨u,e⟩ := Nat.exists_eq_add_of_le h
    rw [e]
    grind

-- Counting complete pairs, singleton groups, and discarded rows.
theorem packing (n complete solo bad : Nat)
    (rows : 2*complete+solo+bad=n)
    (cols : 2*(complete+solo) ≤ n) : n ≤ 2*(complete+bad) := by omega

-- Work in integer mass units. q1,q2 count the two internal diagonals
-- after normalization. Only column capacities, no incoming-tail hypothesis.
theorem balance (unit q1 q2 p1 p2 y1 y2 : Nat)
    (c1 : p1 + (unit-y2-p2) ≤ unit)
    (c2 : p2 + (unit-y1-p1) ≤ unit)
    (h1 : p1 ≤ q1 ∧ q1 ≤ p1+y1) (h2 : p2 ≤ q2 ∧ q2 ≤ p2+y2) :
    q1 ≤ q2+y1+y2 ∧ q2 ≤ q1+y1+y2 := by omega

theorem cost (n complete failed bad t D : Nat)
    (groups : n ≤ 2*(complete+bad)) (count : failed ≤ complete)
    (charge : (bad+failed)*t ≤ D) :
    n*t ≤ 2*D + 2*(complete-failed)*t := by
  have h := Nat.mul_le_mul_right t groups
  obtain ⟨extra,he⟩ := Nat.exists_eq_add_of_le count
  subst complete
  rw [Nat.add_sub_cancel_left]
  have e : 2 * (failed + extra + bad) * t = 2*((bad+failed)*t) + 2*extra*t := by grind
  omega
#print axioms reversals
#print axioms overlap
#print axioms charge
#print axioms multiplier
#print axioms optimizer
#print axioms packing
#print axioms balance
#print axioms cost
end Audit

theorem obstruction :
    82^2 < (19:Nat)^3 ∧ 1800*7^6 < (25:Nat)^6 ∧
    2025*22^6 < (1024:Nat)*25^6 ∧ 19*25 < (12:Nat)*7 + 18*22 := by decide
#print axioms obstruction
