import Lower
open Finset
noncomputable section
namespace Star

lemma oneSpecial (n : ℕ) {a b m : ℝ} (hb : 0 ≤ b) (hm : 0 ≤ m)
    (e : a + n*b = ((n:ℝ)+1)*m) : a*b^n ≤ m^(n+1) := by
  rcases n with _|n
  · simp at e; simp [e]
  rcases hb.eq_or_lt with h|h
  · rw [← h,zero_pow (Nat.succ_ne_zero _),mul_zero]; positivity
  have t := one_add_mul_le_pow (show -2 ≤ m/b-1 by
    linarith [div_nonneg hm h.le]) (n+1)
  rw [add_sub_cancel,div_pow] at t
  have k := (le_div_iff₀ (by positivity : 0 < b^(n+1))).mp t
  have l : a ≤ m*(1+↑(n+1:ℕ)*(m/b-1)) := by
    have q : (0:ℝ) ≤ ↑(n+1:ℕ)*(m-b)^2 := by positivity
    have d := congrArg (fun x => x*b) e
    field_simp
    nlinarith
  calc
    _ ≤ m*(1+↑(n+1:ℕ)*(m/b-1))*b^(n+1) := mul_le_mul_of_nonneg_right l (by positivity)
    _ ≤ _ := by rw [mul_assoc, pow_succ m (n+1),mul_comm _ m]; exact mul_le_mul_of_nonneg_left k hm

variable {I : Type} [DecidableEq I]
def omitOne (s : Finset I) (x : I → ℝ) := ∑ i ∈ s, ∏ j ∈ s.erase i, x j

lemma step (s : Finset I) (x : I → ℝ) (i : I) (h : i ∉ s) :
    omitOne (insert i s) x = (∏ j ∈ s, x j) + x i * omitOne s x := by
  unfold omitOne
  rw [sum_insert h,erase_insert h,mul_sum]
  congr 1
  refine sum_congr rfl fun j hj => ?_
  have ne : i ≠ j := by rintro rfl; contradiction
  rw [erase_insert_of_ne ne,prod_insert (by simp [h])]

theorem means (x : I → ℝ) (hx : ∀ i, 0 ≤ x i) (s : Finset I) {m : ℝ}
    (hm : 0 ≤ m) (e : ∑ i ∈ s, x i = s.card * m) :
    (∏ i ∈ s, x i) ≤ m^s.card ∧ omitOne s x ≤ s.card * m^(s.card-1) := by
  induction s using Finset.induction_on generalizing m with
  | empty => simp [omitOne]
  | @insert i s h ih =>
    rw [sum_insert h,card_insert_of_notMem h,Nat.cast_add,Nat.cast_one] at e
    rw [prod_insert h,step s x i h,card_insert_of_notMem h,Nat.add_sub_cancel]
    cases k : s.card with
    | zero =>
      have f := card_eq_zero.mp k
      subst s
      simp at e
      simp [omitOne,e]
    | succ n =>
      let b := (∑ j ∈ s, x j)/(s.card:ℝ)
      have hb : 0 ≤ b := div_nonneg (sum_nonneg fun j _ => hx j) (by positivity)
      have eq : ∑ j ∈ s, x j = s.card * b := by
        unfold b
        have c : (s.card:ℝ) ≠ 0 := by rw [k]; positivity
        field_simp
      obtain ⟨a,d⟩ := ih hb eq
      rw [eq,k] at e
      rw [k] at a d
      refine ⟨(mul_le_mul_of_nonneg_left a (hx i)).trans (oneSpecial _ hb hm e),?_⟩
      refine (add_le_add a (mul_le_mul_of_nonneg_left d (hx i))).trans ?_
      rw [Nat.succ_sub_one]
      let w := (b + (n+1:ℕ)*x i) / ((n:ℝ)+2)
      have aux : w + n*b = ((n:ℝ)+1)*m := by
        unfold w
        push_cast at *
        field_simp
        nlinarith [congrArg (fun r : ℝ => r*((n:ℝ)+1)) e]
      have j := oneSpecial n hb hm aux
      calc
        _ = ((n:ℝ)+2) * (w*b^n) := by
          unfold w
          push_cast
          rw [pow_succ]
          field_simp
        _ ≤ _ := by
          rw [show (((n+1+1:ℕ):ℝ)) = (n:ℝ)+2 by push_cast; ring]
          exact mul_le_mul_of_nonneg_left j (by positivity)

theorem envelope (s : Finset I) (n : ℕ) (hn : s.card = n+1)
    (x y : I → ℝ) (h : ∀ i, x i ^ 2 + y i ^ 2 ≤ 1) :
    (∑ i ∈ s, y i * ∏ j ∈ s.erase i, x j)^2 ≤
      ((n:ℝ)+1) * (1-1/((n:ℝ)+1))^n := by
  let b := (∑ i ∈ s, x i ^ 2)/((n:ℝ)+1)
  have hb : 0 ≤ b := by unfold b; positivity
  have e : ∑ i ∈ s, x i ^ 2 = s.card * b := by unfold b; rw [hn]; push_cast; field_simp
  have d := (means (fun i => x i^2) (fun i => sq_nonneg _) s hb e).2
  have t := sum_le_sum (s := s) (fun i _ => h i)
  rw [sum_add_distrib,e,sum_const,nsmul_eq_mul,mul_one,hn] at t
  rw [hn,Nat.add_sub_cancel] at d
  push_cast at t d
  have a : (∑ i ∈ s, y i ^ 2) ≤ ((n:ℝ)+1) * (1-b) := by linarith
  have z := sum_mul_sq_le_sq_mul_sq s y (fun i => ∏ j ∈ s.erase i, x j)
  simp only [← prod_pow] at z
  refine z.trans ((mul_le_mul a d (sum_nonneg fun i _ => prod_nonneg fun j _ =>
    sq_nonneg _) ((show 0 ≤ ∑ i ∈ s, y i ^ 2 by positivity).trans a)).trans ?_)
  have k : 0 ≤ 1-1/((n:ℝ)+1) :=
    sub_nonneg.mpr ((div_le_iff₀ (by positivity)).mpr (by simp))
  cases n with
  | zero => simp; linarith
  | succ n =>
    let r := ((n+1:ℕ):ℝ)
    have hr : 0 < r := by unfold r; positivity
    have u : (r+1)*(1-b) + r*(b/(1-1/(r+1))) = (r+1)*1 := by
      rw [show 1-1/(r+1) = r/(r+1) by field_simp; ring]
      field_simp
      ring
    have c := oneSpecial (n+1) (div_nonneg hb k) zero_le_one u
    rw [one_pow,div_pow] at c
    have p : 0 < 1-1/(r+1) := by rw [show 1-1/(r+1) = r/(r+1) by field_simp;ring]; positivity
    rw [← mul_div_assoc,div_le_iff₀ (by exact pow_pos p _),one_mul] at c
    exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left c (show 0 ≤ r+1 by positivity))

#print axioms oneSpecial
#print axioms step
#print axioms means
#print axioms envelope
end Star
