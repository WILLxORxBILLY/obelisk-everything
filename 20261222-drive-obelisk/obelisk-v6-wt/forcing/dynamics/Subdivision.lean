import Trace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! A word of infinite order from a half step of a signed quarter turn.
The two roots here are conjugates, not independently selected branches.
The vector used to witness nonreturn need not itself be a physical state. -/
namespace Obelisk.Dynamics.Split
noncomputable section
abbrev V := ℝ × ℝ × ℝ
def F (v : V) : V := (v.1, -v.2.2, v.2.1)
def G (v : V) : V := (-v.2.1, v.1, v.2.2)
def Gi (v : V) : V := (v.2.1, -v.1, v.2.2)
def R (e c : ℝ) (v : V) : V := (e*v.1, c*(v.2.1-v.2.2), c*(v.2.1+v.2.2))
def word (f : V → V) (v : V) : V := f (F (G (f (Gi v))))

theorem halves (e c : ℝ) (he : e^2 = 1) (hc : c^2 = 1/2) (v : V) :
    R e c (R e c v) = F v := by
  simp only [R,F,Prod.mk.injEq]
  refine ⟨?_,?_,?_⟩
  · linear_combination v.1 * he
  · linear_combination -2*v.2.2 * hc
  · linear_combination 2*v.2.1 * hc

/-- Matrix action after using c²=1/2. Its trace is -1/2. -/
def W (h : ℝ) (v : V) : V :=
  (h*(v.1+v.2.2), (v.1-v.2.2)/2-h*v.2.1, (v.1-v.2.2)/2+h*v.2.1)

theorem word_eq (e c : ℝ) (hc : c^2 = 1/2) :
    word (R e c) = W (e*c) := by
  funext v
  simp only [word,R,F,G,Gi,W,Prod.mk.injEq]
  refine ⟨?_,?_,?_⟩
  · ring
  · linear_combination (v.1-v.2.2) * hc
  · linear_combination (v.1-v.2.2) * hc

def start (h : ℝ) : V := (2,-1-h,-2-3*h)
def plane (h : ℝ) (v : V) : ℝ :=
  (3/2+2*h)*v.1 + v.2.1/2 + (1/2+h)*v.2.2

theorem invariant (h : ℝ) (hh : h^2 = 1/2) (v : V) :
    plane h (W h v) = plane h v := by
  unfold plane W
  dsimp
  linear_combination (2*v.1+v.2.1+2*v.2.2)*hh

theorem step (h : ℝ) (hh : h^2 = 1/2) (v : V) (hv : plane h v = 0) :
    (W h (W h v)).1 = (-3/2)*(W h v).1 - v.1 := by
  simp only [W, plane] at *
  linear_combination hv + (v.1+v.2.1+v.2.2)*hh

theorem no_return (h : ℝ) (hh : h^2 = 1/2) (n : ℕ) (hn : 0 < n) :
    (W h)^[n] ≠ id := by
  let x (k : ℕ) := (W h)^[k] (start h)
  have hs (k : ℕ) : x (k+1) = W h (x k) := Function.iterate_succ_apply' _ _ _
  have hp (k : ℕ) : plane h (x k) = 0 := by
    induction k with
    | zero =>
      change plane h (start h) = 0
      simp only [plane,start]
      linear_combination -3*hh
    | succ m ih => rw [hs,invariant h hh,ih]
  have t1 : (x 1).1 = -3/2 := by
    change (W h (start h)).1 = -3/2
    simp only [W,start]
    linear_combination -3*hh
  have recu (k : ℕ) : (x (k+2)).1 = (-3/2)*(x (k+1)).1 - (x k).1 := by
    rw [hs (k+1),hs k]
    exact step h hh _ (hp k)
  intro heq
  apply trace_no_return (fun k => (x k).1) rfl t1 recu n hn
  change ((W h)^[n] (start h)).1 = 2
  rw [heq]
  rfl

theorem infinite_word (e c : ℝ) (he : e^2 = 1) (hc : c^2 = 1/2) (n : ℕ) (hn : 0 < n) :
    (word (R e c))^[n] ≠ id := by
  rw [word_eq e c hc]
  exact no_return (e*c) (by rw [mul_pow,he,hc,one_mul]) n hn

end
end Obelisk.Dynamics.Split
#print axioms Obelisk.Dynamics.Split.halves
#print axioms Obelisk.Dynamics.Split.infinite_word
