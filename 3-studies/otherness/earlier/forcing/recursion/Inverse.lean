import Twice
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-! The projective translation and its reversing version distinguish every
input, including the pole. Precomposing the latter by negation gives the former. -/
namespace Obelisk.Recursion.Twice

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem no_top (x : K) (h : 1-x ≠ 0) : (1+x)/(1-x) ≠ -1 := by
  intro he
  have e := (div_eq_iff h).mp he
  linarith

theorem translate_injective : Function.Injective (translate (K := K)) := by
  intro p q e
  cases p with
  | none =>
    cases q with
    | none => rfl
    | some y =>
      by_cases h : 1-y = 0
      · simp [translate,h] at e
      · simp [translate,h,Ne.symm (no_top y h)] at e
  | some x =>
    cases q with
    | none =>
      by_cases h : 1-x = 0
      · simp [translate,h] at e
      · simp [translate,h,no_top x h] at e
    | some y =>
      by_cases hx : 1-x = 0
      · by_cases hy : 1-y = 0
        · congr 1
          linarith
        · simp [translate,hx,hy] at e
      by_cases hy : 1-y = 0
      · simp [translate,hx,hy] at e
      simp [translate,hx,hy] at e
      have eq := (div_eq_div_iff hx hy).mp e
      congr 1
      linarith

theorem reverseTranslate_injective : Function.Injective (reverseTranslate (K := K)) := by
  have h (p : Option K) : reverseTranslate p = translate (p.map Neg.neg) := by
    cases p with
    | none => rfl
    | some x =>
      by_cases hz : 1+x = 0 <;>
        simp [reverseTranslate,translate,sub_neg_eq_add,← sub_eq_add_neg,hz]
  intro p q eq
  rw [h,h] at eq
  have e := translate_injective eq
  have twice (x : Option K) : (x.map Neg.neg).map Neg.neg = x := by cases x <;> simp
  exact (twice p).symm.trans ((congrArg (Option.map Neg.neg) e).trans (twice q))

end Obelisk.Recursion.Twice
#print axioms Obelisk.Recursion.Twice.translate_injective
#print axioms Obelisk.Recursion.Twice.reverseTranslate_injective
