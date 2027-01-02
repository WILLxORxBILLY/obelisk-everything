import Five

/-! Uniformly distributed thresholds on [-1,1] have this clipped CDF.
The probability interpretation is external. Lean checks the exact function. -/
namespace GravityIdentity.Five
noncomputable section

def rate (x : ℝ) := min 1 (max 0 ((1+x)/2))

theorem unitRate (x : ℝ) : 0 ≤ rate x ∧ rate x ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left _ _),min_le_left _ _⟩

theorem rateCut (n : ℕ) (hn : n ≠ 0) (x : ℝ) :
    1+(n:ℝ) ≤ 2*n*rate x ↔ 1 ≤ (n:ℝ)*x := by
  have pos : (1:ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
  have np : 0 < (n:ℝ) := by linarith
  unfold rate
  by_cases left : x ≤ -1
  · rw [max_eq_left (by linarith),min_eq_right (by norm_num)]
    constructor <;> intro h <;> nlinarith
  by_cases right : 1 ≤ x
  · rw [min_eq_left (le_max_of_le_right (by linarith))]
    constructor <;> intro h <;> nlinarith
  rw [max_eq_right (by linarith),min_eq_right (by linarith)]
  constructor <;> intro h <;> linarith

variable {J : Type}

/-- The same probability decoder works on every circle and at every event. -/
def rateLaw (p q a b : J → ℝ) := ∃ f : ℝ → ℝ, ∀ j, ∀ x y : ℝ, x^2+y^2=1 →
    f (p j*x + q j*y) = rate (a j*x + b j*y)

theorem dither (p q a b : J → ℝ) : rateLaw p q a b ↔ batches p q a b := by
  constructor
  · rintro ⟨f,h⟩ n
    by_cases nz : n = 0
    · refine ⟨fun _ => False,?_⟩
      intro j x y _
      simp [nz]
    refine ⟨fun t => 1+(n:ℝ) ≤ 2*n*f (t/n),?_⟩
    intro j x y u
    have ne : (n:ℝ) ≠ 0 := by exact_mod_cast nz
    have ep : ((n:ℝ)*p j*x+n*q j*y)/n = p j*x+q j*y := by
      rw [div_eq_iff ne]
      ring
    change (1+(n:ℝ) ≤ 2*n*f (((n:ℝ)*p j*x+n*q j*y)/n)) ↔ _
    rw [ep,h j x y u,rateCut n nz]
    ring_nf
  · intro h
    obtain ⟨k,u⟩ := (batchLaw p q a b).mp h
    refine ⟨fun x => rate (k*x),fun j x y _ => ?_⟩
    rw [(u j).1,(u j).2]
    ring_nf

theorem boundedDetector {E : Type} (T H : E → Form) :
    rateLaw (fun j : E × Circle => fstGap (T j.1) j.2)
      (fun j => sndGap (T j.1) j.2) (fun j => fstGap (H j.1) j.2)
      (fun j => sndGap (H j.1) j.2) ↔
    ∃ k : ℝ, ∀ e : E, ∃ c, H e = drift (scale k (T e)) c := by
  rw [dither,fiveCircles]

#print axioms unitRate
#print axioms rateCut
#print axioms dither
#print axioms boundedDetector
end
end GravityIdentity.Five
