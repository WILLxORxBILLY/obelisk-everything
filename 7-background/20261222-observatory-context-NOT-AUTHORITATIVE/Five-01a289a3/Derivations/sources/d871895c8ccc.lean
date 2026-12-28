import Joint.Probe
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
namespace Directions
open Finset
variable {I : Type} [Fintype I] [DecidableEq I]
def GramLaw (H : I → I → Int) := ∀ i j, (∑ k, H k i * H k j) = (if i = j then 128 else 0) + 8 * H i j
def rowTotal (H : I → I → Int) (i : I) := ∑ j, H i j
def score (H : I → I → Int) := ∑ i, rowTotal H i
theorem second_moment (H : I → I → Int) (h : GramLaw H) (n : Fintype.card I = 136) :
    (∑ i, rowTotal H i * rowTotal H i) = 17408 + 8 * score H := by
  unfold rowTotal
  simp only [Finset.sum_mul]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  have t (i : I) : (∑ k, ∑ j, H k i * H k j) = 128 + 8 * rowTotal H i := by
    rw [Finset.sum_comm]
    simp only [h i,Finset.sum_add_distrib,← Finset.mul_sum,rowTotal]
    simp
  calc
    _ = ∑ i, (128 + 8 * rowTotal H i) := Finset.sum_congr rfl (fun i _ => t i)
    _ = _ := by rw [Finset.sum_add_distrib,← Finset.mul_sum]; simp [n,score]
theorem residual_sq (H : I → I → Int) (h : GramLaw H) (n : Fintype.card I = 136)
    (c : Int) :
    (∑ i, (rowTotal H i - c)*(rowTotal H i - c)) =
      17408 + 8 * score H - score H*c - c*score H + 136*(c*c) := by
  have e (x : Int) : (x-c)*(x-c) = x*x - x*c - c*x + c*c := by
    rw [sub_mul,mul_sub,mul_sub]
    omega
  simp only [e,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.sum_mul,
    ← Finset.mul_sum,second_moment H h n,score]
  simp [n, mul_assoc]
theorem exact_range (H : I → I → Int) (h : GramLaw H) (n : Fintype.card I = 136)
    (links : Int) (e : score H = 136*136 - 4*links) :
    4080 ≤ links ∧ links ≤ 4896 := by
  have sq (x : Int) : 0 ≤ x*x := by
    by_cases a : 0 ≤ x
    · exact Int.mul_nonneg a a
    · have b : 0 ≤ -x := by omega
      simpa using Int.mul_nonneg b b
  have k (c : Int) : 0 ≤ ∑ i, (rowTotal H i - c)*(rowTotal H i - c) :=
    Finset.sum_nonneg fun i _ => sq _
  have a := k 16
  have b := k (-8)
  rw [residual_sq H h n] at a b
  omega

theorem switch_law (H : I → I → Int) (h : GramLaw H) (u : I → Int)
    (hu : ∀ i, u i * u i = 1) : GramLaw (fun i j => u i * H i j * u j) := by
  intro i j
  have e (k : I) :
      u k * H k i * u i * (u k * H k j * u j) = (u i * u j) * (H k i * H k j) := by
    calc
      _ = (u k * u k) * ((u i * u j) * (H k i * H k j)) := by ac_rfl
      _ = _ := by rw [hu,one_mul]
  simp only [e,← Finset.mul_sum,h i,mul_add]
  apply congrArg₂ (· + ·)
  · by_cases t : i = j
    · subst j
      simp [hu]
    · simp [t]
  · ac_rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms second_moment
#print axioms residual_sq
#print axioms exact_range
#print axioms switch_law
end Directions
