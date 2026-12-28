import Fewest
import Transfer

/-! Apply the support and comparison bounds directly to the rule with
one occurrence of the label. -/
namespace Forcing.Reconstruction.Copies
noncomputable section
open General

def TwoTests (T : Bag → Bag) :=
  ∃ w : Bag → ℝ, Once T (isMark + bothMark) w ∧
    w isMark ≠ w 0 ∧ w (isntMark + neitherMark) ≠ w 0

def Least (T : Bag → Bag) :=
  Equivariant T ∧ TwoTests T ∧ ∀ U, Equivariant U → TwoTests U → SupportLE T U

theorem tests {T : Bag → Bag} (h : Equivariant T) : TwoTests T ↔ Fewest.Two T := by
  simp only [TwoTests,Fewest.Two,Local.label,Local.probe,transfer h]

theorem minimum {T : Bag → Bag} : Least T ↔ T = H ∨ T = -H := by
  rw [← Fewest.least_two]
  constructor <;> rintro ⟨h,g,d⟩
  · exact ⟨h,(tests h).mp g,fun U k u => d U k ((tests k).mpr u)⟩
  · exact ⟨h,(tests h).mpr g,fun U k u => d U k ((tests k).mp u)⟩

def OneTest (T : Bag → Bag) (z a b : Bag) :=
  ∃ w : Bag → ℝ, Once T z w ∧ w a ≠ w b

def LeastOne (T : Bag → Bag) (z a b : Bag) :=
  Equivariant T ∧ OneTest T z a b ∧ ∀ U, Equivariant U → OneTest U z a b → SupportLE T U

private theorem first {T : Bag → Bag} (h : Equivariant T) (z a b) :
    OneTest T z a b ↔ Fewest.One T z a b := by
  simp only [OneTest,Fewest.One,transfer h]

private theorem first_least (T : Bag → Bag) (z a b) :
    LeastOne T z a b ↔ Fewest.LeastOne T z a b := by
  constructor <;> rintro ⟨h,g,d⟩
  · exact ⟨h,(first h z a b).mp g,fun U k u => d U k ((first k z a b).mpr u)⟩
  · exact ⟨h,(first h z a b).mpr g,fun U k u => d U k ((first k z a b).mp u)⟩

theorem one_fails {z : Bag} (nz : z ≠ 0) (a b : Bag) (best : LeastOne H z a b) :
    ∃ U, LeastOne U z a b ∧ ¬ (U = H ∨ U = -H) := by
  obtain ⟨U,p,q⟩ := Fewest.no_single nz ((first_least _ _ _ _).mp best)
  exact ⟨U,(first_least U z a b).mpr p,q⟩

theorem only_readings {T : Bag → Bag} (least : Least T) {z : Bag} {w : Bag → ℝ} :
    Once T z w ↔ Law z w := by
  rw [transfer least.1]
  rcases minimum.mp least with rfl | rfl
  · rfl
  · have a : Local.Admissible H := Local.canonical ▸ Local.admissible (-1) 1
    have b : Local.Admissible (-H) := Local.reflected ▸ Local.admissible 1 (-1)
    exact ⟨fun g => by change Local.Fits H z w; simpa only [neg_neg] using Local.total_reversal b g,
      fun g => Local.total_reversal a g⟩

theorem least_to_born {T : Bag → Bag} (least : Least T) {z : Bag} (nz : z ≠ 0)
    {w : Bag → ℝ} :
    Once T z w ↔ ∃ c : ℝ, ∀ v, w v - w 0 =
      c * ‖amplitude (antipode (realize z)) v‖^2 :=
  (only_readings least).trans (key nz)

theorem least_prediction {T : Bag → Bag} (least : Least T) {z : Bag} (nz : z ≠ 0)
    {w : Bag → ℝ} (h : Once T z w) (live : ∃ v, w v ≠ w 0) {v : Bag} (hv : v ≠ 0) :
    response w v + response w (flipPair v) ≠ 0 ∧
    response w v / (response w v + response w (flipPair v)) =
      ‖ComplexForm.braket (ComplexForm.encode (antipode (normalize z)))
        (ComplexForm.encode (normalize v))‖^2 :=
  normalized nz ((only_readings least).mp h) live hv

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.minimum
#print axioms Forcing.Reconstruction.Copies.one_fails
#print axioms Forcing.Reconstruction.Copies.least_to_born
#print axioms Forcing.Reconstruction.Copies.least_prediction
