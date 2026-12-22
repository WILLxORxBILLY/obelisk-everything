import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Logic.Equiv.Basic

/-!
The real projective line as a set with two named involutions and four
marked points. An automorphism of these data can change interleaving.
No continuity, cyclic order or projectivity of the automorphism is assumed.
-/
namespace Forcing.Incidence.Counter
noncomputable section
open Classical

abbrev Point := Option ℝ  -- none is infinity

def neg : Point → Point := Option.map (fun x => -x)

def inv : Point → Point
  | none => some 0
  | some x => if x = 0 then none else some x⁻¹

theorem involutions : Function.Involutive neg ∧ Function.Involutive inv := by
  constructor
  · intro p; cases p <;> simp [neg]
  · rintro (_ | x)
    · simp [inv]
    · by_cases h : x = 0 <;> simp [inv, h]

theorem named :
    inv none = some 0 ∧ inv (some 0) = none ∧
    inv (some 1) = some 1 ∧ inv (some (-1)) = some (-1) ∧
    neg none = none ∧ neg (some 0) = some 0 ∧
    neg (some 1) = some (-1) ∧ neg (some (-1)) = some 1 := by
  norm_num [inv, neg]

def hit (x : ℝ) : Prop := |x| = 2 ∨ |x| = (2 : ℝ)⁻¹

theorem hit_neg (x : ℝ) : hit (-x) ↔ hit x := by simp [hit]

theorem hit_inv (x : ℝ) : hit x⁻¹ ↔ hit x := by
  unfold hit
  rw [abs_inv, inv_eq_iff_eq_inv, inv_inj, or_comm]

def swap (x : ℝ) : ℝ := if hit x then -x else x

theorem swap_neg (x : ℝ) : swap (-x) = -swap x := by
  by_cases h : hit x <;> simp [swap, hit_neg, h]

theorem swap_inv (x : ℝ) : swap x⁻¹ = (swap x)⁻¹ := by
  by_cases h : hit x <;> simp [swap, hit_inv, h]

theorem swap_twice (x : ℝ) : swap (swap x) = x := by
  by_cases h : hit x <;> simp [swap, hit_neg, h]

def flip : Point → Point := Option.map swap

theorem twice : Function.Involutive flip := by
  intro p
  cases p <;> simp [flip, swap_twice]

def perm : Equiv.Perm Point := ⟨flip, flip, twice, twice⟩

theorem marked :
    flip none = none ∧ flip (some 0) = some 0 ∧ flip (some 1) = some 1 ∧
    flip (some (-1)) = some (-1) := by
  norm_num [flip, swap, hit]

theorem preserves_neg : Function.Commute flip neg := by
  intro p
  cases p <;> simp [flip, neg, swap_neg]

theorem preserves_inv : Function.Commute flip inv := by
  intro p
  have hz : swap 0 = 0 := by norm_num [swap, hit]
  cases p with
  | none => simp [inv, flip, hz]
  | some x =>
    have h : swap x = 0 ↔ x = 0 := by
      simpa only [hz] using (Function.Involutive.injective swap_twice).eq_iff (a := x) (b := 0)
    by_cases e : x = 0 <;> simp [inv, flip, swap_inv, h, e, hz]

/-- The two finite points lie on opposite sides of the pair (0,∞). -/
def interleaves : Point → Point → Prop
  | some x, some y => x*y < 0
  | _, _ => False

theorem changes :
    flip (some 2) = some (-2) ∧ ¬interleaves (some 1) (some 2) ∧
      interleaves (flip (some 1)) (flip (some 2)) := by
  norm_num [flip, swap, hit, interleaves]

#print axioms involutions
#print axioms named
#print axioms twice
#print axioms marked
#print axioms preserves_neg
#print axioms preserves_inv
#print axioms changes
end
end Forcing.Incidence.Counter
