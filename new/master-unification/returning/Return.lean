import Std
namespace ReturnRecord

-- Exact classical cut obstruction over arbitrary incidence sets.
variable {I Z : Type}

theorem cut_iff (W : I → Z → Prop) (f : I → Bool) :
    (∃ g : Z → Bool, ∀ i z, W i z → g z = f i) ↔
    (∀ i j z, W i z → W j z → f i = f j) := by
  constructor
  · rintro ⟨g,h⟩ i j z hi hj
    exact (h i z hi).symm.trans (h j z hj)
  · intro h
    classical
    refine ⟨fun z => decide (∃ j, W j z ∧ f j = true), ?_⟩
    intro i z hi
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_eq]
    exact ⟨fun ⟨j,hj,hf⟩ => (h i j z hi hj).trans hf, fun he => ⟨i,hi,he⟩⟩

theorem exclusion_iff (W : I → Z → Prop) :
    (∃ f : Z → I, ∀ z, ¬ W (f z) z) ↔ ¬ ∃ z, ∀ i, W i z := by
  classical
  constructor
  · rintro ⟨f,h⟩ ⟨z,hz⟩
    exact h z (hz (f z))
  · intro h
    have aux : ∀ z, ∃ i, ¬ W i z := by
      intro z
      refine Classical.byContradiction fun hn => ?_
      exact h ⟨z,fun i => Classical.byContradiction (fun no => hn ⟨i,no⟩)⟩
    exact ⟨fun z => Classical.choose (aux z),fun z => Classical.choose_spec (aux z)⟩

theorem hit_iff (W : I → Z → Prop) (t : I → I → I) (S : I → Prop) (z : Z) :
    (∀ i, ∃ a, S a ∧ W (t i a) z) ↔ ¬ ∃ i, ∀ a, S a → ¬ W (t i a) z := by
  classical
  constructor
  · rintro h ⟨i,hbad⟩
    obtain ⟨a,ha,hg⟩ := h i
    exact hbad a ha hg
  · intro h i
    refine Classical.byContradiction fun hn => ?_
    exact h ⟨i,fun a ha hg => hn ⟨a,ha,hg⟩⟩

-- A scalar version of the centered kick interpolation.
theorem kick (a b c e l g : Rat) (ha : a^2 ≤ 1-g)
    (hc : c^2 = l*(1-a^2)) (hb : b^2+e^2=1) (hl : l ≤ 1) :
    (a*b+c*e)^2 ≤ 1-(1-l)*g := by
  have p := Rat.mul_nonneg (show 0 ≤ 1-l by grind) (show 0 ≤ 1-g-a^2 by grind)
  have s : 0 ≤ (a*e-c*b)^2 := by
    by_cases q : 0 ≤ a*e-c*b
    · have := Rat.mul_nonneg q q
      grind
    · have v : 0 ≤ -(a*e-c*b) := by grind
      have := Rat.mul_nonneg v v
      grind
  have id : (a*b+c*e)^2+(a*e-c*b)^2 = (a^2+c^2)*(b^2+e^2) := by grind
  rw [hb] at id
  grind

-- Cost of failure for an arbitrary column including any zero-mass row.
theorem column (L : List I) (p f : I → Rat) (m : Rat)
    (w : ∀ i, m ≤ p i) (loss : ∀ i, 0 ≤ f i) :
    m * (L.map f).sum ≤ (L.map fun i => p i * f i).sum := by
  induction L with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons,List.sum_cons]
    have := Rat.mul_nonneg (show 0 ≤ p i-m by have := w i; grind) (loss i)
    grind

theorem rank_skew (n k : Nat) (kn : 0 < k) (kd : k < 2*n) (ne : k ≠ n) :
    max (max k (2*n-k)) (2*n-(n-k+(k-n))) ≤ 2*n-1 := by omega

-- Principal cosines yield the sharp 16-level high-score inequality.
theorem two_tag (f s t h : Rat) (hs : 8*f ≤ 7+s) (hs0 : 7 ≤ 8*f)
    (plane : s^2+t^2=1) (ht : 2*h-1 ≤ t) (hh : 1 ≤ 2*h) :
    (8*f-7)^2 ≤ 4*h*(1-h) := by
  have a := Rat.mul_nonneg (show 0 ≤ s-(8*f-7) by grind)
    (show 0 ≤ s+(8*f-7) by grind)
  have b := Rat.mul_nonneg (show 0 ≤ t-(2*h-1) by grind)
    (show 0 ≤ t+(2*h-1) by grind)
  grind

theorem optimum : (8*(91:Rat)/100-7)^2 = 4*(49/50)*(1-49/50) ∧
    (8*(7:Rat)/8-7)^2 = 0 ∧ 1201*(16:Nat) > 1250*15 := by decide +kernel

theorem walsh (total : Nat) (parseval : 16*8 ≤ total) :
    ¬ total ≤ 8^2+15*2^2 := by omega

#print axioms cut_iff
#print axioms exclusion_iff
#print axioms hit_iff
#print axioms kick
#print axioms column
#print axioms rank_skew
#print axioms two_tag
#print axioms optimum
#print axioms walsh
end ReturnRecord
