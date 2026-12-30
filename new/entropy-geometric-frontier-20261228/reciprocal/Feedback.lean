import Criterion
/-! Same receiver, two dispatches. The second service matters only after
a first address miss. A first hit needs only the next address bit. -/
set_option autoImplicit false
noncomputable section
namespace Feedback
open Finset Service Regroup
variable {I : Type*} [Fintype I] [Nonempty I] {X : I → Type*}
  [∀ i, Fintype (X i)] [∀ i, Nonempty (X i)]

def stop (p loss : I → ℝ) := ∑ i, p i * (p i - (1-p i)*loss i)
def det (p loss : I → ℝ) := mass p 3 - mass p 2 * stop p loss

omit [Nonempty I] in
theorem split (p loss : I → ℝ) :
    det p loss = (mass p 3 - mass p 2 ^ 2) +
    mass p 2 * (∑ i, p i * ((1-p i)*loss i)) := by
  have k : stop p loss = mass p 2 - ∑ i, p i * ((1-p i)*loss i) := by
    simp only [stop, mul_sub, sum_sub_distrib, mass,sq]
  unfold det
  rw [k]
  ring

theorem criterion {p loss : I → ℝ} (hp : ∀ i, 0 < p i) (lt : ∀ i, p i < 1)
    (one : ∑ i, p i = 1) (hl : ∀ i, 0 ≤ loss i) :
    det p loss ≤ 0 ↔ (∀ i, p i = base I) ∧ ∀ i, loss i = 0 := by
  rw [split]
  have g := slack hp 1
  rw [show mass p 1 = 1 by simpa [mass] using one, one_mul] at g
  have le : 0 ≤ mass p 3 - mass p 2 ^ 2 := sub_nonneg.mpr g.1
  have v : ∀ i ∈ (univ : Finset I), 0 ≤ p i * ((1-p i)*loss i) :=
    fun i _ => mul_nonneg (hp i).le (mul_nonneg (sub_nonneg.mpr (lt i).le) (hl i))
  have pos := mass_pos hp 2
  have iff' : mass p 2 ^ 2 = mass p 3 ↔ ∀ i j, p i = p j := g.2
  constructor
  · intro h
    have same := iff'.mp (by linarith [mul_nonneg pos.le (sum_nonneg v)])
    have no := (sum_eq_zero_iff_of_nonneg v).mp
      (le_antisymm (le_of_mul_le_mul_left (by linarith) pos) (sum_nonneg v))
    constructor
    · intro i
      have e : (∑ _ : I, p i) = ∑ _ : I, base I := by
        rw [← show (∑ j, p j) = ∑ _ : I, p i from sum_congr rfl fun j _ => same j i, one, total]
      simp only [sum_const,card_univ,nsmul_eq_mul] at e
      have hcard : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
      exact mul_left_cancel₀ hcard.ne' e
    · intro i
      exact (mul_eq_zero.mp ((mul_eq_zero.mp (no i (mem_univ i))).resolve_left (hp i).ne')).resolve_left
        (sub_pos.mpr (lt i)).ne'
  · rintro ⟨eq,zero⟩
    have e := iff'.mpr (fun i j => (eq i).trans (eq j).symm)
    simp [e,zero]

def shortfall (p : I → ℝ) (w : ∀ i, X i → ℝ) (c : I → Bool)
    (f g : ∀ i, X i → Bool) (i : I) :=
  ∑ x, w i x * (p i - score p c f g i x)

theorem service {p : I → ℝ} (hp : ∀ i, 0 < p i) (lt : ∀ i, p i < 1)
    (one : ∑ i, p i = 1) (w : ∀ i, X i → ℝ) (hw : ∀ i x, 0 < w i x)
    (c : I → Bool) (f g : ∀ i, X i → Bool) :
    det p (shortfall p w c f g) ≤ 0 ↔ ∀ i x, base I ≤ score p c f g i x := by
  have localLoss (i : I) (x : X i) : 0 ≤ w i x * (p i - score p c f g i x) := by
    apply mul_nonneg (hw i x).le
    rw [score,formula]
    split <;> linarith [hp i]
  rw [criterion (loss := shortfall p w c f g) hp lt one (fun i => sum_nonneg (fun x _ => localLoss i x)), unique p hp one]
  apply and_congr_right
  intro _
  constructor
  · intro h i live x same
    have e := (sum_eq_zero_iff_of_nonneg (fun y _ => localLoss i y)).mp (h i) x (mem_univ x)
    have d := (mul_eq_zero.mp e).resolve_left (hw i x).ne'
    simp [score,formula,live,same] at d
    linarith [hp i]
  · intro h i
    apply sum_eq_zero
    intro x _
    rw [score,formula]
    cases e : c i with
    | false => simp
    | true => simp [h i e x]

/-- Normalize w on each fibre for the probability interpretation. -/
theorem reflection {p : I → ℝ} (hp : ∀ i, 0 < p i) (lt : ∀ i, p i < 1)
    (one : ∑ i, p i = 1) (w : ∀ i, X i → ℝ) (hw : ∀ i x, 0 < w i x)
    (m : I → ℝ) (f : ∀ i, X i → Bool) (c : I → Bool) (S : ∀ i, X i → X i)
    (free : ∀ i, c i = true ↔ Coincidence.varying (fun x => ReturnRead.Z (f i x)))
    (fixed : ∀ i, c i = false → ∀ x, m i = ReturnRead.Z (f i x))
    (fair : ∀ i, c i = true → m i = 0)
    {b : ℝ} (same : ∀ i, c i = true → p i = b) :
    det p (shortfall p w c f (fun i x => f i (S i x))) ≤ 0 ↔
    ∀ i x, ReturnRead.Z (f i (S i x)) =
      Coincidence.predicted p m (fun j y => ReturnRead.Z (f j y)) i x := by
  exact (service hp lt one w hw c f _).trans
    (Criterion.link hp one m f c S free fixed fair same)

#print axioms split
#print axioms criterion
#print axioms service
#print axioms reflection
end Feedback
