import Positive
import Rational

/-! Work in the original four reversal pairs before the orthogonal alignment. -/
namespace Forcing.Reconstruction.Raw
noncomputable section

abbrev R := Fin 4 → ℚ

def H (v : R) : R := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]
def flipPair (v : R) : R := ![-v 1, v 0, -v 3, v 2]
def swap (v : R) : R := ![v 1,v 0,v 2,-v 3]
def second (v : R) : R := ![v 0,-v 1,v 3,v 2]

def Law (w : R → ℝ) : Prop :=
  ∀ x y, w (x+y+H y) + w x = w (x+y) + w (x+H y)

def raw (v : R) : V := ⟨v 0,v 1,v 2,v 3⟩
def liftR (v : R) := align (raw v)

theorem addH (x y : R) : H (x+y) = H x + H y := by
  funext i; fin_cases i <;> simp [H] <;> ring

theorem squared (v : R) : H (H v) = -(v+v) := by
  funext i; fin_cases i <;> simp [H] <;> ring

theorem halving (v : R) : ∃ u : R, u+u=v := by
  refine ⟨fun i => v i/2,?_⟩
  funext i; simp

theorem ontoH : Function.Surjective H := by
  intro v
  obtain ⟨u,e⟩ := halving (-v)
  exact ⟨H u,by rw [squared,e,neg_neg]⟩

theorem commutes (v : R) : H (swap v) = swap (H v) ∧ H (second v) = second (H v) := by
  constructor <;> funext i <;> fin_cases i <;> simp [swap,second,H] <;> ring

theorem mark_actions (v : R) :
    raw (swap v) = rawX (raw v) ∧ raw (second v) = rawZ (raw v) ∧
    raw (-v) = revV (raw v) := by
  simp [raw,swap,second,rawX,rawZ,revV]

theorem flip_lift (v : R) : liftR (flipPair v) = antipode (liftR v) := by
  ext <;> simp [liftR,align,raw,flipPair,antipode] <;> ring_nf; simp

theorem zero_iff (v : R) : n (liftR v) = 0 ↔ v = 0 := by
  have iso : n (liftR v) = n (raw v) := orthogonal _ _
  rw [iso]
  constructor
  · intro h
    simp only [n,dot,raw] at h
    have z : ∀ i, (v i:ℝ) = 0 := by
      intro i; fin_cases i
      · change (v 0:ℝ) = 0; nlinarith [sq_nonneg (v 0:ℝ),sq_nonneg (v 1:ℝ),sq_nonneg (v 2:ℝ),sq_nonneg (v 3:ℝ)]
      · change (v 1:ℝ) = 0; nlinarith [sq_nonneg (v 0:ℝ),sq_nonneg (v 1:ℝ),sq_nonneg (v 2:ℝ),sq_nonneg (v 3:ℝ)]
      · change (v 2:ℝ) = 0; nlinarith [sq_nonneg (v 0:ℝ),sq_nonneg (v 1:ℝ),sq_nonneg (v 2:ℝ),sq_nonneg (v 3:ℝ)]
      · change (v 3:ℝ) = 0
        nlinarith [sq_nonneg (v 0:ℝ),sq_nonneg (v 1:ℝ),sq_nonneg (v 2:ℝ),sq_nonneg (v 3:ℝ)]
    funext i
    exact_mod_cast z i
  · rintro rfl; simp [raw,n,dot]

theorem pool {w : R → ℝ} (h : Law w) (pos : ∀ x, 0 ≤ w x) {z : R}
    (dark : w z = 0) (opp : w (-z) = 0) :
    w 0 = 0 ∧ (∀ v, w (-v) = w v) ∧ (∀ v u, w (v+u)+w (v-u)=2*w v+2*w u) :=
  dark_pool addH ontoH h halving pos dark opp

end
end Forcing.Reconstruction.Raw
#print axioms Forcing.Reconstruction.Raw.squared
#print axioms Forcing.Reconstruction.Raw.commutes
#print axioms Forcing.Reconstruction.Raw.mark_actions
#print axioms Forcing.Reconstruction.Raw.flip_lift
#print axioms Forcing.Reconstruction.Raw.pool
