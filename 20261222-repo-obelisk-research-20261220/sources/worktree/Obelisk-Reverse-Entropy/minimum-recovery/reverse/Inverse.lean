import Entropy
import ObeliskV6.Analysis.Information.UnreadEntropy

/-! Inverse entropy measurements. Input: the three real biases and the
uniform comparison protocol. The direct Born rule is not used. -/
namespace Reverse
open Real Balance RelationalEntropy Pooled
open ObeliskV6.Analysis.Information
noncomputable section

def read (v u : Raw) := bits (Balance.mismatch fair v u)

theorem formula (v u : Raw) : read v u = FormEntropy.shannon (dot v u / 3) / log 2 := by
  have e := contrast_formula fair v u
  unfold contrast at e
  unfold read bits FormEntropy.shannon
  have k : Balance.mismatch fair v u = (1-dot v u/3)/2 := by
    simp only [fair,dot] at e ⊢
    linarith
  rw [k]

theorem full (v u : Raw) : read v u = 1 ↔ dot v u = 0 := by
  rw [read,max_bit]
  have e := contrast_formula fair v u
  unfold contrast at e
  simp only [fair,dot] at e ⊢
  constructor <;> intro h <;> linarith

theorem inverse (v w u : Raw) (hv : |dot v u| ≤ 3) (hw : |dot w u| ≤ 3) :
    read v u = read w u ↔ dot v u = dot w u ∨ dot v u = -dot w u := by
  have pos : log 2 ≠ 0 := (log_pos (by norm_num : (1:ℝ)<2)).ne'
  have even (x : ℝ) : FormEntropy.shannon (x/3) = FormEntropy.shannon (|x|/3) := by
    rcases abs_cases x with ⟨h,_⟩|⟨h,_⟩
    · rw [h]
    · rw [h,neg_div,BlochBall.shannon_neg]
  rw [formula,formula,div_left_inj₀ pos,even,even (dot w u)]
  constructor
  · intro h
    have t := FormEntropy.shannon_strictAnti.injOn
      (show |dot v u|/3 ∈ Set.Icc (0:ℝ) 1 from ⟨by positivity,by linarith⟩)
      (show |dot w u|/3 ∈ Set.Icc (0:ℝ) 1 from ⟨by positivity,by linarith⟩) h
    exact abs_eq_abs.mp (by linarith)
  · intro h
    rw [abs_eq_abs.mpr h]

def legal (v : Raw) := v.x^2 + v.y^2 + v.z^2 ≤ 1
def sameRaySign (v w : Raw) :=
  (v.x=w.x ∧ v.y=w.y ∧ v.z=w.z) ∨ (v.x= -w.x ∧ v.y= -w.y ∧ v.z= -w.z)

theorem bound3 {v u : Raw} (hv : legal v) (hu : legal u) : |dot v u| ≤ 3 := by
  unfold legal at *
  unfold dot
  rw [abs_le]
  constructor
  · nlinarith [sq_nonneg (v.x+u.x),sq_nonneg (v.y+u.y),sq_nonneg (v.z+u.z)]
  · nlinarith [sq_nonneg (v.x-u.x),sq_nonneg (v.y-u.y),sq_nonneg (v.z-u.z)]

/- Same two oblique references used as the preceding tie counterexample. -/
set_option maxHeartbeats 1000000 in
theorem five {v w : Raw} (hv : legal v) (hw : legal w) :
    (read v ex = read w ex ∧ read v ey = read w ey ∧ read v ez = read w ez ∧
      read v Tie.n = read w Tie.n ∧ read v Tie.s = read w Tie.s) ↔ sameRaySign v w := by
  have inv (u : Raw) (hu : legal u) := inverse v w u (bound3 hv hu) (bound3 hw hu)
  rw [inv ex (by norm_num [legal,ex]), inv ey (by norm_num [legal,ey]),
      inv ez (by norm_num [legal,ez]), inv Tie.n (by norm_num [legal,Tie.n]),
      inv Tie.s (by norm_num [legal,Tie.s])]
  simp only [dot,ex,ey,ez,Tie.n,Tie.s,sameRaySign,mul_one,mul_zero,zero_add,add_zero]
  constructor
  · rintro ⟨a|a,b|b,c|c,d|d,e|e⟩ <;> grind
  · rintro (⟨a,b,c⟩|⟨a,b,c⟩)
    · simp [a,b,c]
    · exact ⟨.inr a,.inr b,.inr c,.inr (by linarith),.inr (by linarith)⟩

theorem spectral (s t : Ball) :
    (read (raw s) ex = read (raw t) ex ∧ read (raw s) ey = read (raw t) ey ∧
      read (raw s) ez = read (raw t) ez) →
    s.r = t.r ∧ s.x^2+s.y^2 = t.x^2+t.y^2 := by
  have valid (u : Ball) : legal (raw u) := by
    simp only [legal,raw,← u.norm]
    nlinarith [u.lo,u.hi]
  have k (u : Raw) (hu : legal u) (e : read (raw s) u = read (raw t) u) :
      dot (raw s) u ^ 2 = dot (raw t) u ^ 2 := by
    rcases (inverse _ _ _ (bound3 (valid s) hu) (bound3 (valid t) hu)).mp e with h|h <;>
      rw [h]; ring
  rintro ⟨x,y,z⟩
  have a := k ex (by norm_num [legal,ex]) x
  have b := k ey (by norm_num [legal,ey]) y
  have c := k ez (by norm_num [legal,ez]) z
  simp [raw,dot,ex,ey,ez] at a b c
  exact ⟨by nlinarith [s.norm,t.norm,s.lo,t.lo], by linarith⟩
end
end Reverse
#print axioms Reverse.full
#print axioms Reverse.inverse
#print axioms Reverse.five
#print axioms Reverse.spectral
