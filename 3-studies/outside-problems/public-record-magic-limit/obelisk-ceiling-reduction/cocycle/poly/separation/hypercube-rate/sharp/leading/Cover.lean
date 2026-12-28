import Signing
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

theorem seedStates : ∃ u : Seed D → Ket D, (∀ s, ‖u s‖ = 1) ∧
    ∀ x y, ¬inc x y → (Fintype.card (Seed D) : ℝ) ≤
      18 * ∑ s, corr (u s) (false,x) (true,y) := by
  let f : Spin := fun b => if b then 0 else 1
  let h : Spin := fun _ => (Real.sqrt 2 : ℂ) / 2
  have hf : ip f f = 1 := by simp [ip,f]
  have hh : ip h h = 1 := by
    have q : (Real.sqrt 2 : ℂ)^2 = 2 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
    simp [ip,h,map_ofNat]
    linear_combination q / 2
  let v (s : Seed D) (x : X D) := if label s.1 x = s.2 then f else h
  let u (s : Seed D) := tens (v s)
  have unit (s : Seed D) : ‖u s‖ = 1 := by
    have e := tensorDot (v s) (v s)
    have a (k : X D) : ip (v s k) (v s k) = 1 := by unfold v; split <;> assumption
    rw [inner_self_eq_norm_sq_to_K] at e
    simp only [a,prod_const_one] at e
    have b : ‖u s‖^2 = 1 := by
      have w := congrArg (fun z : ℂ => ‖z‖) e
      simpa [u,norm_pow,abs_of_nonneg] using w
    nlinarith [norm_nonneg (u s)]
  have l (s : Seed D) (x : X D) (e : label s.1 x = s.2) : P (false,x) (u s) = u s := by
    ext z
    simp only [P,PiLp.toLp_apply,u,tens,Bool.false_eq_true,ite_false]
    rw [← mul_prod_erase _ _ (mem_univ x)]
    cases b : z x <;> simp [signZ,v,e,f]
  have r (s : Seed D) (y : X D) (e : label s.1 y = s.2) : P (true,y) (u s) = u s := by
    ext z
    simp only [P,PiLp.toLp_apply,u,tens,ite_true]
    apply prod_congr rfl
    intro k _
    by_cases a : k ∈ hood y
    · have b : label s.1 k ≠ s.2 := e ▸ separate s.1 k y ((near _ _).mp a)
      simp [v,b,h]
    · simp [shift,a]
  refine ⟨u,unit,?_⟩
  intro x y n
  have t : (Fintype.card (Seed D) : ℝ) ≤ 18 * (bucket x y).card := by exact_mod_cast freq x y n
  refine t.trans (mul_le_mul_of_nonneg_left ?_ (by norm_num))
  calc
    _ = ∑ _ ∈ bucket x y, (1:ℝ) := by simp
    _ ≤ ∑ s ∈ bucket x y, corr (u s) (false,x) (true,y) := by
      refine sum_le_sum fun s hs => ?_
      obtain ⟨_,a,b⟩ := mem_filter.mp hs
      simp [corr,l s x a,r s y b,inner_self_eq_norm_sq_to_K,unit]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => norm_nonneg _)

def edgeMass (w : Law D) := ∑ i, ∑ j ∈ nb i, w.q i j

lemma integrate {K : Type} [Fintype K] (w : Law D) (u : K → Ket D) (hu : ∀ k, ‖u k‖ = 1) :
    (∑ i, ∑ j, w.q i j * (∑ k, corr (u k) i j)) ≤ Fintype.card K * g w := by
  have t := sum_le_sum (s := univ) (fun k _ => valueBound w (u k) (hu k))
  simp only [sum_const,card_univ,nsmul_eq_mul,payoff] at t
  simp only [mul_sum]
  rw [sum_comm] at t
  simpa only [sum_comm (s := (univ : Finset K)) (t := (univ : Finset (Site D)))] using t

lemma restBound (w : Law D) : 1 - edgeMass w ≤ 20 * g w := by
  obtain ⟨u,hu,z⟩ := seedStates (D := D)
  obtain ⟨a,b,ha,hb,l,r⟩ := axes (D := D)
  let N := (Fintype.card (Seed D) : ℝ)
  have hn : 0 < N := by unfold N; positivity
  have pt (i j : Site D) : N * (w.q i j - (if j ∈ nb i then w.q i j else 0)) ≤
      N * (w.q i j * corr a i j) + N * (w.q i j * corr b i j) +
      18 * (w.q i j * (∑ s, corr (u s) i j)) := by
    have aa : 0 ≤ corr a i j := norm_nonneg _
    have bb : 0 ≤ corr b i j := norm_nonneg _
    have cc : 0 ≤ ∑ s, corr (u s) i j := sum_nonneg fun _ _ => norm_nonneg _
    have qw := w.nn i j
    split_ifs with e
    · rw [sub_self,mul_zero]; positivity
    have p : N ≤ N * corr a i j + N * corr b i j + 18 * ∑ s, corr (u s) i j := by
      obtain ⟨s,x⟩ := i
      obtain ⟨t,y⟩ := j
      cases s <;> cases t
      · rw [l,mul_one]; exact (le_add_of_nonneg_right (by positivity)).trans (le_add_of_nonneg_right (by positivity))
      · have c : ¬inc x y := by simpa [support] using e
        exact (z x y c).trans (le_add_of_nonneg_left (by positivity))
      · have c : ¬inc y x := by simpa [support,incSym x y] using e
        simp_rw [corrSym _ (true,x) (false,y)]
        exact (z y x c).trans (le_add_of_nonneg_left (by
          have v : 0 ≤ corr a (false,y) (true,x) := norm_nonneg _
          have d : 0 ≤ corr b (false,y) (true,x) := norm_nonneg _
          positivity))
      · rw [r,mul_one]; exact (le_add_of_nonneg_left (by positivity)).trans (le_add_of_nonneg_right (by positivity))
    linarith only [mul_le_mul_of_nonneg_left p qw]
  have t := sum_le_sum (s := univ) (fun i _ => sum_le_sum (s := univ) (fun j _ => pt i j))
  simp only [sum_add_distrib,← mul_sum,sum_sub_distrib,w.total,← sum_filter,
    filter_mem_eq_inter,univ_inter] at t
  apply le_of_mul_le_mul_left _ hn
  have k : N * (1-edgeMass w) ≤ N * payoff w a + N * payoff w b +
      18 * ∑ i, ∑ j, w.q i j * ∑ s, corr (u s) i j := t
  have m : (∑ i, ∑ j, w.q i j * ∑ s, corr (u s) i j) ≤ N*g w := integrate w u hu
  linarith only [k,m,mul_le_mul_of_nonneg_left (valueBound w a ha) hn.le,
    mul_le_mul_of_nonneg_left (valueBound w b hb) hn.le]
#print axioms seedStates
#print axioms integrate
#print axioms restBound
end Cube
