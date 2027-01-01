import Gate
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Receipt
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1200000
open Finset
variable {I : Type*}

/-! Only measured masses enter these scalar F09 statements. -/
def D (m : ℝ) := 1 - m^2

theorem operator_cell (t : ℝ) (x : Nine.Reading) :
    Nine.defect t x = Nine.scl (D (Nine.μ t)) (Nine.P t x) :=
  (Nine.residual_output t x).2

theorem merge (s : Finset I) (w m : I → ℝ) (b : ℝ)
    (avg : ∑ i ∈ s, w i * (m i - b) = 0) :
    (∑ i ∈ s, w i) * D b - ∑ i ∈ s, w i * D (m i) =
        ∑ i ∈ s, w i * (m i - b)^2 := by
  have hh : (∑ i ∈ s, w i) * D b - ∑ i ∈ s, w i * D (m i) =
      (∑ i ∈ s, w i * (m i - b)^2) + 2*b*(∑ i ∈ s, w i * (m i - b)) := by
    rw [sum_mul, ← sum_sub_distrib, mul_sum, ← sum_add_distrib]
    exact sum_congr rfl (fun i _ => by unfold D; ring)
  rwa [avg,mul_zero,add_zero] at hh

theorem no_extra_loss (s : Finset I) (w m : I → ℝ) (b : ℝ)
    (avg : ∑ i ∈ s, w i * (m i - b) = 0) (pos : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i) * D b = ∑ i ∈ s, w i * D (m i) ↔
       ∀ i ∈ s, w i = 0 ∨ m i = b := by
  rw [← sub_eq_zero, merge s w m b avg,
    sum_eq_zero_iff_of_nonneg (fun i hi => mul_nonneg (pos i hi) (sq_nonneg _))]
  simp only [mul_eq_zero, sq_eq_zero_iff, sub_eq_zero]

theorem remedy (p : ℝ) :
    D (2*p-1) = 4*p*(1-p) ∧ D 1 = 0 ∧ D (-1) = 0 := by
  unfold D
  refine ⟨?_,?_,?_⟩ <;> ring

theorem crossing (x : ℝ) (_h : 0 ≤ x) (u : x ≤ 1) :
    3*((6/7)^2+4/147*x)^2 - 64*(4/147*x) = 0 ↔ x = 1 := by
  constructor
  · intro e
    have a : (x-1)*(x-729) = 0 := by nlinarith
    rcases mul_eq_zero.mp a with hx | hx <;> linarith
  · intro e; rw [e]; norm_num

theorem radius_axis (b : ℝ) :
    D b = 1/2 ↔ b^2 = 1/2 := by
  unfold D
  constructor <;> intro <;> linarith

theorem phase_half :
    (D (1/16) : ℝ) = 255/256 ∧ D (3/32) = 1015/1024 ∧ D (45/64) = 2071/4096 ∧
    (D 1 + D 0) /2 = 1/2 := by unfold D; norm_num

/-! On a single attained affine fibre. Characters are real signs. Orthogonality
is the finite cancellation hypothesis over all restricted binary characters. -/
section
variable [Fintype I] [DecidableEq I]

theorem all_parities (p : I → ℝ) (χ : I → I → ℝ)
    (hc : ∀ i j, ∑ a, χ a i * χ a j = if i=j then (Fintype.card I : ℝ) else 0) :
    ∑ a, D (∑ i, χ a i * p i) =
      (Fintype.card I : ℝ) * (1 - ∑ i, (p i)^2) := by
  have sc : ∀ i j, ∑ a, (χ a i * p i) * (χ a j * p j) =
        if i=j then (Fintype.card I : ℝ)*(p i)^2 else 0 := by
    intro i j
    calc
      _ = ∑ a, (χ a i * χ a j) * (p i * p j) :=
        sum_congr rfl (fun a _ => by ring)
      _ = _ := by rw [← sum_mul, hc];split <;> simp_all only [zero_mul,pow_two]
  have h : ∑ a, (∑ i, χ a i * p i)^2 = (Fintype.card I : ℝ) * ∑ i, (p i)^2 := by
    simp only [pow_two, sum_mul, mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    rw [sum_comm]
    simp only [sc]
    simp [pow_two]
  unfold D
  rw [sum_sub_distrib, sum_const, h, card_univ, nsmul_eq_mul]
  ring

theorem maximal_iff (p : I → ℝ) (χ : I → I → ℝ)
    (hc : ∀ i j, ∑ a, χ a i * χ a j = if i=j then (Fintype.card I : ℝ) else 0)
    (hp : ∑ i, p i = 1) (q : ℝ) (hq : (Fintype.card I : ℝ) * q = 1) :
    (∑ a, D (∑ i, χ a i * p i)) = (Fintype.card I : ℝ) - 1 ↔ ∀ i, p i = q := by
  have he : ∑ i, (p i - q)^2 = (∑ i, (p i)^2) - q := by
    simp_rw [sub_sq]
    rw [sum_add_distrib, sum_sub_distrib,sum_const, card_univ,nsmul_eq_mul,
        ← sum_mul, ← mul_sum, hp]
    rw [pow_two, ← mul_assoc (Fintype.card I : ℝ), hq]
    ring
  rw [all_parities _ _ hc]
  have hn : (Fintype.card I : ℝ) ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have aux : (Fintype.card I : ℝ) * (1 - ∑ i, (p i)^2) =
      (Fintype.card I : ℝ) - 1 ↔ ∑ i, (p i-q)^2 = 0 := by
    rw [he, ← mul_eq_zero_iff_right hn]
    constructor <;> intro h <;> nlinarith
  rw [aux, sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)]
  simp [sub_eq_zero]
end

/-! No calendar or probabilistic update. The natural index counts completed
deliveries in a single cell. A missing or unverified delivery has no entry. -/

def Small (e : ℕ → ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N, ∀ n : ℕ, N ≤ n → |e n| ≤ δ*n

def Upper (s : ℕ → ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N, ∀ n : ℕ, N ≤ n → s n ≤ δ*(n:ℝ)^2

def score (e : ℕ → ℝ) (n : ℕ) := ∑ t ∈ range n, e t * (e (t+1) - e t)
def activity (e : ℕ → ℝ) (n : ℕ) := ∑ t ∈ range n, (e (t+1) - e t)^2

theorem ledger (e : ℕ → ℝ) (n : ℕ) :
    e n ^2 - e 0 ^2 = 2 * score e n + activity e n := by
  rw [← sum_range_sub (fun t => (e t)^2) n]
  unfold score activity
  rw [mul_sum, ← sum_add_distrib]
  exact sum_congr rfl (fun t _ => by ring)

theorem exact_feedback (e : ℕ → ℝ) (start : e 0 = 0)
    (bounded : ∀ n, |e (n+1) - e n| ≤ 2) : Small e ↔ Upper (score e) := by
  constructor
  · intro h δ hδ
    obtain ⟨N,hN⟩ := h (min δ 1) (lt_min hδ zero_lt_one)
    refine ⟨N,fun n hn => ?_⟩
    have sq := sq_le_sq.mpr (le_trans (hN n hn) (le_abs_self _))
    rw [mul_pow] at sq
    have aux : (min δ 1)^2 ≤ δ := by
      rcases le_total δ 1 with t | t
      · rw [min_eq_left t]; nlinarith
      · rw [min_eq_right t]; simpa using t
    have q : 0 ≤ activity e n := sum_nonneg (fun _ _ => sq_nonneg _)
    have tel := ledger e n
    rw [start] at tel
    nlinarith [sq.trans (mul_le_mul_of_nonneg_right aux (sq_nonneg (n:ℝ)))]
  · intro h δ hδ
    obtain ⟨N,hN⟩ := h (δ^2/4) (by positivity)
    obtain ⟨M,hM⟩ := exists_nat_ge (8/δ^2)
    refine ⟨max N M,fun n hn => ?_⟩
    have aux : 8 ≤ n * δ^2 := (div_le_iff₀ (by positivity : 0 < δ^2)).mp
      (hM.trans (Nat.cast_le.mpr (le_of_max_le_right hn)))
    have cost : activity e n ≤ 4*n := by
      calc
        _ ≤ ∑ _t ∈ range n, (2:ℝ)^2 :=
           sum_le_sum fun t _ => sq_le_sq.mpr ((bounded t).trans (le_abs_self _))
        _ = _ := by rw [sum_const, card_range, nsmul_eq_mul]; ring
    have tel := ledger e n
    rw [start] at tel
    have nn : (0:ℝ) ≤ n := Nat.cast_nonneg _
    have h' : e n ^2 ≤ (δ*n)^2 := by
      nlinarith [mul_le_mul_of_nonneg_right aux nn, hN n (le_of_max_le_left hn)]
    simpa only [abs_of_nonneg (mul_nonneg hδ.le nn)] using (sq_le_sq.mp h')

def α : ℝ := Real.sqrt 2 / 2

theorem tau : 0 < α ∧ α < 1 ∧ α^2 = 1/2 ∧ Irrational α := by
  have h : 0 < α := by unfold α; positivity
  have q : α^2 = 1/2 := by
    unfold α
    rw [div_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  refine ⟨h,by nlinarith,q,?_⟩
  simpa [α] using irrational_sqrt_two.div_natCast (show (2:ℕ) ≠ 0 by decide)

def aligned : ℕ → ℕ
  | 0 => 0
  | n+1 =>
    let b := aligned n
    if 2*b^2 < (n+1)^2 then b+1 else b-1

theorem comparator (n b : ℕ) :
    2*b^2 < n^2 ↔ (b:ℝ) < n*α := by
  have q : ((n:ℝ)*α)^2 = (n:ℝ)^2/2 := by
    rw [mul_pow, tau.2.2.1];ring
  rw [← sq_lt_sq₀ (Nat.cast_nonneg _) (mul_nonneg (Nat.cast_nonneg _) tau.1.le), q]
  have cast : 2*b^2 < n^2 ↔ (2:ℝ)*(b:ℝ)^2 < (n:ℝ)^2 := by norm_cast
  rw [cast]
  constructor <;> intro <;> linarith

theorem control (n : ℕ) : aligned n ≤ n ∧ aligned n % 2 = n % 2 ∧
    |(aligned n : ℝ) - n * α| < 1 := by
  induction n with
  | zero => simp [aligned]
  | succ n ih =>
    obtain ⟨a,b,h⟩ := ih
    obtain ⟨p,q⟩ := abs_lt.mp h
    have ns : ((n+1:ℕ):ℝ) * α ≠ (aligned n:ℝ) :=
      (tau.2.2.2.natCast_mul (Nat.succ_ne_zero n)).ne_nat _
    rw [aligned]
    split
    next h =>
      have s := (comparator _ _).mp h
      push_cast at s
      refine ⟨by omega, by omega, ?_⟩
      rw [abs_lt]
      push_cast
      constructor <;> linarith [tau.2.1]
    next h =>
      have s := lt_of_le_of_ne (le_of_not_gt (mt (comparator _ _).mpr h)) ns
      have hn : 1 ≤ aligned n := by
        by_contra hz
        have hb : aligned n = 0 := by omega
        rw [hb, Nat.cast_zero] at s
        exact not_lt_of_ge (mul_nonneg (Nat.cast_nonneg _) tau.1.le) s
      refine ⟨by omega, by omega, ?_⟩
      rw [abs_lt, Nat.cast_sub hn]
      push_cast at s ⊢
      constructor <;> linarith [tau.1]

theorem convergence : Small (fun n => (aligned n : ℝ) - n*α) := by
  intro δ hd
  obtain ⟨N,hN⟩ := exists_nat_ge (1/δ)
  refine ⟨N,fun n hn => (control n).2.2.le.trans ?_⟩
  rw [mul_comm]
  exact (div_le_iff₀ hd).mp (hN.trans (Nat.cast_le.mpr hn))

theorem finite_obstruction (u v : ℕ) :
    (((u:ℝ)-v)/(u+v))^2 ≠ 1/2 := by
  intro h
  have h' : ((u:ℝ)-v)/(u+v) = α ∨ ((u:ℝ)-v)/(u+v) = -α :=
    sq_eq_sq_iff_eq_or_eq_neg.mp (h.trans tau.2.2.1.symm)
  have h₁ := tau.2.2.2.ne_rational ((u:ℤ)-v) ((u:ℤ)+v)
  have h₂ := tau.2.2.2.ne_rational ((v:ℤ)-u) ((u:ℤ)+v)
  push_cast at h₁ h₂
  rcases h' with t | t
  · exact h₁ t.symm
  · apply h₂
    rw [← neg_sub, neg_div, t, neg_neg]


/-!
Sharp binary offer theorem. L and R are cumulative minimum increments
of the two signed discrepancies e and -e. A tie can use either extremum.
-/
def step (f : ℕ → ℝ) (n : ℕ) := f (n+1) - f n
def Available (L R : ℕ → ℝ) := ∀ n, -1 ≤ step L n ∧ -1 ≤ step R n ∧ step L n ≤ -step R n
def Admit (L R e : ℕ → ℝ) :=
  e 0 = 0 ∧ ∀ n, step e n = step L n ∨ step e n = -step R n
def Spare (L : ℕ → ℝ) :=
  ∀ δ : ℝ, 0 < δ → ∃ N, ∀ n : ℕ, N ≤ n → ∀ i, i ≤ n → L n - L i ≤ δ*n
def Greedy (L R e : ℕ → ℝ) :=
  Admit L R e ∧ ∀ n, (0 < e n → step e n = step L n) ∧
    (e n < 0 → step e n = -step R n)
def serve (L R : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 =>
    let z := serve L R n
    z + if 0 ≤ z then step L n else -step R n

theorem online (L R : ℕ → ℝ) : Greedy L R (serve L R) := by
  have he : ∀ n, step (serve L R) n = if 0 ≤ serve L R n then step L n else -step R n := by
    intro n
    simp only [step,serve]
    ring
  refine ⟨⟨rfl, fun n => ?_⟩,fun n => ?_⟩
  · rw [he]
    split <;> simp
  · rw [he]
    exact ⟨fun h => ite_eq_left h.le,fun h => ite_eq_right (not_le.mpr h)⟩

theorem lower_bound (L e : ℕ → ℝ) (rate : ∀ n, step L n ≤ step e n)
    (limit : Small e) : Spare L := by
  have mono : Monotone (fun n => e n - L n) := by
    apply monotone_nat_of_le_succ
    intro n
    have t := rate n
    unfold step at t
    linarith
  intro δ hd
  have hp : 0 < δ/2 := by linarith
  obtain ⟨N,hN⟩ := limit (δ/2) hp
  let A := ∑ i ∈ range N, |e i|
  obtain ⟨M,hM⟩ := exists_nat_ge (A / (δ/2))
  refine ⟨max N M, fun n hn i hi => ?_⟩
  have ml : e i - L i ≤ e n - L n := mono hi
  have hn' := (le_abs_self _).trans (hN n (le_of_max_le_left hn))
  have hq : -e i ≤ δ / 2 * n := by
    apply le_trans (neg_le_abs _)
    by_cases t : N ≤ i
    · exact (hN i t).trans (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hi) hp.le)
    · have a : |e i| ≤ A :=
        Finset.single_le_sum (f := fun j => |e j|) (fun _ _ => abs_nonneg _)
          (mem_range.mpr (lt_of_not_ge t))
      rw [mul_comm]
      exact a.trans ((div_le_iff₀ hp).mp (hM.trans (Nat.cast_le.mpr (le_of_max_le_right hn))))
  linarith

theorem forced (L R e : ℕ → ℝ) (offer : Available L R)
    (legal : Admit L R e) (limit : Small e) : Spare L ∧ Spare R := by
  have refl : Small (fun n => -e n) := by simpa [Small] using limit
  refine ⟨lower_bound L e (fun n => ?_) limit,lower_bound R _ (fun n => ?_) refl⟩
  · have t := (offer n).2.2
    rcases legal.2 n with h | h <;> linarith
  · have t := (offer n).2.2
    have q : step (fun n => -e n) n = -step e n := by unfold step; dsimp; ring
    rw [q]
    rcases legal.2 n with h | h <;> linarith

theorem excursion (L e : ℕ → ℝ) (h0 : e 0 = 0)
    (h : ∀ n, step e n ≤ 1 ∧ (0 < e n → step e n = step L n))
    (n : ℕ) : ∃ i, i ≤ n ∧ e n ≤ 1 + (L n - L i) := by
  induction n with
  | zero => exact ⟨0,le_rfl,by rw [h0];linarith⟩
  | succ n ih =>
    by_cases t : 0 < e n
    · obtain ⟨i,hi,he⟩ := ih
      have r := (h n).2 t
      unfold step at r
      exact ⟨i,Nat.le_succ_of_le hi,by linarith⟩
    · have r := (h n).1
      unfold step at r
      exact ⟨n+1,le_rfl,by linarith⟩

theorem greedy_limit (L R e : ℕ → ℝ) (offer : Available L R)
    (localRule : Greedy L R e) (feasible : Spare L ∧ Spare R) : Small e := by
  have hb : ∀ n, -1 ≤ step e n ∧ step e n ≤ 1 := by
    intro n
    obtain ⟨a,b,c⟩ := offer n
    rcases localRule.1.2 n with h | h <;> constructor <;> linarith
  intro δ hd
  have hp : 0 < δ/2 := by linarith
  obtain ⟨A,hA⟩ := feasible.1 (δ/2) hp
  obtain ⟨B,hB⟩ := feasible.2 (δ/2) hp
  obtain ⟨M,hM⟩ := exists_nat_ge (1 / (δ/2))
  refine ⟨max (max A B) M,fun n hn => ?_⟩
  have ne : ∀ j, step (fun k => -e k) j ≤ 1 ∧
      (0 < -e j → step (fun k => -e k) j = step R j) := by
    intro j
    have q : step (fun k => -e k) j = -step e j := by unfold step;dsimp;ring
    rw [q]
    exact ⟨by linarith [(hb j).1],fun h => by rw [(localRule.2 j).2 (by linarith),neg_neg]⟩
  obtain ⟨i,hi,x⟩ := excursion L e localRule.1.1 (fun j => ⟨(hb j).2,(localRule.2 j).1⟩) n
  obtain ⟨j,hj,y⟩ := excursion R (fun k => -e k) (by simp [localRule.1.1]) ne n
  have one : 1 ≤ n * (δ/2) :=
    (div_le_iff₀ hp).mp (hM.trans (Nat.cast_le.mpr (le_of_max_le_right hn)))
  rw [abs_le]
  constructor
  · linarith [hB n (by omega) j hj]
  · linarith [hA n (by omega) i hi]

theorem sharp (L R : ℕ → ℝ) (offer : Available L R) :
    (∃ e, Admit L R e ∧ Small e) ↔ Spare L ∧ Spare R := by
  constructor
  · rintro ⟨e,h,f⟩
    exact forced L R e offer h f
  · exact fun h => ⟨_,(online L R).1,greedy_limit L R _ offer (online L R) h⟩

theorem best_split :
    59/128 * D (-41/59) + 69/128 * D (49/69) = 16465/32568 ∧
    (59:ℝ)/128 * (-41/59) + 69/128 * (49/69) = 1/16 ∧
    (59:ℝ)/128 * (-41/59-1/16)^2 + 69/128 * (49/69-1/16)^2 =
      D (1/16) - 16465/32568 := by
  unfold D
  norm_num

theorem conditional_extrema (s : Finset I) (w m : I → ℝ) (pos : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i * D (m i)) = (∑ i ∈ s, w i) ↔
      ∀ i ∈ s, w i = 0 ∨ m i = 0 := by
  simp only [D,mul_sub,mul_one,sum_sub_distrib,sub_eq_self,
     sum_eq_zero_iff_of_nonneg (fun i hi => mul_nonneg (pos i hi) (sq_nonneg _))]
  simp

end
end Receipt

#print axioms Receipt.operator_cell
#print axioms Receipt.merge
#print axioms Receipt.no_extra_loss
#print axioms Receipt.remedy
#print axioms Receipt.crossing
#print axioms Receipt.radius_axis
#print axioms Receipt.phase_half
#print axioms Receipt.all_parities
#print axioms Receipt.maximal_iff
#print axioms Receipt.ledger
#print axioms Receipt.exact_feedback
#print axioms Receipt.tau
#print axioms Receipt.comparator
#print axioms Receipt.control
#print axioms Receipt.convergence
#print axioms Receipt.finite_obstruction
#print axioms Receipt.online
#print axioms Receipt.lower_bound
#print axioms Receipt.forced
#print axioms Receipt.excursion
#print axioms Receipt.greedy_limit
#print axioms Receipt.sharp
#print axioms Receipt.best_split
#print axioms Receipt.conditional_extrema
