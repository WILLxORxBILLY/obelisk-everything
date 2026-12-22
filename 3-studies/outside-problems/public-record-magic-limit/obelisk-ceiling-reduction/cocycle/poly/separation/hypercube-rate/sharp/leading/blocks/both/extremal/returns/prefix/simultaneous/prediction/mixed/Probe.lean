import Obelisk
import Walk
open Finset Cube Cube.Walk
open scoped InnerProductSpace
noncomputable section
namespace Mix
variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
abbrev Double (H : Type) [NormedAddCommGroup H] := PiLp 2 (fun _ : Bool => H)
def stack (x y : E) : Double E := WithLp.toLp 2 (fun i : Bool => if i then y else x)

theorem stackDot (x y u v : E) :
    ⟪stack x y, stack u v⟫_ℝ = ⟪x,u⟫_ℝ + ⟪y,v⟫_ℝ := by
  simp [stack,PiLp.inner_apply,add_comm]

theorem energyStack (x y : E) : ‖stack x y‖^2 = ‖x‖^2+‖y‖^2 := by
  simp only [← real_inner_self_eq_norm_sq,stackDot]

theorem cancel (a : ℝ) (x y u v : E) :
    ⟪stack (x-u) (a • u),stack (a • y) (y-v)⟫_ℝ =
    a*(⟪x,y⟫_ℝ-⟪u,v⟫_ℝ) := by
  rw [stackDot,real_inner_smul_right,real_inner_smul_left,inner_sub_left,inner_sub_right]
  ring

variable {D : Type} [DecidableEq D] [Fintype D]
theorem sweepCost (L R : X D → E)
    (h : ∀ x y, ¬inc x y → ⟪L x,R y⟫_ℝ = 0)
    (c : ℝ) (t : D → X D → ℝ) (unit : ∀ i x, c^2+(t i x)^2=1) :
    2*(c^(Fintype.card D-1) * (∑ x, ∑ i, t i x * ⟪L x,R (flip x i)⟫_ℝ)) ≤
    (∑ x, ‖L x‖^2) + ∑ x, ‖R x‖^2 := by
  obtain ⟨A,B,n,_,_,s⟩ := sweep L R h c t unit univ
  have e : ∑ x, ⟪L x,A x⟫_ℝ =
      c^(Fintype.card D-1) * ∑ x, ∑ i, t i x * ⟪L x,R (flip x i)⟫_ℝ := by
    simp_rw [s,card_univ,← mul_sum]
  have k : 0 ≤ ∑ x, ‖L x-A x‖^2 := by positivity
  simp only [norm_sub_sq_real,sum_sub_distrib,sum_add_distrib,← mul_sum] at k
  rw [sum_add_distrib] at n
  have z : 0 ≤ ∑ x, ‖B x‖^2 := by positivity
  linarith

-- The two cross differences do not need separate support hypotheses.
theorem channel (L R U V : X D → E)
    (h : ∀ x y, ¬inc x y → ⟪L x,R y⟫_ℝ = ⟪U x,V y⟫_ℝ)
    (c : ℝ) (t : D → X D → ℝ) (unit : ∀ i x, c^2+(t i x)^2=1)
    (a q M : ℝ)
    (cost : (∑ x, ‖L x-U x‖^2)+(∑ y, ‖R y-V y‖^2) ≤ 4*q)
    (norms : (∑ x, ‖U x‖^2)+(∑ y, ‖R y‖^2) ≤ 2*M) :
    2*a*(c^(Fintype.card D-1) * (∑ x, ∑ i, t i x *
      (⟪L x,R (flip x i)⟫_ℝ - ⟪U x,V (flip x i)⟫_ℝ))) ≤ 4*q+2*M*a^2 := by
  have b := sweepCost (fun x => stack (L x-U x) (a • U x))
    (fun y => stack (a • R y) (R y-V y))
    (fun x y e => by rw [cancel,h x y e,sub_self,mul_zero]) c t unit
  simp only [cancel,energyStack,norm_smul,mul_pow,Real.norm_eq_abs,sq_abs,
    sum_add_distrib,← mul_sum] at b
  simp_rw [show ∀ z w : ℝ, z*(a*w)=a*(z*w) from fun z w => by ring,← mul_sum] at b
  linarith only [b,cost,mul_le_mul_of_nonneg_left norms (sq_nonneg a)]

theorem tune {p d a b : ℝ} (ha : 0 < a) (e : a^2=2*b)
    (h : 2*a*(p*d) ≤ 4*b+2*a^2) : p*d ≤ 2*a := by
  apply le_of_mul_le_mul_left _ ha
  nlinarith

theorem firstHit (x y : E) (p : ℝ) (hx : ‖x‖^2 = p) (hy : ‖y‖^2 = p) :
    ‖x-y‖^2 ≤ 4*p := by
  rw [norm_sub_sq_real]
  have h := sq_nonneg ‖x+y‖
  rw [norm_add_sq_real] at h
  linarith

theorem success {B p E' a d b s t k : ℝ}
    (pow : B^2-d ≤ E') (cost : E'-2*B*a ≤ b)
    (filter : b-s ≤ t) (localBound : t ≤ p*k^2+(1-p)*B^2) :
    p*(B^2-k^2) ≤ d+2*B*a+s := by linarith

theorem separation {X Y : Type} (f : X → Y)
    (h : ∃ g : {y // ∃ x, f x = y} → X, ∀ x, g ⟨f x,x,rfl⟩ = x) :
    Function.Injective f :=
  fun _ _ e => (Obelisk.recovery_iff_constant_on_fibres f id).mp h _ _ e

theorem lower {n k : ℕ} (f : (Fin n → Bool) → (Fin k → Bool))
    (h : ∃ g : {y // ∃ x, f x = y} → (Fin n → Bool), ∀ x, g ⟨f x,x,rfl⟩ = x) :
    n ≤ k := by
  have t := Fintype.card_le_of_injective _ (separation f h)
  simp only [Fintype.card_fun,Fintype.card_fin,Fintype.card_bool] at t
  exact (pow_le_pow_iff_right₀ (by norm_num : (1:ℕ) < 2)).mp t

theorem upper (n : ℕ) :
    ∃ g : {y // ∃ x : Fin n → Bool, id x = y} → (Fin n → Bool),
      ∀ x : Fin n → Bool, g ⟨id x,x,rfl⟩ = x := by
  exact ⟨fun v => v.val, fun _ => rfl⟩

theorem compose {n : ℕ} (a b : Obelisk.BinarySign.Word n)
    (x : Obelisk.BinarySign.Mask n) (p : Fin 4) :
    (a.mul b).act x p = a.act (b.act x p).1 (b.act x p).2 :=
  Obelisk.BinarySign.compiled_action a b x p

-- An adaptive tree pays once per distinct coordinate along the path.
theorem branchCost {I L : Type} [Fintype I] [Fintype L]
    (p : L → ℝ) (used : L → Finset I) (k : ℕ)
    (prob : ∑ l, p l = 1) (pos : ∀ l, 0 ≤ p l)
    (depth : ∀ l, (used l).card ≤ k) :
    ∑ l, (∑ _i ∈ used l, 4*p l) ≤ 4*k := by
  simp only [sum_const,nsmul_eq_mul]
  calc
    _ ≤ ∑ l, (k:ℝ)*(4*p l) := by
      exact sum_le_sum fun l _ => mul_le_mul_of_nonneg_right (by exact_mod_cast depth l)
        (by have := pos l; positivity)
    _ = _ := by rw [← mul_sum,← mul_sum,prob]; ring

-- For disjoint regional choices, wrong uniform coordinates pay at
-- least half a region per incorrectly forecast orientation, less omissions.
theorem wrong {H : Type} [Fintype H] (z r omitCount : H → ℕ)
    (size : ℕ) (bit : H → Bool)
    (fill : ∀ h, size ≤ z h + r h + omitCount h) :
    (∑ h, if bit h = decide (z h < r h) then 0 else size) ≤
       2*(∑ h, if bit h then z h else r h) + ∑ h, omitCount h := by
  rw [mul_sum,← sum_add_distrib]
  apply sum_le_sum
  intro h _
  have a := fill h
  cases e : bit h <;> by_cases c : z h < r h <;> simp [c] <;> omega

theorem listBudget {A H : Type} [Fintype A] [DecidableEq H]
    (near : A → Finset H) (B : ℕ) (vol : ∀ a, (near a).card ≤ B) :
    (univ.biUnion near).card ≤ Fintype.card A * B := by
  apply card_biUnion_le.trans
  simpa using (sum_le_sum (s := univ) fun i _ => vol i)

omit [InnerProductSpace ℝ E] in
theorem coherent {A : Type} [Fintype A] (u : A → E) (m : ℝ)
    (cap : ∀ i, ‖u i‖ ≤ m) : ‖∑ i, u i‖ ≤ Fintype.card A*m := by
  apply (norm_sum_le _ _).trans
  simpa using (sum_le_sum (s := univ) fun i _ => cap i)

omit [InnerProductSpace ℝ E] in
theorem splitProb (u v : E) :
    ‖u+v‖^2 ≤ 2*‖u‖^2+2*‖v‖^2 := by
  have a := norm_add_le u v
  nlinarith [sq_nonneg (‖u‖-‖v‖),pow_le_pow_left₀ (norm_nonneg _) a 2]

theorem markerRepair {A : Type} (g : A → A) (f : A → A)
    (h : ∀ x, f (g x) = x) : Function.Injective g := by
  intro x y e
  rw [← h x,← h y,e]

-- A trace return rooted in an entire forecast ball, with its high spectral share.
theorem confined (v : ℕ → ℝ) (k : ℕ) {g : ℝ} (hg : 0 ≤ g)
    (h : v 0 ≤ 1) (step : ∀ i, i < k → v (i+1) ≤ g*v i) :
    v k ≤ g^k := by
  induction k with
  | zero => simpa using h
  | succ n ih =>
    rw [pow_succ']
    exact (step n (by omega)).trans (mul_le_mul_of_nonneg_left
      (ih (fun i hi => step i (by omega))) hg)

theorem high {g b x : ℝ} (k : ℕ) (hb : 0 < b)
    (h : b^k*x ≤ g^k) : x ≤ (g/b)^k := by
  rw [div_pow,le_div_iff₀ (by positivity),mul_comm]
  exact h

theorem threshold {a b c d e : ℝ} (r : e ≤ 1/10000000)
    (ha : 100332/1000000 ≤ a+e)
    (hb : b-e ≤ 63048/1000000)
    (hc : 86874/1000000 ≤ c+e)
    (hd : d-e ≤ 57817/1000000) :
    b < 7/100 ∧ 7/100 < a ∧ d < 7/100 ∧ 7/100 < c := by
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩


theorem feedbackGap {x y z t : ℝ}
    (before : 2599/10000 ≤ x) (three : y ≤ 1798/10000)
    (precommit : 2182/10000 ≤ z) (four : t ≤ 1698/10000) :
    y < 1/5 ∧ 1/5 < x ∧ t < 1/5 ∧ 1/5 < z ∧ 38/1000 < z-y := by
  exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

/-- Entropy payment for a prediction error, capped at the deletion threshold. -/
theorem entropyCap {p t : ℝ} (hp : 0 ≤ p) (hu : p ≤ 1/2) (ht : 0 < t)
    (hs : t ≤ 1/2) :
    min p t * (-Real.log t) ≤ -p * Real.log p - (1-p)*Real.log (1-p) := by
  have hn : Real.log (1-p) ≤ 0 := Real.log_nonpos (by linarith) (by linarith)
  have hpp : 0 ≤ 1-p := by linarith
  rcases le_total p t with h|h
  · rw [min_eq_left h]
    by_cases hz : p = 0
    · simp [hz]
    have a := Real.log_le_log (lt_of_le_of_ne hp (Ne.symm hz)) h
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hpp hn, mul_le_mul_of_nonneg_left a hp]
  · rw [min_eq_right h]
    have a := Real.log_le_log ht h
    have b : Real.log p ≤ Real.log (1/2) := Real.log_le_log (ht.trans_le h) hu
    have c : Real.log (1-p) ≤ -p := by
      linarith [Real.log_le_sub_one_of_pos (show 0 < 1-p by linarith)]
    have d := Real.log_le_sub_one_of_pos (show 0 < (p/t) by exact div_pos (ht.trans_le h) ht)
    rw [Real.log_div (ht.trans_le h).ne' ht.ne'] at d
    have f := (le_div_iff₀ ht).mp (show Real.log p - Real.log t + 1 ≤ p/t by linarith)
    have g := Real.log_le_sub_one_of_pos (show (0:ℝ) < 1/2 by norm_num)
    nlinarith [mul_le_mul_of_nonneg_left c hpp,
      mul_le_mul_of_nonneg_left (show Real.log p ≤ -1/2 by linarith) (sub_nonneg.mpr h)]

theorem cheapStage {n : ℕ} (hn : 0 < n) (cost : Fin n → ℝ) {L : ℝ}
    (bound : ∑ i, cost i ≤ L) : ∃ i, (n:ℝ)*cost i ≤ L := by
  obtain ⟨i,_,h⟩ := Finset.exists_min_image (univ : Finset (Fin n)) cost
    ⟨⟨0,hn⟩,mem_univ _⟩
  refine ⟨i,le_trans ?_ bound⟩
  simpa using (sum_le_sum h : ∑ _j : Fin n, cost i ≤ ∑ j, cost j)

theorem trim {I : Type} [Fintype I] (p : I → ℝ) (t : ℝ) :
    (∑ i, min (p i) t) =
    (∑ i, if t ≤ p i then 0 else p i) +
    (∑ i, if t ≤ p i then t else 0) := by
  rw [← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  by_cases h : t ≤ p i
  · simp [h]
  · simp [h,min_eq_left (le_of_not_ge h)]

end Mix
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Mix.stackDot
#print axioms Mix.energyStack
#print axioms Mix.cancel
#print axioms Mix.sweepCost
#print axioms Mix.channel
#print axioms Mix.tune
#print axioms Mix.firstHit
#print axioms Mix.success
#print axioms Mix.separation
#print axioms Mix.lower
#print axioms Mix.upper
#print axioms Mix.compose
#print axioms Mix.branchCost
#print axioms Mix.wrong
#print axioms Mix.listBudget
#print axioms Mix.coherent
#print axioms Mix.splitProb
#print axioms Mix.markerRepair
#print axioms Mix.confined
#print axioms Mix.high
#print axioms Mix.threshold
#print axioms Mix.feedbackGap
#print axioms Mix.entropyCap
#print axioms Mix.cheapStage
#print axioms Mix.trim
