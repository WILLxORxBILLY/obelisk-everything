import History
import Mathlib.Algebra.Group.Int.Units

/-!
# Two fixed rational probes suffice

The three columns for −1, 2 and 1/2 start as (−1,1), (2,1) and their sum.
The first two are congruent modulo three and have determinant −3. Each
exchange preserves the congruence and reverses the determinant. A word
fixing both projective directions must therefore use the same sign on
both columns, so it fixes the direction of the sum as well.
-/
namespace Obelisk.History
open Universal

abbrev Col := ℤ × ℤ

def step : Letter → Col → Col
  | .left, (p,q) => (-p,q)
  | .right, (p,q) => (2*q-p,q)
  | .middle, (p,q) => (p,2*p-q)

/-- Homogeneous incidence avoids division, even for a probe visiting infinity. -/
def fits (u : Col) : P → Prop
  | none => u.2 = 0
  | some z => (u.1 : ℚ) = z * u.2

theorem step_fits (i : Letter) (u : Col) (z : P) (h : fits u z) :
    fits (step i u) (act i z) := by
  obtain ⟨p,q⟩ := u
  cases z with
  | none =>
    change q = 0 at h
    subst q
    cases i <;> norm_num [fits,step,act]; ring
  | some x =>
    change (p : ℚ) = x * q at h
    cases i with
    | left => simp [fits,step,act,h]
    | right => simp [fits,step,act,h]; ring
    | middle =>
      rw [act]
      split
      · rename_i he
        rw [he] at h
        change 2*p-q = 0
        have hh : 2*(p : ℚ)-q = 0 := by linarith
        exact_mod_cast hh
      · rename_i he
        change (p : ℚ) = x / (2*x-1) * (↑(2*p-q : ℤ) : ℚ)
        push_cast
        have hn : 2*x-1 ≠ 0 := by intro e; apply he; linarith
        rw [h,div_mul_eq_mul_div,eq_div_iff hn]
        ring

def colRun : List Letter → Col → Col
  | [], u => u
  | i :: w, u => step i (colRun w u)

theorem run_fits (w : List Letter) (u : Col) (z : P) (h : fits u z) :
    fits (colRun w u) (run w z) := by
  induction w with
  | nil => exact h
  | cons i w ih => exact step_fits i _ _ ih

theorem col_add (w : List Letter) (u v : Col) :
    colRun w (u + v) = colRun w u + colRun w v := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    simp only [colRun,ih]
    cases i <;> apply Prod.ext <;> simp [step] <;> ring

def invariant (u v : Col) : Prop :=
  u.1 % 3 = v.1 % 3 ∧ u.2 % 3 = v.2 % 3 ∧
    (u.1*v.2-u.2*v.1 = 3 ∨ u.1*v.2-u.2*v.1 = -3)

theorem preserved (i : Letter) {u v : Col} (h : invariant u v) :
    invariant (step i u) (step i v) := by
  obtain ⟨p,q⟩ := u
  obtain ⟨r,s⟩ := v
  simp only [invariant] at h
  obtain ⟨a,b,d⟩ := h
  cases i <;> simp only [invariant,step] <;>
    refine ⟨by omega,by omega,?_⟩ <;>
    rcases d with d|d
  all_goals first | left; linarith | right; linarith

theorem inv_run (w : List Letter) : invariant (colRun w (-1,1)) (colRun w (2,1)) := by
  induction w with
  | nil => norm_num [invariant,colRun]
  | cons i w ih => exact preserved i ih

private theorem pin {u v : Col} (h : invariant u v) (hu : fits u (probe .left))
    (hv : fits v (probe .right)) (z : P) (hz : fits (u+v) z) :
    z = probe .middle := by
  obtain ⟨p,q⟩ := u
  obtain ⟨r,s⟩ := v
  change (p : ℚ) = -1 * q at hu
  change (r : ℚ) = 2 * s at hv
  have hp : p = -1 * q := by exact_mod_cast hu
  have hr : r = 2 * s := by exact_mod_cast hv
  subst p
  subst r
  obtain ⟨_,cong,det⟩ := h
  change q % 3 = s % 3 at cong
  change -1*q*s-q*(2*s) = 3 ∨ -1*q*s-q*(2*s) = -3 at det
  have pm : q*s = 1 ∨ q*s = -1 := by
    rcases det with d|d
    · right; linarith
    · left; linarith
  rw [Int.mul_eq_one_iff_eq_one_or_neg_one, Int.mul_eq_neg_one_iff_eq_one_or_neg_one] at pm
  have eq : q = s := by omega
  have unit : s = 1 ∨ s = -1 := by omega
  subst q
  cases z with
  | none => rcases unit with rfl | rfl <;> norm_num [fits] at hz
  | some x =>
    change some x = some (1/2 : ℚ)
    congr 1
    rcases unit with rfl|rfl <;> norm_num [fits] at hz <;> linarith

theorem fixes_third (w : List Letter)
    (ha : run w (probe .left) = probe .left)
    (hb : run w (probe .right) = probe .right) :
    run w (probe .middle) = probe .middle := by
  have a := run_fits w (-1,1) (probe .left) (by norm_num [fits,probe])
  have b := run_fits w (2,1) (probe .right) (by norm_num [fits,probe])
  have c := run_fits w ((-1,1) + (2,1)) (probe .middle) (by norm_num [fits,probe])
  rw [ha] at a
  rw [hb] at b
  rw [col_add] at c
  exact pin (inv_run w) a b _ c

theorem run_append (u v : List Letter) (z : P) :
    run (u ++ v) z = run u (run v z) := by
  induction u with
  | nil => rfl
  | cons i u ih => simp only [List.cons_append,run,ih]

theorem undo (u : List Letter) (z : P) : run u.reverse (run u z) = z := by
  induction u with
  | nil => rfl
  | cons i u ih => simp only [List.reverse_cons,run_append,run,twice,ih]

/-- Two readings distinguish every pair of reduced words, without a length bound. -/
theorem two_faithful (u v : List Letter) (hu : Reduced u) (hv : Reduced v)
    (ha : run u (probe .left) = run v (probe .left))
    (hb : run u (probe .right) = run v (probe .right)) : u = v := by
  have h := fixes_third (v.reverse ++ u)
    (by rw [run_append,ha,undo]) (by rw [run_append,hb,undo])
  rw [run_append] at h
  have hm := congrArg (run v) h
  have rev := undo v.reverse (run u (probe .middle))
  rw [List.reverse_reverse] at rev
  rw [rev] at hm
  exact faithful u v hu hv fun j => by cases j <;> assumption

end Obelisk.History

#print axioms Obelisk.History.fixes_third
#print axioms Obelisk.History.two_faithful
