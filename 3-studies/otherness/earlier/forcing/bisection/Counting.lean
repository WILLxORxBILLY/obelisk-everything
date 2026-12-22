import Mathlib.Data.Nat.Basic

/-!
Elementary counting for three exceptional orbits. The inputs are the
orbit-stabilizer identities and the incidence count for fixed points.
-/
namespace Obelisk.Bisection

/-- Once the first stabilizer contains a quarter-turn and its orbit has
at least six elements, the only possible orders are (4,2,3). -/
theorem orbit_count (N k r a b l m : ℕ)
    (_hn : 0 < N) (hk : 4 ≤ k) (hd : 4 ∣ k) (hr : 6 ≤ r)
    (hl : 2 ≤ l) (hm : 2 ≤ m) (hlm : l ≤ m)
    (er : N = r*k) (ea : N = a*l) (eb : N = b*m)
    (hc : r+a+b = N+2) :
    r = 6 ∧ N = 24 ∧ k = 4 ∧ l = 2 ∧ m = 3 := by
  have r4 : r * 4 ≤ N := er ▸ Nat.mul_le_mul_left r hk
  have l2 : l = 2 := by
    by_contra h
    have ha := Nat.mul_le_mul_left a (show 3 ≤ l by omega)
    have hb := Nat.mul_le_mul_left b (show 3 ≤ m by omega)
    omega
  subst l
  have m3 : m = 3 := by
    by_cases h : m = 2
    · subst m
      omega
    by_contra h'
    have hb := Nat.mul_le_mul_left b (show 4 ≤ m by omega)
    omega
  subst m
  have k4 : k = 4 := by
    by_contra h
    obtain ⟨d, hd⟩ := hd
    have hr8 := Nat.mul_le_mul_left r (show 8 ≤ k by omega)
    omega
  subst k
  omega

end Obelisk.Bisection
#print axioms Obelisk.Bisection.orbit_count
