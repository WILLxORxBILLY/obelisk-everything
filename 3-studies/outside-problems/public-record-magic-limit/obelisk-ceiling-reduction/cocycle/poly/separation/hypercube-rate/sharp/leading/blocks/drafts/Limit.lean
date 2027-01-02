import Tensor
import Bound
open Finset Filter Topology
noncomputable section
namespace Cube
def attainable (n K : ℕ) : Set ℝ := {v | ∃ (u : Ket (Dim n))
    (f : X (Dim n) → X (Dim n)), ‖u‖ = 1 ∧
    (∀ x, (friends f x).card ≤ K) ∧ blockState u f ∧
    root n * payoff (edges (Dim n)) u = v}

theorem productIncluded (n K : ℕ) (hk : 1 ≤ K) : productValue n ∈ attainable n K := by
  obtain ⟨f,hf,e⟩ := (productSharp n).1
  have a : ‖tens f‖ = 1 := by
    have b := tensorDot f f
    rw [inner_self_eq_norm_sq_to_K] at b
    simp only [hf,prod_const_one] at b
    have q : ‖tens f‖^2 = 1 := by
      have w := congrArg (fun z : ℂ => ‖z‖) b
      simpa [norm_pow,abs_of_nonneg] using w
    nlinarith [norm_nonneg (tens f)]
  refine ⟨tens f,id,a,?_,pureTensor _ _,e⟩
  intro x
  rw [show friends (id : X (Dim n) → _) x = {x} by ext; simp [friends],card_singleton]
  exact hk

def depthCost (n K : ℕ) := ((K:ℝ)/(root n)^2+1)^3/root n
def envelope (n K J : ℕ) :=
  baseCost (1/(J:ℝ)) + 2*(J:ℝ)^5 * depthCost n K +
    Real.sqrt (48*(1/(J:ℝ)+1/(root n)^2))

theorem budgetRange (n K J N : ℕ) (hk : 1 ≤ N) (hj : 0 < J)
    (hcap : ∀ f : X (Dim n) → X (Dim n), (∀ x, (friends f x).card ≤ N) → budget f K) :
    productValue n ≤ sSup (attainable n N) ∧ sSup (attainable n N) ≤ envelope n K J := by
  have hr : 0 < root n := by unfold root; positivity
  let x := (K:ℝ)/(root n)^2
  have hx : 0 ≤ x := by unfold x; positivity
  let L := J * (⌊x⌋₊+1)
  have hl : 0 < L := Nat.mul_pos hj (Nat.succ_pos _)
  have small : (L:ℝ) ≤ J*(x+1) := by
    unfold L
    rw [Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    exact mul_le_mul_of_nonneg_left (add_le_add_left (Nat.floor_le hx) 1) (by positivity)
  have big : J*x ≤ (L:ℝ) := by
    unfold L
    rw [Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    exact mul_le_mul_of_nonneg_left (Nat.lt_floor_add_one x).le (by positivity)
  have h : ∀ v ∈ attainable n N, v ≤ envelope n K J := by
    rintro _ ⟨u,f,hu,cap,state,rfl⟩
    refine (obstruction n K L u hu f (hcap f cap) (factorization u hu f state) (1/(J:ℝ))
      (by positivity) hl).trans ?_
    unfold cost envelope
    apply add_le_add
    · apply add_le_add_right
      refine (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right
        (pow_le_pow_left₀ (by positivity) small 3) hr.le) (by positivity)).trans ?_
      unfold depthCost x
      exact le_of_eq (by field_simp)
    · have w : (K:ℝ)/(L*(root n)^2) ≤ 1/(J:ℝ) := by
        unfold x at big
        rw [← mul_div_assoc,div_le_iff₀ (by positivity)] at big
        rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul,mul_comm (K:ℝ)]
        exact big
      gcongr
  exact ⟨le_csSup ⟨_,h⟩ (productIncluded n N hk),csSup_le ⟨_,productIncluded n N hk⟩ h⟩

def terminal (J : ℕ) := baseCost (1/(J:ℝ)) + Real.sqrt (48*(1/(J:ℝ)))

theorem envelopeLimit (K : ℕ → ℕ) (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0))
    (J : ℕ) : Tendsto (fun n => envelope n (K n) J) atTop (𝓝 (terminal J)) := by
  have h : Tendsto (fun n => 1/(root n)^2) atTop (𝓝 0) :=
    by simpa only [div_pow,one_pow,zero_pow (by decide : 2 ≠ 0)] using (roots.const_div_atTop 1).pow 2
  have a := (tendsto_const_nhds (x := baseCost (1/(J:ℝ)))).add (hk.const_mul (2*(J:ℝ)^5))
  have b := (((tendsto_const_nhds (x := 1/(J:ℝ))).add h).const_mul 48).sqrt
  simpa only [envelope,terminal,add_zero,mul_zero] using a.add b

theorem terminalLimit : Tendsto terminal atTop (𝓝 benchmark) := by
  have hb : 0 < benchmark := by unfold benchmark; positivity
  have bb : benchmark^2 = Real.exp (-1) := Real.sq_sqrt (by positivity)
  have e : baseCost 0 = benchmark := by
    unfold baseCost
    rw [zero_pow (by decide : 2 ≠ 0),zero_sub,← bb]
    field_simp
    ring
  have h : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) :=
    tendsto_natCast_atTop_atTop.const_div_atTop 1
  have c : Continuous baseCost := by unfold baseCost; fun_prop
  have t := ((c.tendsto _).comp h).add (h.const_mul 48).sqrt
  unfold terminal
  simpa only [Function.comp_def,e,mul_zero,Real.sqrt_zero,add_zero] using t

theorem sharpBudget (K N : ℕ → ℕ) (pos : ∀ n, 1 ≤ N n)
    (cap : ∀ n, ∀ f : X (Dim n) → X (Dim n), (∀ x, (friends f x).card ≤ N n) → budget f (K n))
    (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (N n))) atTop (𝓝 benchmark) := by
  apply tendsto_order.2
  constructor
  · intro a ha
    filter_upwards [productLimit.eventually (lt_mem_nhds ha)] with n hn
    exact lt_of_lt_of_le hn (budgetRange n _ 1 _ (pos n) (by decide) (cap n)).1
  · intro a ha
    obtain ⟨J,hJ,h⟩ := ((eventually_gt_atTop 0).and
      (terminalLimit.eventually (gt_mem_nhds ha))).exists
    filter_upwards [(envelopeLimit K hk J).eventually (gt_mem_nhds h)] with n hn
    exact lt_of_le_of_lt (budgetRange n _ J _ (pos n) hJ (cap n)).2 hn

theorem sharpBlocks (K : ℕ → ℕ) (pos : ∀ n, 1 ≤ K n)
    (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (K n))) atTop (𝓝 benchmark) :=
  sharpBudget K K pos (fun n f => sizeBudget f (K n)) hk

theorem sharpLinear (C : ℝ) (K : ℕ → ℕ) (pos : ∀ n, 1 ≤ K n)
    (cap : ∀ n, (K n:ℝ) ≤ C*((n:ℝ)+1)) :
    Tendsto (fun n => sSup (attainable n (K n))) atTop (𝓝 benchmark) := by
  apply sharpBlocks K pos
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (roots.const_div_atTop ((C+1)^3)) (fun n => by unfold depthCost root; positivity) ?_
  intro n
  have hr : 0 < root n := by unfold root; positivity
  have z : (root n)^2 = (n:ℝ)+1 := by
    rw [root,Real.sq_sqrt (by positivity)]
    simp [Dim]
  unfold depthCost
  have h : (K n:ℝ)/(root n)^2 ≤ C := (div_le_iff₀ (by positivity)).mpr (by rw [z]; exact cap n)
  dsimp only
  gcongr

theorem stretched (k N : ℕ → ℕ) (pos : ∀ n, 1 ≤ N n) (cap : ∀ n, N n ≤ 2^(k n))
    (small : Tendsto (fun n => ((k n : ℝ)+1)^3/root n) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (N n))) atTop (𝓝 benchmark) := by
  let K := fun n => 1+2*k n*Fintype.card (Dim n)
  apply sharpBudget K N pos (fun n f h => logBudget f (k n) (fun x => (h x).trans (cap n)))
  have lim : Tendsto (fun n => 8*(((k n:ℝ)+1)^3/root n)) atTop (𝓝 0) := by
    simpa only [mul_zero] using small.const_mul 8
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds lim
    (fun n => by unfold depthCost root; positivity) ?_
  intro n
  have hr : 0 < root n := by unfold root; positivity
  have z : (Fintype.card (Dim n):ℝ) = (root n)^2 := (Real.sq_sqrt (by positivity)).symm
  have m : 1 ≤ (root n)^2 := by rw [← z]; simp [Dim]
  have u : (K n:ℝ)/(root n)^2+1 ≤ 2*((k n:ℝ)+1) := by
    rw [← le_sub_iff_add_le, div_le_iff₀ (by positivity)]
    unfold K
    push_cast
    rw [z]
    linarith
  dsimp only [depthCost]
  refine (div_le_div_of_nonneg_right (pow_le_pow_left₀ (by positivity) u 3) hr.le).trans ?_
  exact le_of_eq (by ring)
