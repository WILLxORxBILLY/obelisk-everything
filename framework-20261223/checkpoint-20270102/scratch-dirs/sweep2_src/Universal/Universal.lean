import Root
import Recurrence
import Mathlib.Tactic.FieldSimp

/-!
# All distinct anchor pairs are forced on the rational model
The inverse and the finite-anchor fraction are conclusions. No Möbius
action or preservation of cross-ratios is a hypothesis of System.
-/
namespace Universal
namespace System
variable (L : System)

theorem inverse (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) :
    L.J t x = t^2 / x :=
  Forcing.Recurrence.formula L.J (fun y _ => L.fixed y) L.step L.nz L.companion L.odd t x ht hx

theorem middle (a b : ℚ) (h : a ≠ b) :
    L.s (pt a) (pt b) (pt ((a+b)/2)) = none := by
  rw [← L.midpoint a b h, L.twice]

theorem finite (a b x : ℚ) (hab : a ≠ b) (hx : x ≠ (a+b)/2) :
    L.s (pt a) (pt b) (pt x) = pt (((a+b)*x - 2*a*b)/(2*x-a-b)) := by
  let t := (a-b)/2
  let u := (a+b)/2
  let y := x-u
  have ht : t ≠ 0 := by unfold t; intro e; apply hab; linarith
  have hy : y ≠ 0 := sub_ne_zero.mpr hx
  have hd : 2*x-a-b ≠ 0 := by intro e; apply hx; linarith
  have h := L.translate t u y
  rw [show t+u=a by unfold t u; ring, show -t+u=b by unfold t u; ring,
      show y+u=x by unfold y; ring,L.jPt ht hy,L.inverse t y ht hy,L.shift_pt] at h
  rw [h]
  congr 1
  rw [eq_div_iff hd, show t^2/y + u = (t^2+u*y)/y by rw [add_div,mul_div_cancel_right₀ _ hy],
    div_mul_eq_mul_div,div_eq_iff hy]
  unfold y t u
  ring

/-- Agreement on the whole operation for distinct anchors, including the
point at infinity, rather than merely on the named quadruple. -/
theorem unique (K : System) (a b x : P) (h : a ≠ b) : L.s a b x = K.s a b x := by
  have top (U : System) (c : ℚ) (z : P) :
      U.s none (pt c) z = z.map (fun u => 2*c-u) := by
    cases z
    · exact U.fix _ _
    · exact U.root _ _
  cases a with
  | none =>
    cases b with
    | none => contradiction
    | some b => exact (top L b x).trans (top K b x).symm
  | some a =>
    cases b with
    | none =>
      rw [L.sym,K.sym]
      exact (top L a x).trans (top K a x).symm
    | some b =>
      have hab : a ≠ b := fun eq => h (congrArg some eq)
      cases x with
      | none => exact (L.midpoint _ _ hab).trans (K.midpoint _ _ hab).symm
      | some x =>
        by_cases hx : x = (a+b)/2
        · subst x; exact (L.middle _ _ hab).trans (K.middle _ _ hab).symm
        · exact (L.finite _ _ _ hab hx).trans (K.finite _ _ _ hab hx).symm

/-- Apply the rule to the same three inputs in the three distinct roles. -/
theorem first (L : System) :
    L.s none (pt 0) (pt 1) = pt (-1) ∧
    L.s none (pt 1) (pt 0) = pt 2 ∧
    L.s (pt 0) (pt 1) none = pt (1/2) := by
  rw [L.root,L.root,L.midpoint _ _ (by decide)]
  norm_num
end System
end Universal
#print axioms Universal.System.inverse
#print axioms Universal.System.finite
#print axioms Universal.System.unique
#print axioms Universal.System.first

