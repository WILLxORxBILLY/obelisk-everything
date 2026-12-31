import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Sharp compression loss for an inaccessible matched reference, in sector coordinates. -/
noncomputable section
namespace NoisyReceipt
open Real Finset
set_option autoImplicit false
variable {ι J R H : Type*} [Fintype ι] [Fintype J] [Fintype R]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

def affinity (p q : J → ℝ) : ℝ := ∑ j, √(p j) * √(q j)

def pairs (u : ι → ℝ) (k : ι → ι → ℝ) : ℝ :=
  ∑ i, ∑ h, u i * u h * k i h

def retained (u : ι → ℝ) (e : ι → J → H) : ℝ :=
  ∑ j, ‖∑ i, u i • e i j‖^2

theorem expand (u v : ι → ℝ) :
    (∑ i, u i * v i)^2 = pairs u (fun i h => v i * v h) := by
  rw [pairs, pow_two, sum_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  exact sum_congr rfl fun h _ => by ring

theorem bhattacharyya (u : ι → ℝ) (p : ι → J → ℝ) :
    (∑ j, (∑ i, u i * √(p i j))^2) =
    pairs u (fun i h => affinity (p i) (p h)) := by
  simp only [expand, pairs, affinity]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun h _ => (mul_sum _ _ _).symm

/-- Every sector of the diagonal part is bounded by that entire sector's probability. -/
theorem hellinger (u : ι → ℝ) (p : ι → J → ℝ) (e : ι → J → H)
    (hu : ∀ i, 0 ≤ u i) (he : ∀ i j, ‖e i j‖^2 ≤ p i j) :
    retained u e ≤ pairs u (fun i h => affinity (p i) (p h)) := by
  rw [← bhattacharyya]
  refine sum_le_sum fun j _ => pow_le_pow_left₀ (norm_nonneg _) ?_ _
  apply (norm_sum_le _ _).trans
  refine sum_le_sum fun i _ => ?_
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (hu i)]
  exact mul_le_mul_of_nonneg_left (Real.le_sqrt_of_sq_le (he i j)) (hu i)

/-- A common direction per sector attains all finite-panel affinity bounds. -/
theorem aligned (u : ι → ℝ) (p : ι → J → ℝ) (v : H) (hv : ‖v‖ = 1) :
    retained u (fun i j => √(p i j) • v) =
    pairs u (fun i h => affinity (p i) (p h)) := by
  rw [← bhattacharyya]
  refine sum_congr rfl fun j _ => ?_
  simp only [smul_smul, ← Finset.sum_smul, norm_smul, hv, mul_one, Real.norm_eq_abs, sq_abs]

def flipOverlap (ε : ℝ) : ℝ := 2 * √(ε*(1-ε))

/-- The two-outcome affinity identity with a nonnegative remainder. -/
theorem gap (p q : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1) (q0 : 0 ≤ q) (q1 : q ≤ 1) :
    (√p*√q + √(1-p)*√(1-q))^2 + (p-q)^2 +
    (√p*√(1-p) - √q*√(1-q))^2 = 1 := by
  rw [add_sq, sub_sq (√p * √(1-p))]
  simp only [mul_pow, sq_sqrt p0, sq_sqrt q0, sq_sqrt (sub_nonneg.mpr p1),
    sq_sqrt (sub_nonneg.mpr q1)]
  ring

theorem cross (ε p q : ℝ) (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (p1 : p ≤ 1) (q0 : 0 ≤ q) (hp : 1-ε ≤ p) (hq : q ≤ ε) :
    √p*√q + √(1-p)*√(1-q) ≤ flipOverlap ε := by
  have a := gap p q (by linarith) p1 q0 (by linarith)
  have b : (1-2*ε)^2 ≤ (p-q)^2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  have c : (√p*√q + √(1-p)*√(1-q))^2 ≤ (2 * √(ε*(1-ε)))^2 := by
    rw [mul_pow 2, sq_sqrt (mul_nonneg ε0 (show 0 ≤ 1-ε by linarith))]
    linarith [sq_nonneg (√p*√(1-p) - √q*√(1-q))]
  have d := Real.le_sqrt_of_sq_le c
  rwa [Real.sqrt_sq (by positivity)] at d

def sign (b : Bool) : ℝ := if b then 1 else -1

def channel (ε : ℝ) (x y : Bool) : ℝ := if x = y then 1-ε else ε

def kernel (ε : ℝ) (x y : Bool) : ℝ :=
  1 - (1 - flipOverlap ε) / 2 * (1 - sign x * sign y)

structure Response (p : ι → Bool → ℝ) (s : ι → Bool) (ε : ℝ) : Prop where
  pos : ∀ i j, 0 ≤ p i j
  total : ∀ i, ∑ j, p i j = 1
  correct : ∀ i, 1-ε ≤ p i (s i)

omit [Fintype ι] in
theorem binary_pair {p : ι → Bool → ℝ} {s : ι → Bool} {ε : ℝ}
    (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2) (hp : Response p s ε) (i h : ι) :
    affinity (p i) (p h) ≤ kernel ε (s i) (s h) := by
  have a := hp.total i
  have b := hp.total h
  rw [Fintype.sum_bool] at a b
  have c := hp.correct i
  have d := hp.correct h
  rw [affinity, Fintype.sum_bool]
  by_cases hs : s i = s h
  · have he : kernel ε (s i) (s h) = 1 := by
      rw [hs]; cases s h <;> simp [kernel, sign]
    rw [he]
    nlinarith [sq_nonneg (√(p i true)-√(p h true)), sq_nonneg (√(p i false)-√(p h false)),
      sq_sqrt (hp.pos i true), sq_sqrt (hp.pos i false),
      sq_sqrt (hp.pos h true), sq_sqrt (hp.pos h false)]
  have he : kernel ε (s i) (s h) = flipOverlap ε := by
    cases hi : s i <;> cases hh : s h <;> simp [hi,hh] at hs <;> simp [kernel, sign] <;> ring
  rw [he, show p i false = 1-p i true by linarith, show p h false = 1-p h true by linarith]
  cases hi : s i <;> cases hh : s h <;> simp [hi,hh] at hs c d
  · rw [mul_comm (√(p i true)), mul_comm (√(1-p i true))]
    exact cross ε (p h true) (p i true) ε0 ε1 (by linarith [hp.pos h false])
      (hp.pos i true) (by linarith) (by linarith)
  · exact cross ε (p i true) (p h true) ε0 ε1 (by linarith [hp.pos i false])
      (hp.pos h true) (by linarith) (by linarith)

variable {L : Type*} [Fintype L]

/-- Conditional composition of finite transcript affinities. -/
theorem affinity_chain (p q : J → ℝ) (f g : J → L → ℝ)
    (hp : ∀ j, 0 ≤ p j) (hq : ∀ j, 0 ≤ q j) :
    affinity (fun t : J × L => p t.1 * f t.1 t.2)
      (fun t => q t.1 * g t.1 t.2) =
    ∑ j, √(p j) * √(q j) * affinity (f j) (g j) := by
  rw [affinity, Fintype.sum_prod_type]
  refine sum_congr rfl fun j _ => ?_
  rw [affinity, mul_sum]
  refine sum_congr rfl fun t _ => ?_
  dsimp
  rw [Real.sqrt_mul (hp j), Real.sqrt_mul (hq j)]
  ring

theorem channel_pair {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2) (x y : Bool) :
    affinity (channel ε x) (channel ε y) = kernel ε x y := by
  have e : 0 ≤ 1 - ε := by linarith
  cases x <;> cases y <;>
    simp [affinity, channel, kernel, sign, flipOverlap,
      Real.sqrt_mul ε0, Real.mul_self_sqrt ε0, Real.mul_self_sqrt e] <;> ring

omit [Fintype ι] in
theorem channel_response {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2) (s : ι → Bool) :
    Response (fun i => channel ε (s i)) s ε := by
  constructor
  · intro i j
    unfold channel
    split <;> linarith
  · intro i
    rw [Fintype.sum_bool]
    cases s i <;> simp [channel]
  · intro i
    simp [channel]

def defect (u : ι → ℝ) (s : ι → Bool) := 1 - (∑ i, u i * sign (s i))^2

def scale (ε : ℝ) := (1-flipOverlap ε)/2

theorem kernel_sum (u : ι → ℝ) (s : ι → Bool) (ε : ℝ) (hu : ∑ i, u i = 1) :
    pairs u (fun i h => kernel ε (s i) (s h)) = 1 - scale ε * defect u s := by
  have c : pairs u (fun _ _ => 1) = 1 := by
    simpa [hu] using (expand u (fun _ => 1)).symm
  have h : pairs u (fun i h => kernel ε (s i) (s h)) =
      pairs u (fun _ _ => 1) - scale ε *
        (pairs u (fun _ _ => 1) - pairs u (fun i h => sign (s i) * sign (s h))) := by
    simp only [pairs, ← sum_sub_distrib, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    refine sum_congr rfl fun h _ => ?_
    unfold scale kernel
    ring
  rw [h,c,defect,expand u (fun i => sign (s i))]

theorem cell {p : ι → Bool → ℝ} {s : ι → Bool} {ε : ℝ}
    (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2) (hp : Response p s ε)
    (u : ι → ℝ) (e : ι → Bool → H) (hu : ∀ i, 0 ≤ u i)
    (hu1 : ∑ i, u i = 1) (he : ∀ i j, ‖e i j‖^2 ≤ p i j) :
    scale ε * defect u s ≤ 1 - retained u e := by
  have b : retained u e ≤ 1 - scale ε * defect u s := by
    rw [← kernel_sum u s ε hu1]
    apply (hellinger u p e hu he).trans
    refine sum_le_sum fun i _ => sum_le_sum fun h _ => ?_
    exact mul_le_mul_of_nonneg_left (binary_pair ε0 ε1 hp i h) (mul_nonneg (hu i) (hu h))
  linarith

theorem cell_sharp {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2) (s : ι → Bool)
    (u : ι → ℝ) (hu1 : ∑ i, u i = 1) (v : H) (hv : ‖v‖ = 1) :
    1 - retained u (fun i j => √(channel ε (s i) j) • v) = scale ε * defect u s := by
  rw [aligned u (fun i => channel ε (s i)) v hv]
  simp only [channel_pair ε0 ε1]
  rw [kernel_sum u s ε hu1]
  ring

/-! The inaccessible reference fixes the input label i in each returned component.
z i a j is the apparatus vector at live output a in reported sector j on input i. -/

def mass (z : ι → ι → J → H) (i : ι) (j : J) := ∑ a, ‖z i a j‖^2

def diag (z : ι → ι → J → H) (i : ι) (j : J) : H := z i i j

omit [Fintype J] [NormedSpace ℝ H] in
theorem diagonal_le (z : ι → ι → J → H) (i : ι) (j : J) :
    ‖diag z i j‖^2 ≤ mass z i j :=
  single_le_sum (f := fun a => ‖z i a j‖^2) (fun _ _ => sq_nonneg _) (mem_univ i)

structure Records (r : ι → R) (u : R → ι → ℝ) : Prop where
  nonneg : ∀ c i, 0 ≤ u c i
  normed : ∀ c, ∑ i, u c i = 1
  support : ∀ c i, r i ≠ c → u c i = 0

section ArbitraryAmplitude
variable {K : Type*} [NormedField K] [NormedSpace K H] [SMulCommClass ℝ K H]

def matched (r : ι → R) (u : R → ι → ℝ) (z : ι → ι → J → H) (b : R → K)
    (c : R) (j : J) : H :=
  ∑ i, √(u c i) • (b (r i) • (√(u (r i) i) • z i i j))

omit [Fintype J] [Fintype R] in
theorem matched_diag {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (z : ι → ι → J → H) (b : R → K) (c : R) (j : J) :
    matched r u z b c j = b c • ∑ i, u c i • diag z i j := by
  rw [matched, Finset.smul_sum]
  refine sum_congr rfl fun i _ => ?_
  by_cases h : r i = c
  · rw [h, smul_comm (√(u c i)) (b c), smul_smul,
      Real.mul_self_sqrt (hr.nonneg c i)]
    rfl
  · simp [hr.support c i h]

def loss (r : ι → R) (u : R → ι → ℝ) (z : ι → ι → J → H) (b : R → K) : ℝ :=
  (∑ c, ‖b c‖^2) - ∑ c, ∑ j, ‖matched r u z b c j‖^2

theorem block_loss {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (z : ι → ι → J → H) (b : R → K) :
    loss r u z b = ∑ c, ‖b c‖^2 * (1 - retained (u c) (diag z)) := by
  rw [loss, ← sum_sub_distrib]
  refine sum_congr rfl fun c _ => ?_
  simp only [matched_diag hr z b, norm_smul, mul_pow, retained, mul_sub, mul_one, mul_sum]

theorem operator_panel {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (z : ι → ι → J → H) (b : R → K) :
    (∑ c, ‖b c‖^2 * (1 - pairs (u c) (fun i h => affinity (mass z i) (mass z h)))) ≤
      loss r u z b := by
  rw [block_loss hr]
  refine sum_le_sum fun c _ => mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)
  exact sub_le_sub_left (hellinger (u c) (mass z) (diag z) (hr.nonneg c) (diagonal_le z)) 1

theorem operator_bound {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    {s : ι → Bool} {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (z : ι → ι → Bool → H) (hp : Response (mass z) s ε) (b : R → K) :
    scale ε * (∑ c, ‖b c‖^2 * defect (u c) s) ≤ loss r u z b := by
  rw [block_loss hr z b, mul_sum]
  refine sum_le_sum fun c _ => ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (cell ε0 ε1 hp (u c) (diag z) (hr.nonneg c)
    (hr.normed c) (diagonal_le z)) (sq_nonneg _)

end ArbitraryAmplitude

section Attainment
variable [DecidableEq ι]

def clean (p : ι → J → ℝ) (v : H) (i a : ι) (j : J) : H :=
  if i = a then √(p i j) • v else 0

omit [Fintype J] in
theorem clean_mass (p : ι → J → ℝ) (hp : ∀ i j, 0 ≤ p i j)
    (v : H) (hv : ‖v‖ = 1) :
    mass (clean p v) = p := by
  funext i j
  unfold mass
  rw [sum_eq_single i]
  · simp [clean, norm_smul, hv, Real.sq_sqrt (hp i j)]
  · intro k _ h
    simp [clean, Ne.symm h]
  · simp

variable {K : Type*} [NormedField K] [NormedSpace K H] [SMulCommClass ℝ K H]

omit [SMulCommClass ℝ K H] in
theorem clean_isometry (p : ι → J → ℝ) (hp : ∀ i j, 0 ≤ p i j) (hp1 : ∀ i, ∑ j, p i j = 1)
    (v : H) (hv : ‖v‖ = 1) (a : ι → K) :
    (∑ h, ∑ j, ‖∑ i, a i • clean p v i h j‖^2) = ∑ h, ‖a h‖^2 := by
  refine sum_congr rfl fun h _ => ?_
  calc
    _ = ∑ j, ‖a h‖^2 * p h j := by
      refine sum_congr rfl fun j _ => ?_
      rw [sum_eq_single h]
      · simp [clean, norm_smul, hv, mul_pow, Real.sq_sqrt (hp h j)]
      · intro i _ hne
        simp [clean,hne]
      · simp
    _ = _ := by rw [← mul_sum, hp1, mul_one]

omit [Fintype ι] [Fintype J] in
theorem diag_clean (p : ι → J → ℝ) (v : H) :
    diag (clean p v) = (fun i j => √(p i j) • v) := by
  funext i j
  simp [diag, clean]

theorem operator_panel_sharp {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (p : ι → J → ℝ) (v : H) (hv : ‖v‖ = 1) (b : R → K) :
    loss r u (clean p v) b =
      ∑ c, ‖b c‖^2 * (1 - pairs (u c) (fun i h => affinity (p i) (p h))) := by
  rw [block_loss hr, diag_clean]
  refine sum_congr rfl fun c _ => ?_
  rw [aligned (u c) p v hv]

theorem operator_sharp {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (s : ι → Bool) {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (v : H) (hv : ‖v‖ = 1) (b : R → K) :
    loss r u (clean (fun i => channel ε (s i)) v) b =
      scale ε * ∑ c, ‖b c‖^2 * defect (u c) s := by
  rw [block_loss hr, mul_sum]
  refine sum_congr rfl fun c _ => ?_
  rw [mul_left_comm (scale ε), diag_clean]
  exact congrArg (fun x => ‖b c‖^2 * x) (cell_sharp ε0 ε1 s (u c) (hr.normed c) v hv)

def mark (s : ι → Bool) (v : H) (i a : ι) (_ : Unit) : H :=
  if i = a then sign (s i) • v else 0

/-- Leakage of the signed-return operation with a spectator unit direction. -/
theorem sign_loss {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (s : ι → Bool) (v : H) (hv : ‖v‖ = 1) (b : R → K) :
    loss r u (mark s v) b = ∑ c, ‖b c‖^2 * defect (u c) s := by
  rw [block_loss hr]
  refine sum_congr rfl fun c _ => ?_
  simp [retained, diag, mark, smul_smul, ← Finset.sum_smul,
    norm_smul, hv, Real.norm_eq_abs, defect]

/-- The claimed comparison for every matched superposition, with actual sign loss on LHS. -/
theorem comparison {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    {s : ι → Bool} {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (z : ι → ι → Bool → H) (hp : Response (mass z) s ε)
    (v : H) (hv : ‖v‖ = 1) (b : R → K) :
    scale ε * loss r u (mark s v) b ≤ loss r u z b := by
  rw [sign_loss hr s v hv]
  exact operator_bound hr ε0 ε1 z hp b

theorem attainable {r : ι → R} {u : R → ι → ℝ} (hr : Records r u)
    (s : ι → Bool) {ε : ℝ} (ε0 : 0 ≤ ε) (ε1 : ε ≤ 1/2)
    (v : H) (hv : ‖v‖ = 1) (K : Type*) [NormedField K] [NormedSpace K H]
    [SMulCommClass ℝ K H] :
    ∃ z : ι → ι → Bool → H, Response (mass z) s ε ∧
      (∀ a : ι → K, (∑ h, ∑ j, ‖∑ i, a i • z i h j‖^2) = ∑ h, ‖a h‖^2) ∧
      (∀ b : R → K, loss r u z b = scale ε * loss r u (mark s v) b) := by
  have hp := channel_response ε0 ε1 s
  refine ⟨clean _ v, ?_, clean_isometry _ hp.pos hp.total v hv, ?_⟩
  · rw [clean_mass _ hp.pos v hv]
    exact hp
  · intro b
    rw [sign_loss hr s v hv]
    exact operator_sharp hr s ε0 ε1 v hv b

end Attainment

#print axioms affinity_chain
#print axioms hellinger
#print axioms aligned
#print axioms binary_pair
#print axioms channel_response
#print axioms operator_panel
#print axioms operator_panel_sharp
#print axioms operator_bound
#print axioms clean_mass
#print axioms clean_isometry
#print axioms operator_sharp
#print axioms sign_loss
#print axioms comparison
#print axioms attainable
end NoisyReceipt
