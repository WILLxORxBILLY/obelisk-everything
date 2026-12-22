import Pooled
import Minimal

namespace Pooled
open Forcing Forcing.Quantum ObeliskV6.Bridges.RefinementTable
noncomputable section

def rho (s : Ball) : M :=
  !![((1+s.z)/2 : ℝ), ((s.x:ℂ) - Complex.I * s.y)/2;
     ((s.x:ℂ) + Complex.I * s.y)/2, ((1-s.z)/2 : ℝ)]

def bias (q : Signed) (s : Ball) : ℝ := (measure q (rho s)).2.re

def mismatch (q : Signed) (s t : Ball) := other (bias q s) (bias q t)

theorem axes (s : Ball) :
    bias (false,gX) s = s.x ∧ bias (false,gXZ) s = s.y ∧ bias Forcing.Z s = s.z := by
  simp [bias,Quantum.measure,axis,Forcing.Z,rho,Quantum.X,Quantum.Y,Quantum.Z,
    gX,gZ,gXZ,Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_two]
  repeat first | apply And.intro | ring1

theorem ignore_sign (q : Signed) (s t : Ball) :
    mismatch q s t = mismatch (false,q.2) s t := by
  rcases q with ⟨(_|_), g⟩
  · rfl
  · have negated (v : Ball) : bias (true,g) v = -bias (false,g) v := by
      simp [bias,Quantum.measure,axis]
    unfold mismatch
    rw [negated,negated,common_reversal]

def experiment (F H : Signed → Signed) (w : Weights) (s t : Ball) : ℝ :=
  w.a * mismatch (H (F Forcing.Z)) s t +
  w.b * mismatch (F Forcing.Z) s t + w.c * mismatch Forcing.Z s t

theorem orientations {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    (w : Weights) (s t : Ball) : experiment F H w s t = comparePair w s t := by
  obtain ⟨hy,hx,_⟩ := coverage hf hh
  unfold experiment
  rw [ignore_sign (H _),ignore_sign (F _),hx,hy]
  unfold mismatch
  rw [(axes s).1,(axes t).1,(axes s).2.1,(axes t).2.1,(axes s).2.2,(axes t).2.2]
  rfl

/-- With three known references the comparison alone also gives all components. -/
theorem references {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H) (s : Ball) :
    let ex : Ball := ⟨1,0,0,1,by norm_num,le_rfl,by norm_num⟩
    let ey : Ball := ⟨0,1,0,1,by norm_num,le_rfl,by norm_num⟩
    let ez : Ball := ⟨0,0,1,1,by norm_num,le_rfl,by norm_num⟩
    3 - 6 * experiment F H fair s ex = s.x ∧
    3 - 6 * experiment F H fair s ey = s.y ∧
    3 - 6 * experiment F H fair s ez = s.z := by
  simp [orientations hf hh, overlap]

theorem sharp {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    (w : Weights) :
    Recovers (fun s => experiment F H w s s) profile ↔ w = fair := by
  simp only [orientations hf hh]
  exact forced_weights w

theorem generic_failure {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    (w : Weights) (hw : w ≠ fair)
    (p : Cond (Twin (fun s => experiment F H w s s)))
    (D : ℕ → Order.Cofinal (Cond (Twin (fun s => experiment F H w s s))))
    (E : ℕ → Order.Cofinal (Cond Bool)) (old : ℕ → ℕ → Bool) :
    ∃ g : ℕ → Twin (fun s => experiment F H w s s), p.Fits g ∧
      (∀ n, Cond.Meets g (D n)) ∧ (∀ n, Cond.Meets (differs profile ∘ g) (E n)) ∧
      (∀ n, differs profile ∘ g ≠ old n) :=
  missing_is_cohen (fun h => hw ((sharp hf hh w).mp h)) p D E old

end
end Pooled
#print axioms Pooled.orientations
#print axioms Pooled.references
#print axioms Pooled.sharp
#print axioms Pooled.generic_failure
