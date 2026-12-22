import Criterion

/-! Test every explicit negative premise on the five local dependency paths.
The rate formula alone survives zero overlap. Positive information does not. -/
namespace Walk.Five
open Anon Anon.Fan Anon.Fan.Word Anon.Corner Obelisk Forcing
noncomputable section

def coin : Channel :=
  let half : Set.Icc (0:ℝ) 1 := ⟨1/2,by constructor <;> norm_num⟩
  ⟨half,half,half,half⟩

theorem fair (x y : ℝ) : out coin x y = 1/2 := by
  simp only [out,coin]
  ring

/-- device_gain with no assumption on t, at the cost of allowing zero gain. -/
theorem gain_without_ne {a b t : ℝ} (ha : 0 < a) (hab : a < b) :
    ∃ w : Device, ∀ u v : Dir, dot u v = t → ∀ c : Corner,
      separatedRead w u v (point a b c).1 (point a b c).2 =
        1/2 + |t| * (b-a)^2/(6*(1 + |t|)) * inside (c,u) := by
  by_cases ht : t = 0
  · subst t
    refine ⟨⟨chosen ha hab,fun _ => coin,fun _ => coin,fun _ => coin⟩,?_⟩
    intro u v _ c
    simp only [separatedRead,kernel,fair,← add_mul,← Finset.sum_mul,Plan.mass]
    simp
  · exact device_gain ha hab ht

/-- At t = 0 there can be no uniform nonzero gain. -/
theorem no_nonzero_gain (a b : ℝ) :
    ¬ ∃ (w : Device) (g : ℝ), g ≠ 0 ∧ ∀ u v : Dir, dot u v = 0 → ∀ c : Corner,
      separatedRead w u v (point a b c).1 (point a b c).2 = 1/2 + g * inside (c,u) := by
  rintro ⟨w,g,hg,h⟩
  have z := h (axis 0) (axis 1) (by simp [dot,axis])
  have e := orthogonal w a b
  have h1 := z A
  have h2 := z B
  have h3 := z C
  have h4 := z I
  simp only [point,inside] at h1 h2 h3 h4
  exact hg (by linarith)

theorem zero_fan : (∀ x : Atom, (0:ℝ) = 0 + 0 * inside x) ∧
    ¬ Fan.works (fun _ => 0) := by
  refine ⟨by simp, ?_⟩
  intro h
  obtain ⟨u,v,ne,e⟩ := Fan.affine h
  have ea := e (A,axis 0)
  have ei := e (I,axis 0)
  simp only [inside] at ea ei
  exact ne (by linarith)

theorem zero_affine : (∀ x : ℝ, (0:ℝ) = 0 + 0 * x) ∧
    ¬ Recovers (avg (fun _ : ℝ => 0)) (avg (fun x : ℝ => x)) := by
  refine ⟨by simp, ?_⟩
  intro h
  let s : Set.Icc (0:ℝ) 1 := ⟨0,le_rfl,zero_le_one⟩
  have e := (recovery_iff_constant_on_fibres _ _).mp h (0,0,s) (1,1,s) rfl
  norm_num [avg,s] at e

theorem constant_target :
    let f := fun x : ℝ => x
    let g := fun _ : ℝ => (0:ℝ)
    Recovers (avg f) (avg g) ∧ g 0 = g 1 ∧ f 0 ≠ f 1 := by
  refine ⟨?_,rfl,zero_ne_one⟩
  rw [Recovers,recovery_iff_constant_on_fibres]
  intros
  simp [avg]

end
end Walk.Five
#print axioms Walk.Five.gain_without_ne
#print axioms Walk.Five.no_nonzero_gain
#print axioms Walk.Five.zero_fan
#print axioms Walk.Five.zero_affine
#print axioms Walk.Five.constant_target
