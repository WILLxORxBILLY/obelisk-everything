import Join
import Mask
namespace Otherness.Mask
theorem eleven : ¬ Full Bridge.B := by
  intro h
  exact Bridge.missing (h 1 8)
theorem noFreeSeed (a : Bridge.I) (ac : Third.active Bridge.B a) :
    ∃ x, Bridge.B a x = false ∧ Third.Rec (Third.quiet Bridge.B a) (fun u => u = x)
      ∧ ¬ ∃ y, Third.sum Bridge.B a x y :=
  exposedGap Bridge.table Bridge.edges ac eleven
end Otherness.Mask
namespace Otherness.Mask
theorem sharpThree (x : Bridge.I) :
    Gap Bridge.B 1 x ↔ x = 8 ∨ x = 9 ∨ x = 10 := by
  unfold Gap Third.sum
  exact (by decide +kernel : ∀ v : Bridge.I,
    (¬ ∃ y, ∀ p, Bridge.B y p = (Bridge.B 1 p ^^ Bridge.B v p)) ↔
    v = 8 ∨ v = 9 ∨ v = 10) x
end Otherness.Mask
