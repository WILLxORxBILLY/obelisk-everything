import Readout
/- No bound on arity or degree. The corrected identity also holds on
illegal bit strings. Its sole defect records adjacent vacuum products. -/
noncomputable section
set_option autoImplicit false
namespace Radial
open Finset
open scoped Classical
variable {d : ℕ}
theorem lin (eps : ℕ → Bool) (l : ℕ) (i : Site d)
    (a b : ℚ) (x y : Series d) (m : Multi d) :
    L eps l i (a • x + b • y) m = a * L eps l i x m + b * L eps l i y m := by
  unfold L
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,mul_add,mul_sub,mul_sum]
  rw [sub_add_sub_comm]
  congr 1
  · ring
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j _
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro p _
  split <;> ring

theorem identified (eps : ℕ → Bool) (l : ℕ) (i : Site d) (x : Series d) :
    (action eps l).scaledD i x = (10:ℚ) • L eps l i x + adjust eps l i • x := by
  ext m
  exact readout eps l i x m
theorem double (eps : ℕ → Bool) (l : ℕ) (i j : Site d) (x : Series d) (m : Multi d) :
    (action eps l).scaledD i ((action eps l).scaledD j x) m =
      100 * L eps l i (L eps l j x) m +
      10*(adjust eps l j * L eps l i x m + adjust eps l i * L eps l j x m) +
      adjust eps l i * adjust eps l j * x m := by
  rw [readout,identified,lin,Pi.add_apply,Pi.smul_apply,Pi.smul_apply,smul_eq_mul,smul_eq_mul]
  ring

theorem kernelAt {i j : Site d} (h : i ≠ j) (f : Series d) (m : Multi d) :
    Weyl.kernel (ratio i j) f m = -20 * moment (seg i j) f m := by
  unfold Weyl.kernel
  rw [mulRatio h,Pi.smul_apply,Pi.neg_apply,nsmul_eq_mul]
  norm_num

theorem corrected {i j : Site d} (h : i ≠ j) (eps : ℕ → Bool) (l : ℕ)
    (x : Series d) (m : Multi d) :
    L eps l i (L eps l j x) m - L eps l j (L eps l i x) m =
      -2 * moment (seg i j) (L eps l i x - L eps l j x) m +
      (2/5) * (edge eps i - edge eps j) * moment (seg i j) x m := by
  have t := congrFun ((action eps l).actual i j h x) m
  change (_ - _ : Series d) m = Weyl.kernel (ratio i j) (_ : Series d) m at t
  rw [Pi.sub_apply,double,double,kernelAt h,identified,identified] at t
  conv_rhs at t => rw [← sub_add_sub_comm]
  rw [← smul_sub,← sub_smul,map_add,map_smul,map_smul,Pi.add_apply,
    Pi.smul_apply,Pi.smul_apply,smul_eq_mul,smul_eq_mul] at t
  unfold adjust at t
  linear_combination t/100

theorem unshifted {i j : Site d} (h : i ≠ j) (eps : ℕ → Bool) (l : ℕ)
    (e : edge eps i = edge eps j) (x : Series d) (m : Multi d) :
    L eps l i (L eps l j x) m - L eps l j (L eps l i x) m =
    ∑ p ∈ range (wt m+1), if hits i j p m then
      -2 * (p:ℚ) * (L eps l i x (interval i j p m) - L eps l j x (interval i j p m))
      else 0 := by
  rw [corrected h,e,sub_self,mul_zero,zero_mul,add_zero,seriesMom h,mul_sum]
  apply sum_congr rfl
  intro p _
  unfold shift
  rw [Pi.sub_apply]
  split <;> ring

def uniform (eps : ℕ → Bool) (d : ℕ) : Prop :=
  ∀ i j : Site d, edge eps i = edge eps j

theorem fromUniform (eps : ℕ → Bool) (h : uniform eps d) : Bracket d eps := by
  intro i j m x
  by_cases a : i = j
  · subst j; simp [hits]
  exact unshifted a eps 0 (h i j) x m

theorem bracket (eps : ℕ → Bool) (legal : separated eps d) : Bracket d eps := by
  have z (i : Site d) : edge eps i = 0 := by
    have a := legal i (by omega)
    unfold edge bit
    split_ifs <;> grind
  exact fromUniform eps (fun i j => (z i).trans (z j).symm)

theorem solution (eps : ℕ → Bool) (legal : separated eps d) :
    ∃! f : Series d, f 0 = 1 ∧ ∀ k m, L eps 0 k f m = 0 :=
  consistent eps (bracket eps legal)


theorem forcedUniform (eps : ℕ → Bool) (x : Series d)
    (seed : x 0 = 1) (sol : ∀ i m, L eps 0 i x m = 0) : uniform eps d := by
  have h (n : ℕ) (hn : n ≤ d) : edge eps n = edge eps 0 := by
    induction n with
    | zero => rfl
    | succ n ih =>
      let i : Fin d := ⟨n,hn⟩
      have j := single eps i x seed
      rw [sol,sol,jump] at j
      change _ = 2/5 * (edge eps n - edge eps (n+1)) at j
      rw [← ih (by omega)]
      linear_combination (5/2)*j
  exact fun i j => (h i (by omega)).trans (h j (by omega)).symm

theorem exactCriterion (eps : ℕ → Bool) :
    (Bracket d eps ↔ uniform eps d) ∧
    ((∃ x : Series d, x 0 = 1 ∧ ∀ i m, L eps 0 i x m = 0) ↔ Bracket d eps) := by
  have a : Bracket d eps → uniform eps d := by
    intro h
    obtain ⟨x,⟨seed,sol⟩,_⟩ := consistent eps h
    exact forcedUniform eps x seed sol
  exact ⟨⟨a,fromUniform eps⟩,
    ⟨fun ⟨x,s,t⟩ => fromUniform eps (forcedUniform eps x s t),
      fun h => (consistent eps h).exists⟩⟩

theorem iffSeparated (eps : ℕ → Bool) (start : eps 0 = false) :
    Bracket d eps ↔ separated eps d := by
  refine ⟨fun h => ?_,bracket eps⟩
  obtain ⟨x,⟨s,t⟩,_⟩ := consistent eps h
  exact necessary eps start x s t

theorem exception (d : ℕ) :
    Bracket d (fun _ => true) ∧ ¬ separated (fun _ => true) d := by
  exact ⟨fromUniform _ (fun _ _ => rfl),fun h => h 0 (Nat.zero_le _) ⟨rfl,rfl⟩⟩

theorem legalAction (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (l : ℕ) (i : Site d) (x : Series d) (m : Multi d) :
    (action eps l).scaledD i x m = 10 * (L eps l i x m + (l:ℚ)*x m) := by
  have a := legal i (by omega)
  have b : edge eps i = 0 := by unfold edge bit; split_ifs <;> grind
  rw [readout,adjust,b]
  simp only [bit,start,Bool.false_eq_true,ite_false]
  ring

theorem formalColumn (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d) :
    ∃! x : Series d, x 0 = 1 ∧ ∀ i, (action eps 0).scaledD i x = 0 := by
  have c (x : Series d) :
      (∀ i, (action eps 0).scaledD i x = 0) ↔ (∀ i m, L eps 0 i x m = 0) := by
    constructor
    · intro h i m
      have e := congrFun (h i) m
      simpa [legalAction eps start legal] using e
    · intro h i
      funext m
      simp [legalAction eps start legal,h]
  simp_rw [c]
  exact solution eps legal

theorem shiftedZero (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (l : ℕ) (pos : 0 < l) (x : Series d)
    (h : ∀ i, (action eps l).scaledD i x = (10*(l:ℚ)) • x) : x = 0 := by
  apply residual eps l pos
  intro i m
  have e := congrFun (h i) m
  rw [legalAction eps start legal,Pi.smul_apply,smul_eq_mul] at e
  linear_combination e/10

#print axioms corrected
#print axioms bracket
#print axioms solution
#print axioms exactCriterion
#print axioms iffSeparated
#print axioms exception
#print axioms formalColumn
#print axioms shiftedZero
end Radial
