import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Attenuation selects the diagonal of a full ordered table

Naturality requires the rule at an ordered pair to survive insertion of
labels anywhere in the chain. The finite sum below uses all n² ordered
pairs with equal weights. No scaling or only-diagonal premise is supplied.
For operator-valued responses, the final result takes a nonnegative scalar
test detecting zero on the actual increments, such as trace at the identity
for positive maps on Hermitian matrices.
-/

set_option autoImplicit false
noncomputable section

namespace GravityAttenuation

open Filter Topology

abbrev Rule (V : Type*) := (n : ℕ) → Fin n → Fin n → V

variable {V : Type*} {n : ℕ}

def Natural (T : Rule V) : Prop :=
  ∀ {m n : ℕ} (u : Fin m → Fin n), StrictMono u →
    ∀ i j, T n (u i) (u j) = T m i j

theorem diagonal {T : Rule V} (h : Natural T) (i : Fin n) :
    T n i i = T 1 0 0 := by
  exact h (fun _ : Fin 1 => i) (by intro a b hab; omega) 0 0

theorem strict_pair {T : Rule V} (h : Natural T) {i j : Fin n} (hij : i < j) :
    T n i j = T 2 0 1 ∧ T n j i = T 2 1 0 := by
  let u : Fin 2 → Fin n := fun k => if k = 0 then i else j
  have mono : StrictMono u := by
    intro a b hab
    have ha : a = 0 := by omega
    have hb : b = 1 := by omega
    rw [ha,hb]
    exact hij
  exact ⟨h u mono 0 1, h u mono 1 0⟩

theorem three_cases {T : Rule V} (h : Natural T) (i j : Fin n) :
    T n i j = if i < j then T 2 0 1 else if i = j then T 1 0 0 else T 2 1 0 := by
  rcases lt_trichotomy i j with lt | eq | gt
  · rw [ite_eq_left lt]
    exact (strict_pair h lt).1
  · subst j
    simpa using diagonal h i
  · rw [ite_eq_right gt.not_gt, ite_eq_right gt.ne']
    exact (strict_pair h gt).2

def total (T : Rule ℝ) (n : ℕ) : ℝ :=
  ∑ i : Fin n, ∑ j : Fin n, T n i j

def mean (T : Rule ℝ) (n : ℕ) : ℝ :=
  total T n / (n : ℝ)^2

variable {T : Rule ℝ}

/-- Count using the sum of each entry and its reversal. -/
theorem total_twice (h : Natural T) (n : ℕ) :
    2 * total T n =
      n * ((n : ℝ) - 1) * (T 2 0 1 + T 2 1 0) + 2 * n * T 1 0 0 := by
  let s := T 2 0 1 + T 2 1 0
  have pair (i j : Fin n) :
      T n i j + T n j i = s + if i = j then 2 * T 1 0 0 - s else 0 := by
    rcases lt_trichotomy i j with lt | eq | gt
    · rw [ite_eq_right lt.ne, (strict_pair h lt).1, (strict_pair h lt).2, add_zero]
    · subst j
      rw [diagonal h, ite_eq_left rfl]
      ring
    · rw [ite_eq_right gt.ne', (strict_pair h gt).2, (strict_pair h gt).1, add_zero, add_comm]
  have rev : total T n = ∑ i : Fin n, ∑ j : Fin n, T n j i := Finset.sum_comm
  rw [two_mul, rev]
  calc
    _ = ∑ i : Fin n, ∑ j : Fin n, (T n i j + T n j i) := by
      simp only [Finset.sum_add_distrib]
      rw [← rev]
      rfl
    _ = _ := by
      simp [pair, Finset.sum_add_distrib, s]
      ring

/-- The exact average on every nonempty table. -/
theorem mean_formula (h : Natural T) (hn : 0 < n) :
    mean T n = (T 2 0 1 + T 2 1 0) / 2 +
      (T 1 0 0 - (T 2 0 1 + T 2 1 0) / 2) / n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  unfold mean
  field_simp
  linarith [total_twice h n]

theorem mean_limit (h : Natural T) :
    Tendsto (mean T) atTop (𝓝 ((T 2 0 1 + T 2 1 0) / 2)) := by
  let c := (T 2 0 1 + T 2 1 0) / 2
  have ht : Tendsto (fun n : ℕ => (T 1 0 0 - c) / n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hs := (tendsto_const_nhds (x := c)).add ht
  rw [add_zero] at hs
  apply hs.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  exact (mean_formula h hn).symm

/-- The two strict channels each vanish. Nonnegativity prevents cancellation. -/
theorem attenuation_iff (h : Natural T) (hp : ∀ n i j, 0 ≤ T n i j) :
    Tendsto (mean T) atTop (𝓝 0) ↔ T 2 0 1 = 0 ∧ T 2 1 0 = 0 := by
  constructor
  · intro hl
    have he := tendsto_nhds_unique (mean_limit h) hl
    apply (add_eq_zero_iff_of_nonneg (hp 2 0 1) (hp 2 1 0)).mp
    linarith
  · rintro ⟨hl,hr⟩
    simpa only [hl, hr, add_zero, zero_div] using mean_limit h

theorem diagonal_mean (h : Natural T) (hp : ∀ n i j, 0 ≤ T n i j)
    (hl : Tendsto (mean T) atTop (𝓝 0)) (hn : 0 < n) :
    mean T n = T 1 0 0 / n := by
  obtain ⟨h₁,h₂⟩ := (attenuation_iff h hp).mp hl
  rw [mean_formula h hn, h₁, h₂, add_zero, zero_div, sub_zero, zero_add]

/-- Lift attenuation of a scalar test to the original response values.
The zero-detection assumption is local to the increments tested. -/
theorem response_selected [Zero V] (D : Rule V) (h : Natural D) (test : V → ℝ)
    (hp : ∀ n i j, 0 ≤ test (D n i j))
    (detect : ∀ n i j, test (D n i j) = 0 → D n i j = 0)
    (hl : Tendsto (mean (fun n i j => test (D n i j))) atTop (𝓝 0))
    (n : ℕ) (i j : Fin n) :
    D n i j = if i = j then D 1 0 0 else 0 := by
  have ht : Natural (fun n i j => test (D n i j)) := by
    intro m n u hu i j
    exact congrArg test (h u hu i j)
  obtain ⟨h₁,h₂⟩ := (attenuation_iff ht hp).mp hl
  rw [three_cases h, detect 2 0 1 h₁, detect 2 1 0 h₂]
  split
  · next hij => rw [ite_eq_right hij.ne]
  · rfl

section Lorentz

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

abbrev Response (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  (ℝ × E) →ₗ[ℝ] (ℝ × E)

def InCone (x : ℝ × E) : Prop := ‖x.2‖ ≤ x.1
def Positive (D : Response E) : Prop := ∀ x, InCone x → InCone (D x)

/-- In the Pauli coordinates, twice the time component is the trace. -/
def traceAtIdentity (D : Response E) : ℝ := 2 * (D (1,0)).1

theorem trace_detects {D : Response E} (hp : Positive D) :
    0 ≤ traceAtIdentity D ∧ (traceAtIdentity D = 0 → D = 0) := by
  have h₀ := hp (1,0) (by simp [InCone])
  unfold InCone at h₀
  unfold traceAtIdentity
  constructor
  · linarith [norm_nonneg (D (1,0)).2]
  intro h
  have hI : D (1,0) = 0 :=
    Prod.ext (show (D (1,0)).1 = 0 by linarith)
      (norm_eq_zero.mp (by linarith [norm_nonneg (D (1,0)).2]))
  apply LinearMap.ext
  rintro ⟨t,x⟩
  have eq (s : ℝ) : D (s,x) = D (t,x) := by
    have decomp : ((s,x) : ℝ × E) = (t,x) + (s-t) • ((1,0) : ℝ × E) := by
      ext <;> simp
    rw [decomp, map_add, map_smul, hI, smul_zero, add_zero]
  have h₁ := hp (‖x‖,x) (by exact le_rfl)
  have h₂ := hp (-((-‖x‖,x) : ℝ × E)) (by simp [InCone])
  rw [eq] at h₁
  rw [map_neg, eq] at h₂
  simp only [InCone, Prod.snd_neg, Prod.fst_neg, norm_neg] at h₁ h₂
  change D (t,x) = 0
  exact Prod.ext (show (D (t,x)).1 = 0 by linarith [norm_nonneg (D (t,x)).2])
    (norm_eq_zero.mp (by linarith [norm_nonneg (D (t,x)).2]))

/-- Full operator selection for positive increments, from attenuation of the
uniform scalar trace alone. -/
theorem positive_response_selected (D : Rule (Response E)) (h : Natural D)
    (hp : ∀ n i j, Positive (D n i j))
    (hl : Tendsto (mean (fun n i j => traceAtIdentity (D n i j))) atTop (𝓝 0))
    (n : ℕ) (i j : Fin n) :
    D n i j = if i = j then D 1 0 0 else 0 :=
  response_selected D h traceAtIdentity (fun m a b => (trace_detects (hp m a b)).1)
    (fun m a b => (trace_detects (hp m a b)).2) hl n i j

/-- The full operator average is exactly the one-label response divided by n. -/
theorem positive_response_mean (D : Rule (Response E)) (h : Natural D)
    (hp : ∀ n i j, Positive (D n i j))
    (hl : Tendsto (mean (fun n i j => traceAtIdentity (D n i j))) atTop (𝓝 0))
    {n : ℕ} (hn : 0 < n) :
    ((n : ℝ)^2)⁻¹ • (∑ i : Fin n, ∑ j : Fin n, D n i j) = (n : ℝ)⁻¹ • D 1 0 0 := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  have he : (∑ i : Fin n, ∑ j : Fin n, D n i j) = n • D 1 0 0 := by
    have point : ∀ i j : Fin n, D n i j = if i = j then D 1 0 0 else 0 :=
      positive_response_selected D h hp hl n
    simp only [point, Finset.sum_ite_eq, Finset.mem_univ, ite_true, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin]
  rw [he, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul]
  have hw : ((n : ℝ)^2)⁻¹ * n = (n : ℝ)⁻¹ := by field_simp
  rw [hw]

end Lorentz

#print axioms diagonal
#print axioms strict_pair
#print axioms three_cases
#print axioms total_twice
#print axioms mean_formula
#print axioms mean_limit
#print axioms attenuation_iff
#print axioms diagonal_mean
#print axioms response_selected
#print axioms trace_detects
#print axioms positive_response_selected
#print axioms positive_response_mean

end GravityAttenuation
