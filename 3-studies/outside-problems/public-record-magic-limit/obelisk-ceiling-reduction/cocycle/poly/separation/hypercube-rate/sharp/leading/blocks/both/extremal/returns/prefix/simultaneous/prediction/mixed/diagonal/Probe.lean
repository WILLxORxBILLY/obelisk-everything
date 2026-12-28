import Obelisk
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Bell

variable {V : Type} [Fintype V]

/-- On a binary syndrome one Hamiltonian term changes only two flags. -/
theorem flipCost (v w a b : ℕ) (ha : a ≤ 1) (hb : b ≤ 1)
    (r : ℕ) (step : w ≤ v + r*a + r*b) : w ≤ v + 2*r := by
  have := Nat.mul_le_mul_left r ha
  have := Nat.mul_le_mul_left r hb
  omega

def hits (A : V → V → ℝ) (f : V → ℝ) (i : V) := ∑ j, A i j * f j

theorem reverseHit (A : V → V → ℝ) (sym : ∀ i j, A i j = A j i) (f g : V → ℝ) :
    ∑ i, f i * hits A g i = ∑ i, g i * hits A f i := by
  simp only [hits,mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [sym j i]
  ring

theorem conflict (A : V → V → ℝ) (f : V → ℝ) (hf : ∀ i, 0 ≤ f i)
    (h : V → ℝ) (t : ℝ) (err : V → ℝ)
    (detect : ∀ i, t * h i ≤ hits A f i + err i) :
    t * (∑ i, f i*h i) ≤ (∑ i, f i*hits A f i) + ∑ i, f i*err i := by
  rw [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  linarith [mul_le_mul_of_nonneg_left (detect i) (hf i)]

theorem discard (A : V → V → ℝ) (sym : ∀ i j, A i j = A j i)
    (f l d : V → ℝ) (hf : ∀ i, 0 ≤ f i) (t : ℝ)
    (low : ∀ i, t*d i ≤ hits A l i) :
    t * (∑ i, f i*d i) ≤ ∑ i, l i * hits A f i := by
  rw [reverseHit A sym, mul_sum]
  exact sum_le_sum fun i _ => by linarith [mul_le_mul_of_nonneg_left (low i) (hf i)]

theorem entropyCount {m H k c z : ℝ}
    (diffuse : m - z ≤ H) (split : H ≤ k+c+z) :
    m-(k+2*z) ≤ c := by linarith

/-- The oriented edge count of the complement is controlled by regularity. -/
theorem regularCut (A : V → V → ℝ) (sym : ∀ i j, A i j = A j i)
    (r : ℝ) (reg : ∀ i, ∑ j, A i j = r) (c : V → ℝ) :
    (∑ i, (1-c i) * hits A (fun j => 1-c j) i) =
    (Fintype.card V : ℝ)*r - 2*r*(∑ i, c i) + ∑ i, c i * hits A c i := by
  have e (i : V) : hits A (fun j => 1-c j) i = r - hits A c i := by
    simp [hits, mul_sub, sum_sub_distrib,reg]
  have f : (∑ i, hits A c i) = r * (∑ i, c i) := by
    have g := reverseHit A sym (fun _ => 1) c
    simpa [hits,reg,← sum_mul,mul_comm r] using g
  simp_rw [e, sub_mul, one_mul, mul_sub]
  simp only [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, f, ← sum_mul]
  ring

theorem thinCut {r M c x y z : ℝ} (hr : 0 ≤ r)
    (size : M-z ≤ c) (sparse : x ≤ z*r)
    (reg : y = 2*M*r - 2*r*c + x) : y ≤ 3*z*r := by
  nlinarith

theorem missing {D B L c r e : ℝ}
    (nonneg : 0 ≤ r) (small : c ≤ L) (degree : r*(L-c) ≤ D+B+e) :
    |L*r-c*r| ≤ D+B+e := by
  rw [abs_of_nonneg (by nlinarith)]
  linarith

theorem splitEnergy {x y u v b w e : ℝ}
    (zPart : x ≤ (1-u)*b + e) (rPart : y ≤ (1-v)*b + e)
    (size : (1-u-v)*b ≤ e) (residual : w ≤ e) :
    x+y+w ≤ b+4*e := by linarith

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- A local Rayleigh bound on the sum and difference gives a norm bound. -/
theorem polar (T : E →ₗ[ℝ] E) (x y : E) (g : ℝ)
    (sym : ⟪x,T y⟫_ℝ = ⟪T x,y⟫_ℝ)
    (u : ‖x‖ = 1) (v : ‖y‖ = 1)
    (attains : ⟪T x,y⟫_ℝ = ‖T x‖)
    (hp : ⟪x+y,T (x+y)⟫_ℝ ≤ g * ‖x+y‖^2)
    (hm : -⟪x-y,T (x-y)⟫_ℝ ≤ g * ‖x-y‖^2) :
    ‖T x‖ ≤ g := by
  rw [map_add, inner_add_left, inner_add_right, inner_add_right,norm_add_sq_real,u,v] at hp
  rw [map_sub, inner_sub_left, inner_sub_right, inner_sub_right,norm_sub_sq_real,u,v] at hm
  have h := real_inner_comm (T x) y
  linarith

theorem iterate (b : ℝ) (hb : 0 ≤ b) (m : ℕ → ℝ) (n : ℕ)
    (step : ∀ i < n, m (i+1) ≤ b*m i) : m n ≤ b^n * m 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ',mul_assoc]
    exact (step n (by omega)).trans (mul_le_mul_of_nonneg_left (ih (fun i hi =>
      step i (by omega))) hb)

theorem overlap (P : E →ₗ[ℝ] E) (x y : E) (b : ℝ)
    (projection : ⟪x,P x⟫_ℝ = ‖P x‖^2)
    (hi : ⟪y,P x⟫_ℝ ≤ b) :
    ‖P x‖^2 ≤ b + ‖x-y‖*‖P x‖ := by
  have h := real_inner_le_norm (x-y) (P x)
  rw [inner_sub_left,projection] at h
  linarith

theorem rare {p u v a : ℝ} (hp : 0 < p)
    (u0 : u < a/2) (v0 : v < a/2)
    (transfer : p*p ≤ (u+v)*p) : p < a := by
  have : p ≤ u+v := le_of_mul_le_mul_right transfer hp
  linarith

theorem pairRepair {X Y : Type} (f : X → Y) (x y : X) (s : X → Bool)
    (same : f x = f y) (diff : s x ≠ s y) :
    (¬ ∃ g : {v // ∃ z, f z = v} → Bool, ∀ z, g ⟨f z,z,rfl⟩ = s z) ∧
    (∃ g : {v // ∃ z, (f z,s z) = v} → Bool, ∀ z, g ⟨(f z,s z),z,rfl⟩ = s z) := by
  constructor
  · intro h
    exact diff ((Obelisk.recovery_iff_constant_on_fibres f s).mp h x y same)
  · exact ⟨fun z => z.val.2, fun _ => rfl⟩

/-- Shadow of the Walsh sum over masks avoiding the neighborhood. -/
theorem xorPeak {I : Type} [Fintype I] [DecidableEq I] (p w : I → ℝ)
    (a : I) (nonneg : ∀ i, 0 ≤ p i) (weight : ∀ i, 0 ≤ w i)
    (unit : w a = 1) :
    p a ≤ ∑ i, p i * w i := by
  calc
    p a = p a * w a := by rw [unit,mul_one]
    _ ≤ ∑ i, p i * w i := single_le_sum (f := fun i => p i * w i)
      (fun i _ => mul_nonneg (nonneg i) (weight i)) (mem_univ a)

/-- Bell probability optimization in an eigenbasis, including attainment. -/
theorem eigenMaximum {I : Type} [Fintype I] [DecidableEq I]
    (v : I → ℝ) (a : I) (mx : ∀ i, v i ≤ v a) :
    (∀ p : I → ℝ, (∀ i, 0 ≤ p i) → ∑ i, p i = 1 →
      ∑ i, p i * v i ≤ v a) ∧
    (∃ p : I → ℝ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ ∑ i, p i * v i = v a) := by
  constructor
  · intro p hp s
    calc
      _ ≤ ∑ i, p i * v a := sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (mx i) (hp i)
      _ = v a := by rw [← sum_mul,s,one_mul]
  · refine ⟨fun i => if a=i then 1 else 0, fun i => ?_, ?_, ?_⟩
    · dsimp only; split <;> norm_num
    · simp
    · simp

/-- A high-energy component gives a lower bound on every propagated norm. -/
theorem throughPower (T : E →ₗ[ℝ] E) (Q : E →ₗ[ℝ] E) (x : E)
    (b : ℝ) (hb : 0 ≤ b)
    (comm : ∀ z, Q (T z) = T (Q z))
    (lower : ∀ z, b * ‖Q z‖ ≤ ‖T (Q z)‖) (n : ℕ) :
    b^n * ‖Q x‖ ≤ ‖Q ((T^n) x)‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ',pow_succ',mul_assoc,mul_apply_eq_comp,comm]
    exact (mul_le_mul_of_nonneg_left ih hb).trans (lower _)

/-- Finite inverse estimate. The local contraction is needed only on the actual orbit. -/
theorem orbitBound (T Q : E →ₗ[ℝ] E) (x : E) (b g : ℝ) (n : ℕ)
    (hb : 0 < b) (hg : 0 ≤ g) (proj : ∀ z, ‖Q z‖ ≤ ‖z‖)
    (comm : ∀ z, Q (T z) = T (Q z))
    (lower : ∀ z, b * ‖Q z‖ ≤ ‖T (Q z)‖)
    (step : ∀ i < n, ‖(T^(i+1)) x‖ ≤ g * ‖(T^i) x‖) :
    ‖Q x‖ ≤ (g/b)^n * ‖x‖ := by
  have a := throughPower T Q x b hb.le comm lower n
  have d := iterate g hg (fun i => ‖(T^i) x‖) n step
  simp only [pow_zero, one_apply_eq_self] at d
  rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ (by positivity), mul_comm]
  exact a.trans ((proj _).trans d)

/-- Even a rare event is excluded by a short contracted orbit. -/
theorem spectralTest (T Q P : E →ₗ[ℝ] E) (x : E) (b g : ℝ) (n : ℕ)
    (hb : 0 < b) (hg : 0 ≤ g) (norm : ‖x‖ = 1)
    (proj : ∀ z, ‖Q z‖ ≤ ‖z‖) (sym : ∀ z w, ⟪Q z,w⟫_ℝ = ⟪z,Q w⟫_ℝ)
    (comm : ∀ z, Q (T z) = T (Q z))
    (lower : ∀ z, b * ‖Q z‖ ≤ ‖T (Q z)‖)
    (orth : ⟪x,P x⟫_ℝ = ‖P x‖^2)
    (step : ∀ i < n, ‖(T^(i+1)) (P x)‖ ≤ g * ‖(T^i) (P x)‖) :
    ‖P x‖ ≤ (g/b)^n + ‖x-Q x‖ := by
  have h := orbitBound T Q (P x) b g n hb hg proj comm lower step
  have w : ⟪Q x,P x⟫_ℝ ≤ (g/b)^n * ‖P x‖ := by
    rw [sym]
    apply (real_inner_le_norm _ _).trans
    rwa [norm, one_mul]
  have k := overlap P x (Q x) _ orth w
  rw [← add_mul, sq] at k
  rcases (norm_nonneg (P x)).eq_or_lt with h0|h0
  · rw [← h0]
    positivity
  · exact le_of_mul_le_mul_right k h0

theorem finiteComparison :
    (2552:ℚ)/10000 < 4855624469161/18397059969480 ∧
    (4855624469161:ℚ)/18397059969480 < 264/1000 ∧
    (2381655008881062405137227:ℚ)/14102158980026810772144600 < 17/100 ∧
    (17:ℚ)/100 < 40964210037714019805905441/225634543680428972354313600 := by
  norm_num


/-- PSD remainder suffices for a strict reference gain on the five-cube. -/
theorem coherentGain {s p x : ℝ} (hs : 7128/10000000 ≤ s)
    (hp : p ≤ 58/1000) (hx : 0 ≤ x) :
    p + 7/100000000 < (p + 2*(1/10000)*s + (1/10000)^2*x) /
      (1+120*(1/10000)^2) := by
  rw [lt_div_iff₀ (by norm_num)]
  linarith

theorem rankReversal {z m u v : ℝ}
    (a : 12673/100000 ≤ z) (b : m ≤ 6957/100000)
    (c : u ≤ 637623/1000000) (d : 731181/1000000 ≤ v) :
    5715/100000 < z-m ∧ 9355/100000 < v-u := by
  constructor <;> linarith

end Bell
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Bell.flipCost
#print axioms Bell.reverseHit
#print axioms Bell.conflict
#print axioms Bell.discard
#print axioms Bell.entropyCount
#print axioms Bell.regularCut
#print axioms Bell.thinCut
#print axioms Bell.missing
#print axioms Bell.splitEnergy
#print axioms Bell.polar
#print axioms Bell.iterate
#print axioms Bell.overlap
#print axioms Bell.rare
#print axioms Bell.pairRepair
#print axioms Bell.xorPeak
#print axioms Bell.eigenMaximum
#print axioms Bell.throughPower
#print axioms Bell.orbitBound
#print axioms Bell.spectralTest
#print axioms Bell.finiteComparison
#print axioms Bell.coherentGain
#print axioms Bell.rankReversal
