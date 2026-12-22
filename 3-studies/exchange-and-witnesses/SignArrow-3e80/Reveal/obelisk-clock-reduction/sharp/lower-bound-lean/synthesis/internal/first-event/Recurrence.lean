import Age
open Module Filter
noncomputable section
namespace Again
variable {X : Type} [MetricSpace X]
def Homogeneous (v : ℕ → X) := ∀ i j k, dist (v (i+k)) (v (j+k)) = dist (v i) (v j)
theorem returns {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (t L : ℕ) (ε : ℝ) (pos : 0 < ε) :
    ∃ j ≥ L, dist (v j) (v t) < ε := by
  obtain ⟨y,_,f,inc,lim⟩ := compact.tendsto_subseq bound
  obtain ⟨n,b⟩ := Metric.tendsto_atTop.mp lim (ε/2) (by linarith)
  let a := f n
  let z := f (n+a+L)
  have big : a+L ≤ z := by
    have p := inc.id_le (n+a+L)
    change n+a+L ≤ z at p
    omega
  have u : dist (v a) y < ε/2 := b n le_rfl
  have w : dist (v z) y < ε/2 := b (n+a+L) (by omega)
  have d : dist (v z) (v a) < ε := by
    have j := dist_triangle (v z) y (v a)
    rw [dist_comm y] at j
    linarith
  refine ⟨z-a+t,by omega,?_⟩
  have eq := h (z-a) 0 a
  rw [Nat.sub_add_cancel (by omega),zero_add] at eq
  have q := h (z-a) 0 t
  rw [zero_add] at q
  rwa [q,← eq]
theorem noGap {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (f : X → ℝ) (cont : Continuous f)
    (t L : ℕ) (b : ℝ) (large : ∀ j ≥ L, b ≤ f (v j)) : b ≤ f (v t) := by
  by_contra! lt
  obtain ⟨δ,pos,d⟩ := Metric.continuous_iff.mp cont (v t) (b-f (v t)) (by linarith)
  obtain ⟨j,jL,near⟩ := returns h compact bound t L δ pos
  have e := d (v j) near
  rw [Real.dist_eq] at e
  linarith [(abs_lt.mp e).2,large j jL]
theorem constant {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (f : X → ℝ) (cont : Continuous f)
    (mono : Monotone (fun i => f (v i))) (i j : ℕ) : f (v i) = f (v j) :=
  le_antisymm (noGap h compact bound f cont j i _ (fun _ a => mono a))
    (noGap h compact bound f cont i j _ (fun _ a => mono a))
section quantum
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable (U : H ≃ₗᵢ[ℂ] H) (x : H)
lemma invariant : Homogeneous (Age.vec U x) := by
  intro i j k
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc,← Nat.add_assoc,Age.succ,Age.succ,U.isometry.dist_eq,ih]
lemma bounded (i : ℕ) : Age.vec U x i ∈ Metric.closedBall 0 ‖x‖ := by
  rw [Metric.mem_closedBall,dist_zero_right,Age.norm]
variable [FiniteDimensional ℂ H]
theorem noDurableBias (D : H →ₗ[ℂ] H) (t L : ℕ) (p : ℝ)
    (strong : ∀ j ≥ L, p ≤ ‖D (Age.vec U x j)‖^2) : p ≤ ‖D (Age.vec U x t)‖^2 :=
  noGap (invariant U x) (isCompact_closedBall 0 ‖x‖) (bounded U x)
    (fun y => ‖D y‖^2) (D.continuous_of_finiteDimensional.norm.pow 2) t L p strong
theorem noArrow (D : H →ₗ[ℂ] H)
    (mono : Monotone (fun n => ‖D (Age.vec U x n)‖^2)) (i j : ℕ) :
    ‖D (Age.vec U x i)‖^2 = ‖D (Age.vec U x j)‖^2 :=
  constant (invariant U x) (isCompact_closedBall 0 ‖x‖) (bounded U x)
    (fun y => ‖D y‖^2) (D.continuous_of_finiteDimensional.norm.pow 2) mono i j
end quantum
-- audit lines
#print axioms returns
#print axioms noGap
#print axioms constant
#print axioms invariant
#print axioms bounded
#print axioms noDurableBias
#print axioms noArrow
