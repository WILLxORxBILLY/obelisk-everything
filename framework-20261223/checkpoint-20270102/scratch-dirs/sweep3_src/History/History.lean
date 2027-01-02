import Universal
import Mathlib.Tactic.NormNum

/-!
# Three fixed probes distinguish every reduced exchange history

The three exchanges at the sides of (∞, 0, 1) act on the rational line.
In list notation the first letter acts last. A reduced list has no
adjacent repetitions. Two of the three probe outputs always lie in the
region of its first letter, so the letter can be read and undone.
-/
namespace Obelisk.History
open Universal

inductive Letter where
  | left
  | right
  | middle
  deriving DecidableEq

def probe : Letter → P
  | .left => some (-1)
  | .right => some 2
  | .middle => some (1/2)

def region : Letter → P → Prop
  | _, none => False
  | .left, some x => x < 0
  | .right, some x => 1 < x
  | .middle, some x => 0 < x ∧ x < 1

def act : Letter → P → P
  | .left, z => z.map (fun x => -x)
  | .right, z => z.map (fun x => 2-x)
  | .middle, none => some (1/2)
  | .middle, some x => if x = 1/2 then none else some (x/(2*x-1))

theorem probe_region (i : Letter) : region i (probe i) := by
  cases i <;> norm_num [probe,region]

theorem disjoint {i j : Letter} {z : P} (hi : region i z) (hj : region j z) : i = j := by
  cases z with
  | none => cases i <;> contradiction
  | some z =>
    cases i <;> cases j <;> first | rfl | simp only [region] at hi hj; linarith

theorem moves (i j : Letter) (ne : j ≠ i) (z : P) (hz : region j z) :
    region i (act i z) := by
  cases z with
  | none => cases j <;> contradiction
  | some x =>
    cases i with
    | left =>
      cases j <;> first | contradiction | simp [act,region] at hz ⊢; linarith
    | right =>
      cases j <;> first | contradiction | simp [act,region] at hz ⊢; linarith
    | middle =>
      cases j with
      | middle => contradiction
      | left =>
        change x < 0 at hz
        have hd : 2*x-1 < 0 := by linarith
        rw [act, ite_eq_right (show x ≠ 1/2 by linarith)]
        rw [← neg_div_neg_eq]
        have hp : 0 < -(2*x-1) := by linarith
        exact ⟨div_pos (by linarith) hp, (div_lt_iff₀ hp).mpr (by linarith)⟩
      | right =>
        change 1 < x at hz
        have hd : 0 < 2*x-1 := by linarith
        rw [act, ite_eq_right (show x ≠ 1/2 by linarith)]
        exact ⟨div_pos (by linarith) hd, (div_lt_iff₀ hd).mpr (by linarith)⟩

theorem twice (i : Letter) (z : P) : act i (act i z) = z := by
  cases i with
  | left => cases z <;> simp [act]
  | right => cases z <;> simp [act]
  | middle =>
    cases z with
    | none => simp [act]
    | some x =>
      by_cases h : x = 1/2
      · simp [act,h]
      have hd : 2*x-1 ≠ 0 := by intro e; apply h; linarith
      have he : x/(2*x-1) ≠ 1/2 := by
        intro e
        rw [div_eq_iff hd] at e
        linarith
      rw [act,ite_eq_right h,act,ite_eq_right he]
      have hn : 2*(x/(2*x-1))-1 ≠ 0 := by intro e; apply he; linarith
      congr 1
      rw [div_eq_iff hn]
      nlinarith only [div_mul_cancel₀ x hd]

def Reduced : List Letter → Prop
  | [] => True
  | i :: w => w.head? ≠ some i ∧ Reduced w

def run : List Letter → P → P
  | [], z => z
  | i :: w, z => act i (run w z)

/-- Only the probe in the region of the last letter need be excluded. -/
theorem ping (w : List Letter) (i : Letter) (h : Reduced (i :: w)) :
    ∃ last : Letter, ∀ j, j ≠ last → region i (run (i :: w) (probe j)) := by
  induction w generalizing i with
  | nil => exact ⟨i, fun j hj => moves i j hj _ (probe_region j)⟩
  | cons k w ih =>
    obtain ⟨last,hl⟩ := ih k h.2
    exact ⟨last, fun j hj => moves i k (fun e => h.1 (congrArg some e)) _ (hl j hj)⟩

private theorem third (i j : Letter) : ∃ k : Letter, k ≠ i ∧ k ≠ j := by
  cases i <;> cases j <;> first
    | exact ⟨.left, by decide⟩
    | exact ⟨.right, by decide⟩
    | exact ⟨.middle, by decide⟩

theorem nontrivial (i : Letter) (w : List Letter) (h : Reduced (i :: w)) :
    ∃ j, run (i :: w) (probe j) ≠ probe j := by
  obtain ⟨last,hl⟩ := ping w i h
  obtain ⟨j,hj,ji⟩ := third last i
  exact ⟨j, fun eq => ji (disjoint (probe_region j) (eq ▸ hl j hj))⟩

/-- Equality on just the three probes detects equality of reduced words. -/
theorem faithful (u v : List Letter) (hu : Reduced u) (hv : Reduced v)
    (eq : ∀ j, run u (probe j) = run v (probe j)) : u = v := by
  induction u generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons b v =>
      obtain ⟨j,hj⟩ := nontrivial b v hv
      exact (hj (eq j).symm).elim
  | cons a u ih =>
    cases v with
    | nil =>
      obtain ⟨j,hj⟩ := nontrivial a u hu
      exact (hj (eq j)).elim
    | cons b v =>
      obtain ⟨i,hi⟩ := ping u a hu
      obtain ⟨j,hj⟩ := ping v b hv
      obtain ⟨k,hki,hkj⟩ := third i j
      have ab : a = b := disjoint (hi k hki) ((eq k).symm ▸ hj k hkj)
      subst b
      refine congrArg (List.cons a) (ih v hu.2 hv.2 ?_)
      intro k
      have e := congrArg (act a) (eq k)
      simp only [run,twice] at e
      exact e

/-- Identification with the exchanges of the rooted rational system. -/
theorem system_actions (L : System) (z : P) :
    L.s none (pt 0) z = act .left z ∧
    L.s none (pt 1) z = act .right z ∧
    L.s (pt 0) (pt 1) z = act .middle z := by
  cases z with
  | none =>
    refine ⟨L.fix _ _,L.fix _ _,?_⟩
    rw [L.midpoint 0 1 (by decide)]
    simp [act,pt]
  | some x =>
    change L.s none (pt 0) (pt x) = _ ∧ L.s none (pt 1) (pt x) = _ ∧
      L.s (pt 0) (pt 1) (pt x) = _
    rw [L.root,L.root]
    refine ⟨by simp [act,pt],by simp [act,pt],?_⟩
    by_cases hx : x = (0+1)/2
    · rw [hx,L.middle 0 1 (by decide)]
      simp [act]
    · rw [L.finite 0 1 x (by decide) hx]
      rw [act,ite_eq_right (show x ≠ 1/2 by simpa using hx)]
      simp [pt]

end Obelisk.History
#print axioms Obelisk.History.faithful
#print axioms Obelisk.History.system_actions
