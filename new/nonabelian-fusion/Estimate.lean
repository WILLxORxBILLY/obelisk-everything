import Origin
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
variable {d : ℕ}

def slope (m : Multi d) (i : Site d) : ℤ :=
  (cut 0 m (i.val+1):ℤ) - cut 0 m i
def diag (eps : ℕ → Bool) (m : Multi d) (i : Site d) :=
  Pivot.diag (Pivot.inc (eps i) (eps (i.val+1))) (slope m i) (cut 0 m i)
def rate (d : ℕ) : ℚ := 1 + (d:ℚ)*(d+6)
theorem rateOne (d : ℕ) : 1 ≤ rate d := by unfold rate; simp; positivity

theorem peak (eps : ℕ → Bool) (m : Multi d) (pos : 0 < wt m) :
    ∃ (i : Site d) (M : ℤ), 1 ≤ M ∧ (∀ j, |slope m j| ≤ M) ∧
      2 ≤ diag eps m i ∧ ((d:ℤ)+2 ≤ M → 2*M^2 ≤ diag eps m i) := by
  obtain ⟨k,_,mx⟩ := exists_max_image univ (fun i => |slope m i|) univ_nonempty
  let M := |slope m k|
  have bound (j) : |slope m j| ≤ M := mx j (mem_univ _)
  let s := univ.filter (fun j : Site d => 0 < cut 0 m (j.val+1))
  have n : s.Nonempty := by
    by_contra bad
    have e : m = 0 := by
      funext i
      have t : i.castSucc ∉ s := fun v => bad ⟨_,v⟩
      simpa [s,cut,Nat.succ_le_of_lt i.isLt] using t
    simp [wt,e] at pos
  let r := s.min' n
  have rp : 0 < cut 0 m (r.val+1) := (mem_filter.mp (min'_mem s n)).2
  have rz : cut 0 m r = 0 := by
    by_contra v
    have h : r.val ≠ 0 := fun g => v (by simp [cut,g])
    let j : Site d := ⟨r.val-1,by omega⟩
    have a : j.val+1 = r.val := by dsimp [j]; omega
    have b : j ∈ s := mem_filter.mpr ⟨mem_univ _,a.symm ▸ Nat.pos_of_ne_zero v⟩
    have c : r ≤ j := min'_le s j b
    change r.val ≤ r.val-1 at c
    omega
  have low : 1 ≤ M := by
    have h := bound r
    unfold slope at h
    apply le_trans _ h
    rw [rz,Int.natCast_zero,sub_zero,abs_of_nonneg (by omega)]
    omega
  by_cases h : (d:ℤ)+2 ≤ M
  · have step (t : ℕ) (ht : t ≤ d) : (cut 0 m t : ℤ) ≤ (t:ℤ)*M := by
      induction t with
      | zero => simp [cut]
      | succ t ih =>
        have g := (abs_le.mp (bound ⟨t,by omega⟩)).2
        change (cut 0 m (t+1):ℤ)-cut 0 m t ≤ M at g
        push_cast
        linarith [ih (by omega)]
    have u := Pivot.large (eps k) (eps (k.val+1)) d (cut 0 m k) (cut 0 m (k.val+1)) M
      (by omega) h ((step k (by omega)).trans (mul_le_mul_of_nonneg_right (by omega) (by omega))) rfl
    exact ⟨k,M,low,bound,le_trans (by nlinarith : 2 ≤ 2*M^2) u,fun _ => u⟩
  · refine ⟨r,M,low,bound,?_,fun v => (h v).elim⟩
    unfold diag slope
    rw [rz,Int.natCast_zero,sub_zero]
    exact Pivot.first _ _ _ (by omega)

theorem loss {i j : Site d} {m : Multi d} {p : ℕ} (h : hits i j p m) :
    wt (interval i j p m) + p ≤ wt m := by
  have n := segNe h.1
  have a : p • seg i j ≤ m := (segLe _ _ _ _).mpr h.2.2
  have w : p ≤ wt (p • seg i j) := by
    have hn : 1 ≤ wt (seg i j) := Nat.pos_of_ne_zero (fun z => n (zero z))
    simp only [wt,Pi.smul_apply,smul_eq_mul,← Finset.mul_sum]
    exact le_trans (le_of_eq (Nat.mul_one p).symm) (Nat.mul_le_mul_left _ hn)
  rw [← dropSeg]
  apply le_trans (Nat.add_le_add_left w _)
  unfold wt
  rw [← sum_add_distrib]
  exact sum_le_sum fun k _ => by rw [Pi.sub_apply,Nat.sub_add_cancel (a k)]

theorem priceBound {eps : ℕ → Bool} {m : Multi d} {M : ℤ} {i j : Site d} {p : ℕ}
    (h : hits i j p m) (mn : 1 ≤ M) (bd : ∀ j, |slope m j| ≤ M)
    (nz : 2 ≤ diag eps m i) (big : (d:ℤ)+2 ≤ M → 2*M^2 ≤ diag eps m i) :
    |(if j < i then weight eps 0 j (interval i j p m) - (p+1:ℚ)/5
      else (1-(p:ℚ))/5 - weight eps 0 j (interval i j p m))| ≤
        D eps 0 i m * ((d:ℚ)+2+2*p) := by
  let B := Pivot.inc (eps j) (eps (j.val+1)) + 5*slope m j
  have bn : |B| ≤ 5*M+2 := by
    have t := bd j
    have g : 0 ≤ Pivot.inc (eps j) (eps (j.val+1)) ∧ Pivot.inc (eps j) (eps (j.val+1)) ≤ 2 :=
      by cases eps j <;> cases eps (j.val+1) <;> decide
    unfold B
    rw [abs_le] at t ⊢
    omega
  have a : p • seg i j ≤ m := (segLe _ _ _ _).mpr h.2.2
  have b : weight eps 0 j m = (B:ℚ)/5 := by unfold weight B slope; push_cast; ring
  have hi : i.val ≠ j.val := fun g => h.1 (Fin.ext g)
  have hn := h.2.1
  have t := Pivot.majorant d M p B (diag eps m i) (by omega) mn (by omega) bn nz big (decide (j < i))
  have z : D eps 0 i m = (diag eps m i : ℚ)/2 := rfl
  rw [z,← dropSeg]
  rcases lt_or_gt_of_ne h.1 with g|g
  · have e := weightDelta g eps 0 p j m a
    simp only [jumpAt,g.ne.symm,b,ite_true,ite_false,neg_one_mul] at e
    simp only [not_lt_of_ge g.le,ite_false,decide_false,Bool.false_eq_true] at t ⊢
    have y : 2 * |1-(B:ℚ)-6*p| ≤ 5*(diag eps m i:ℚ)*(d+2+2*p) := by exact_mod_cast t
    rw [abs_le]
    have lo := neg_le_abs (1-(B:ℚ)-6*p)
    have up := le_abs_self (1-(B:ℚ)-6*p)
    constructor <;> linarith
  · rw [symSeg i j] at a ⊢
    have e := weightDelta g eps 0 p j m a
    simp only [jumpAt,b,ite_true,one_mul] at e
    simp only [g,ite_true,decide_true] at t ⊢
    have y : 2 * |(B:ℚ)-1-6*p| ≤ 5*(diag eps m i:ℚ)*(d+2+2*p) := by exact_mod_cast t
    rw [abs_le]
    have lo := neg_le_abs ((B:ℚ)-1-6*p)
    have up := le_abs_self ((B:ℚ)-1-6*p)
    constructor <;> linarith


def bank (d n : ℕ) : ℚ :=
  (((d:ℚ)+2+2*n)/(rate d-1) + 2*rate d/(rate d-1)^2) / rate d ^ n
theorem ratePos (d : ℕ) : 0 < rate d := lt_of_lt_of_le zero_lt_one (rateOne d)
theorem bankStep {d : ℕ} (hd : 1 ≤ d) (n : ℕ) :
    ((d:ℚ)+2+2*(n+1:ℚ))/rate d^(n+1) = bank d n - bank d (n+1) := by
  have g : 0 < rate d-1 := by
    have a : 0 < (d:ℚ) := by exact_mod_cast Nat.lt_of_succ_le hd
    unfold rate
    rw [add_sub_cancel_left]
    positivity
  have h := ratePos d
  unfold bank
  push_cast
  rw [pow_succ]
  field_simp
  ring

theorem bankTotal {d : ℕ} (hd : 1 ≤ d) : (d:ℚ)*bank d 0 ≤ 1 := by
  have v : 1 ≤ (d:ℚ) := by exact_mod_cast hd
  simpa [bank,rate] using Pivot.budget _ v

theorem bankBound {d : ℕ} (hd : 1 ≤ d) (n : ℕ) :
    (∑ p ∈ range n, ((d:ℚ)+2+2*(p+1:ℚ))/rate d^(p+1)) ≤ bank d 0 := by
  simp_rw [bankStep hd]
  rw [sum_range_sub']
  apply sub_le_self
  have g := sub_nonneg.mpr (rateOne d)
  have h := ratePos d
  unfold bank
  positivity

theorem offBound {eps : ℕ → Bool} {m : Multi d} {M : ℤ} {i : Site d}
    (hd : 1 ≤ d) (mn : 1 ≤ M) (bd : ∀ j, |slope m j| ≤ M)
    (nz : 2 ≤ diag eps m i) (big : (d:ℤ)+2 ≤ M → 2*M^2 ≤ diag eps m i)
    (f : Series d) (ih : ∀ n, wt n < wt m → |f n| ≤ rate d ^ wt n) (j : Site d) :
    |off eps 0 i j f m| ≤ (D eps 0 i m * rate d^wt m)*bank d 0 := by
  have u : 0 < D eps 0 i m := by
    change 0 < (diag eps m i : ℚ)/2
    have g : 0 < (diag eps m i : ℚ) := by exact_mod_cast (by omega : 0 < diag eps m i)
    positivity
  have r := ratePos d
  apply le_trans _ (mul_le_mul_of_nonneg_left (bankBound hd (wt m)) (by positivity :
    0 ≤ D eps 0 i m * rate d ^ wt m))
  unfold off
  rw [sum_range_succ',mul_sum]
  have no : ¬hits i j 0 m := fun h => h.2.1 rfl
  rw [ite_eq_right no,add_zero]
  apply le_trans (abs_sum_le_sum_abs _ _)
  apply sum_le_sum
  intro p _
  split
  next h =>
    rw [abs_mul]
    apply le_trans (mul_le_mul (priceBound h mn bd nz big) (ih _ (smaller _ _ _ _ h))
      (abs_nonneg _) (by positivity))
    have w := pow_le_pow_right₀ (rateOne d) (loss h)
    rw [pow_add] at w
    push_cast
    rw [← mul_div_assoc,le_div_iff₀ (by positivity)]
    calc
      _ = D eps 0 i m * ((d:ℚ)+2+2*(p+1:ℚ)) *
          (rate d ^ wt (interval i j (p+1) m) * rate d^(p+1)) := by ring
      _ ≤ _ := by
        rw [show D eps 0 i m * rate d ^ wt m * ((d:ℚ)+2+2*(p+1:ℚ)) =
          D eps 0 i m * ((d:ℚ)+2+2*(p+1:ℚ)) * rate d ^ wt m by ring]
        exact mul_le_mul_of_nonneg_left w (by positivity)
  · rw [abs_zero]; positivity

theorem coefficient (eps : ℕ → Bool) (f : Series d) (seed : f 0 = 1)
    (eq : ∀ i m, L eps 0 i f m = 0) (m : Multi d) : |f m| ≤ rate d ^ wt m := by
  induction m using WellFounded.induction (measure wt).wf with
  | h m ih =>
    by_cases z : wt m = 0
    · rw [z,zero z,seed]; simp
    have hd : 1 ≤ d := by
      by_contra bad
      have w : d = 0 := by omega
      subst d
      simp [wt] at z
    obtain ⟨i,M,a,b,c,g⟩ := peak eps m (Nat.pos_of_ne_zero z)
    have v : 0 < D eps 0 i m := by
      change 0 < (diag eps m i : ℚ)/2
      have h : 0 < (diag eps m i : ℚ) := by exact_mod_cast (by omega : 0 < diag eps m i)
      positivity
    have r := ratePos d
    have s : D eps 0 i m * f m = ∑ j, off eps 0 i j f m := sub_eq_zero.mp (eq i m)
    have t : off eps 0 i i f m = 0 := by simp [off,hits]
    rw [← sum_erase_add _ _ (mem_univ i),t,add_zero] at s
    apply le_of_mul_le_mul_left _ v
    rw [← abs_of_pos v,← abs_mul,s,abs_of_pos v]
    apply le_trans (abs_sum_le_sum_abs _ _)
    apply le_trans (sum_le_sum (fun j _ => offBound hd a b c g f ih j))
    rw [sum_const,card_erase_of_mem (mem_univ i),card_univ,Fintype.card_fin,
      Nat.add_sub_cancel,nsmul_eq_mul]
    rw [mul_left_comm]
    exact mul_le_of_le_one_right (by positivity) (bankTotal hd)

#print axioms peak
#print axioms loss
#print axioms priceBound
#print axioms bankBound
#print axioms coefficient
end Radial
