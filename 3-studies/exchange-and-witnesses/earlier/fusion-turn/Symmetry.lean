import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Mirror-related scenes, an unbiased binary trace and one delayed decision.
Each world occurs with probability 1/2. The only input to a decoder is the trace.
No symmetry-breaking dynamics, action costs or biology are postulated here. -/
namespace MirrorTrace
noncomputable section

/-- A deterministic mirror-respecting signed action must vanish at a mirror-fixed input. -/
theorem fixed_input {S : Type} (mirror : S → S) (act : S → ℝ)
    (law : ∀ s, act (mirror s) = -act s) (s : S) (h : mirror s = s) :
    act s = 0 := by
  have he := law s
  rw [h] at he
  linarith

/-- p is the chance that the sign stored agrees with the side. -/
def mass (p : ℝ) (w m : Bool) : ℝ := if w = m then p/2 else (1-p)/2

theorem distribution {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1) :
    (∀ w m, 0 ≤ mass p w m) ∧
    (∀ w, mass p w true + mass p w false = 1/2) ∧
    (∀ m, mass p true m + mass p false m = 1/2) := by
  refine ⟨?_, ?_, ?_⟩
  · intro w m
    unfold mass
    split <;> linarith
  · intro w
    cases w <;> norm_num [mass] <;> linarith
  · intro m
    cases m <;> norm_num [mass] <;> linarith

/-- Every joint distribution on two fair signs is of this form. -/
theorem exhaustive (q : Bool → Bool → ℝ) (hn : ∀ w m, 0 ≤ q w m)
    (hw : ∀ w, q w true + q w false = 1/2)
    (hm : ∀ m, q true m + q false m = 1/2) :
    ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ ∀ w m, q w m = mass p w m := by
  refine ⟨2 * q true true, ?_, ?_, ?_⟩
  · linarith [hn true true]
  · linarith [hn true false, hw true]
  · intro w m
    cases w <;> cases m <;> simp [mass] <;> linarith [hw true, hw false, hm true]

theorem together (p : ℝ) (w m : Bool) :
    mass p (!w) (!m) = mass p w m := by
  cases w <;> cases m <;> simp [mass]

def independentFlips (p : ℝ) : Prop :=
  (∀ w m, mass p (!w) m = mass p w m) ∧
  (∀ w m, mass p w (!m) = mass p w m)

theorem flip_iff (p : ℝ) : independentFlips p ↔ p = 1/2 := by
  constructor
  · intro h
    have he := h.1 true true
    norm_num [mass] at he
    linarith
  · intro h
    subst p
    constructor <;> intro w m <;> cases w <;> cases m <;> norm_num [mass]

/-- The probability of guessing the world correctly using one fixed decoding rule. -/
def score (p : ℝ) (decode : Bool → Bool) : ℝ :=
  mass p (decode true) true + mass p (decode false) false

theorem advantage_iff (p : ℝ) :
    (∃ decode, 1/2 < score p decode) ↔ ¬ independentFlips p := by
  rw [flip_iff]
  constructor
  · rintro ⟨d, hd⟩ h
    subst p
    unfold score at hd
    cases ht : d true <;> cases hf : d false <;> norm_num [ht, hf, mass] at hd
  · intro h
    rcases lt_or_gt_of_ne h with hl | hg
    · refine ⟨fun m => !m, ?_⟩
      norm_num [score, mass]
      linarith
    · refine ⟨fun m => m, ?_⟩
      norm_num [score, mass]
      linarith

end
#print axioms fixed_input
#print axioms distribution
#print axioms exhaustive
#print axioms together
#print axioms flip_iff
#print axioms advantage_iff
end MirrorTrace
