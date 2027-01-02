import Counts
/-! Algebra behind physical nonselection. f is the norm squared of the
unbounded part of a profile. The smooth and global arguments are in README.md. -/
namespace Selection
noncomputable section
open Counts

/-- Along uniformly composed bags a bounded linear profile has the form
a*t + b/t. Both coefficients must vanish. -/
theorem noGrowth (a b M : ℝ)
    (h : ∀ t : ℝ, 1 ≤ t → |a*t + b/t| ≤ M) : a = 0 := by
  by_contra ha
  have ap : 0 < |a| := abs_pos.mpr ha
  let t := 1 + (|M|+|b|)/|a|
  have ht : 1 ≤ t := by
    unfold t
    exact le_add_of_nonneg_right (div_nonneg (add_nonneg (abs_nonneg _) (abs_nonneg _)) ap.le)
  have tp : 0 < t := by linarith
  have small : |b/t| ≤ |b| := by
    rw [abs_div, abs_of_pos tp]
    exact div_le_self (abs_nonneg _) ht
  have bound : |a| * t ≤ M + |b| := by
    rw [← abs_of_pos tp, ← abs_mul]
    calc
      _ = |(a*t+b/t) + -(b/t)| := by ring_nf
      _ ≤ |a*t+b/t| + abs (-(b/t)) := abs_add_le _ _
      _ ≤ _ := by rw [abs_neg]; exact add_le_add (h t ht) small
  have val : |a| * t = |a| + (|M|+|b|) := by
    unfold t
    rw [mul_add, mul_one, mul_div_cancel₀ _ ap.ne']
  linarith [le_abs_self M]

theorem bounded (a b M : ℝ) (h : ∀ t : ℝ, 0 < t → |a*t+b/t| ≤ M) :
    a = 0 ∧ b = 0 := by
  refine ⟨noGrowth a b M (fun t ht => h t (by linarith)), noGrowth b a M ?_⟩
  intro t ht
  have tp : 0 < t := by linarith
  have e := h (1/t) (by positivity)
  simpa [div_eq_mul_inv, add_comm] using e

/-- W = P - H/f. a is the squared speed and b the pairing with W. -/
def force (l a b w v : ℝ) := l*(a*w-b*v)
theorem speed (l a b : ℝ) : l*(a*b-b*a) = 0 := by ring
theorem reverse (l a b w v : ℝ) : force l a (-b) w (-v) = force l a b w v := by
  unfold force; ring
theorem replication (f p h v : ℝ) (hf : f ≠ 0) :
    force 1 (-f) 0 (p-h/f) v = h-f*p := by
  unfold force
  field_simp
  ring
theorem nullPath (l b w v : ℝ) : force l 0 b w v = (-l*b)*v := by
  unfold force; ring

/-- K(p,2p) and K(p,4p) when f is the normalized within-bag mismatch. -/
def adj (f : ℝ) := 1+f/4
def far (f : ℝ) := 1+9*f/8
theorem gap (f : ℝ) :
    far f - Counts.flip (adj f) (adj f) 1 = f*(1-f)/8 := by
  unfold far adj Counts.flip; ring

def k (a b c d : ℝ) := score (a+3*b) (a-b) (a-b) (a-b) (c+3*d) (c-d) (c-d) (c-d)
theorem example_scores :
    k 15 3 30 6 = 19/16 ∧ k 30 6 60 12 = 19/16 ∧
    k 30 6 98 10 = 19/16 ∧ k 15 3 60 12 = 59/32 ∧
    k 15 3 98 10 = 233/128 ∧
    Counts.flip (19/16) (19/16) 1 = 233/128 := by
  norm_num [k, score, Counts.flip]

/-- A shared record with a hidden choice of which continuation occurs.
The question reads the first-to-last score, outside the shared record. -/
def endScore (replicate : Bool) := if replicate then k 15 3 60 12 else k 15 3 98 10
def exceeds (b : Bool) : Bool := by
  classical
  exact decide (233/128 < endScore b)

theorem noSelection (S : Set (Perp.Question Bool))
    (static : ∀ q ∈ S, q false = q true) : exceeds ∉ Perp.close S := by
  apply Counts.obstruction S false true static
  simp [exceeds, endScore, k, score]
  norm_num

end
end Selection
#print axioms Selection.bounded
#print axioms Selection.speed
#print axioms Selection.reverse
#print axioms Selection.replication
#print axioms Selection.nullPath
#print axioms Selection.gap
#print axioms Selection.example_scores
#print axioms Selection.noSelection
