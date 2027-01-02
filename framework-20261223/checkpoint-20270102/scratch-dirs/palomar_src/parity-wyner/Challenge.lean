module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fintype.Pi

/-!
# Wyner common information for noisy parity

For n signs the mass function is (1 + λ times their product) / 2^n. We minimize
mutual information over finite mixtures of independent signs. In nats the answer
is a lower convex envelope minus the entropy deficit. For n ≥ 3 the envelope
starts with a line and meets the original curve at a unique positive tangent.
-/

@[expose] public section
noncomputable section

open Real
namespace Shannon
/-- Shannon entropy in nats. -/
def ent {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ := ∑ i, negMulLog (p i)
end Shannon

namespace ParityFit
variable {n : ℕ}
/-- Encode bits by signs. -/
def sgn (b : Bool) : ℝ := if b then -1 else 1
/-- Parity character. -/
def chi (s : Fin n → Bool) : ℝ := ∏ i, sgn (s i)
/-- Noisy parity distribution. -/
def parity (ρ : ℝ) (s : Fin n → Bool) : ℝ := (1 + ρ * chi s) / 2 ^ n
/-- Entropy of a Bernoulli variable. -/
def binEnt (a : ℝ) : ℝ := negMulLog a + negMulLog (1 - a)
end ParityFit

namespace ParityWyner
open Shannon ParityFit
variable {n : ℕ}
/-- Entropy deficit of a sign of mean a. -/
def fN (a : ℝ) : ℝ := Real.log 2 - binEnt ((1 + a) / 2)
/-- Cost at a fixed product z of the conditional means. -/
def g (n : ℕ) (z : ℝ) : ℝ := n * fN (|z| ^ ((1 : ℝ) / n))
/-- Independent signs with prescribed means. -/
def prodLaw (a : Fin n → ℝ) (s : Fin n → Bool) : ℝ := ∏ i, (1 + a i * sgn (s i)) / 2

/-- A finite source W has law q. Conditional on W = w the signs are independent
with means a w i. Mixing over w gives the prescribed parity law. -/
structure Decomp (n : ℕ) (lam : ℝ) where
  W : Type
  [fW : Fintype W]
  q : W → ℝ
  a : W → Fin n → ℝ
  q_nonneg : ∀ w, 0 ≤ q w
  q_sum : ∑ w, q w = 1
  a_le : ∀ w i, |a w i| ≤ 1
  mix : ∀ s, ∑ w, q w * prodLaw (a w) s = parity lam s

attribute [instance] Decomp.fW

/-- `I(S; W) = H(S) − Σ_w q(w) H(S | W = w)`. -/
def info {lam : ℝ} (D : Decomp n lam) : ℝ :=
  ent (parity lam : (Fin n → Bool) → ℝ) - ∑ w, D.q w * ent (prodLaw (D.a w))

/-- **Wyner's common information** of the noisy parity family. -/
def wyner (n : ℕ) (lam : ℝ) : ℝ := ⨅ D : Decomp n lam, info D

/-- A finite law on `[−1, 1]` with mean `λ`. -/
structure Cand (lam : ℝ) where
  V : Type
  [fV : Fintype V]
  θ : V → ℝ
  z : V → ℝ
  θ_nonneg : ∀ v, 0 ≤ θ v
  θ_sum : ∑ v, θ v = 1
  z_le : ∀ v, |z v| ≤ 1
  mean : ∑ v, θ v * z v = lam

attribute [instance] Cand.fV

/-- The average of `g_n` over a candidate. -/
def value (n : ℕ) {lam : ℝ} (c : Cand lam) : ℝ := ∑ v, c.θ v * g n (c.z v)

/-- **The lower convex envelope of `g_n` on `[−1, 1]`.** -/
def env (n : ℕ) (lam : ℝ) : ℝ := ⨅ c : Cand lam, value n c
/-- Inverse hyperbolic tangent on the open unit interval. -/
def A (a : ℝ) : ℝ := (Real.log (1 + a) - Real.log (1 - a)) / 2
/-- Tangency equation for the line from the origin. -/
def H (n : ℕ) (a : ℝ) : ℝ := a * A a - n * fN a
end ParityWyner

namespace NoisyParity
/-- The left slope before subtracting the parity entropy deficit, for n ≥ 3. -/
def kappa (n : ℕ) : ℝ :=
  let a := sInf {x : ℝ | x ∈ Set.Ioo (0 : ℝ) 1 ∧ ParityWyner.H n x = 0}
  ParityWyner.A a / a ^ (n - 1)
end NoisyParity

open Filter Topology ParityWyner
namespace NoisyParity
variable {n : ℕ} {lam : ℝ}

/-- Every allowed parity law admits a finite independent mixture. -/
theorem decomp_nonempty (hn : 0 < n) (hl : |lam| ≤ 1) : Nonempty (Decomp n lam) :=
  by sorry

/-- Reduction to the one-dimensional lower convex envelope. -/
theorem wyner_eq (hn : 0 < n) (hl : |lam| ≤ 1) :
    wyner n lam = env n lam - fN lam :=
  by sorry

/-- For two signs there is no linear segment to insert. -/
theorem wyner_pair (hl : |lam| ≤ 1) : wyner 2 lam = g 2 lam - fN lam :=
  by sorry

/-- There is exactly one positive interior root. -/
theorem unique_tangent (hn : 3 ≤ n) :
    ∃! a ∈ Set.Ioo (0 : ℝ) 1, H n a = 0 :=
  by sorry

/-- The two formulas meet at the unique transition, including its endpoints. -/
theorem wyner_explicit_unique (hn : 3 ≤ n) :
    ∃! a : ℝ, a ∈ Set.Ioo (0 : ℝ) 1 ∧ H n a = 0 ∧
      (∀ z, |z| ≤ a ^ n → wyner n z = n * fN a / a ^ n * |z| - fN z) ∧
      (∀ z, a ^ n ≤ |z| → |z| ≤ 1 → wyner n z = g n z - fN z) :=
  by sorry

/-- Some finite mixture attains the infimum, and no other mixture is cheaper. -/
theorem finite_attainment (hn : 2 ≤ n) (hl : |lam| ≤ 1) :
    ∃ D : Decomp n lam, info D = wyner n lam ∧ ∀ D' : Decomp n lam, info D ≤ info D' :=
  by sorry

/-- Asymptotic slope per sign. -/
theorem kappa_div_tendsto :
    Tendsto (fun m : ℕ => NoisyParity.kappa m / m) atTop (𝓝 (Real.log 2)) := by sorry

end NoisyParity
